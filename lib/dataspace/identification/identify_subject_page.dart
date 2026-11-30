import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:trace_foodchain_app/helpers/deep_copy_map.dart';
import 'package:trace_foodchain_app/helpers/national_id.dart';
import 'package:trace_foodchain_app/main.dart';
import 'package:trace_foodchain_app/providers/app_state.dart';
import 'package:trace_foodchain_app/services/gps_helper.dart';
import 'package:trace_foodchain_app/services/id_card_ocr_service.dart';
import 'package:trace_foodchain_app/services/open_ral_service.dart';
import 'package:trace_foodchain_app/services/scanning_service.dart';
import 'package:uuid/uuid.dart';

import '../ds_constants.dart';
import '../ds_methods.dart';
import '../ds_store.dart';
import '../ds_text.dart';

/// What the identification is for - the allowed methods differ (design §5
/// `identification.atSubmission` / `atAcceptance`).
enum IdentificationPurpose { submission, acceptance }

/// Identifies the subject (farmer) in person: QR code of the carnet, photo of
/// the ID document with OCR and confirmation, or a georeferenced photo of the
/// farmer. Returns a [DsIdentification] or null if cancelled.
///
/// If [expectedSubject] is given (the "productor activo"), the identified
/// person must be that farmer.
class IdentifySubjectPage extends StatefulWidget {
  const IdentifySubjectPage({
    super.key,
    required this.purpose,
    required this.allowedMethods,
    this.expectedSubject,
    this.gnssAccuracyMaxM = 20,
  });

  final IdentificationPurpose purpose;
  final List<String> allowedMethods;
  final Map<String, dynamic>? expectedSubject;
  final double gnssAccuracyMaxM;

  static Future<DsIdentification?> open(
    BuildContext context, {
    required IdentificationPurpose purpose,
    required List<String> allowedMethods,
    Map<String, dynamic>? expectedSubject,
    double gnssAccuracyMaxM = 20,
  }) {
    // A farmer acting for themselves is identified by the signed-in account.
    final self = FirebaseAuth.instance.currentUser?.uid;
    if (expectedSubject != null &&
        self != null &&
        getObjectMethodUID(expectedSubject) == self) {
      return Future.value(DsIdentification(
        subject: expectedSubject,
        method: DsIdentificationMethod.selfAccount,
        numberSource: DsIdentityNumberSource.registry,
        nationalId: DsStore.nationalIdOf(expectedSubject),
        evidenceHash: sha256OfText('account:$self'),
      ));
    }
    return Navigator.push<DsIdentification>(
      context,
      MaterialPageRoute(
        builder: (_) => IdentifySubjectPage(
          purpose: purpose,
          allowedMethods: allowedMethods,
          expectedSubject: expectedSubject,
          gnssAccuracyMaxM: gnssAccuracyMaxM,
        ),
      ),
    );
  }

  @override
  State<IdentifySubjectPage> createState() => _IdentifySubjectPageState();
}

class _IdentifySubjectPageState extends State<IdentifySubjectPage> {
  bool _busy = false;
  String? _error;

  // Document photo step
  XFile? _photo;
  Uint8List? _photoBytes;
  String? _photoLocalPath;
  Position? _photoPosition;
  List<String> _ocrCandidates = [];
  final _idController = TextEditingController();
  bool _ocrRan = false;

  @override
  void dispose() {
    _idController.dispose();
    super.dispose();
  }

  bool _allowed(String method) => widget.allowedMethods.contains(method);

  // ------------------------------------------------------------ lookup

  Future<Map<String, dynamic>?> _lookup(String code,
      {bool byNationalId = false}) async {
    final local = DsStore.instance.findFarmerByCode(code);
    if (local != null) return local;
    final online = await Connectivity().checkConnectivity();
    if (online.contains(ConnectivityResult.none)) return null;
    try {
      final objects = FirebaseFirestore.instance.collection('TFC_objects');
      Map<String, dynamic>? found;
      if (!byNationalId) {
        final doc = await objects.doc(code.trim()).get();
        if (doc.exists && doc.data()?['template']?['RALType'] == 'human') {
          found = doc.data();
        }
      }
      if (found == null) {
        final id = normalizeNationalId(code);
        if (id.isNotEmpty) {
          final q = await objects.where('identity.alternateIDs',
              arrayContains: {'UID': id, 'issuedBy': 'National ID'}).get();
          if (q.docs.length > 1) {
            throw _DuplicateIdException(q.docs.length);
          }
          if (q.docs.isNotEmpty) found = q.docs.first.data();
        }
      }
      if (found == null) return null;
      final copy = deepCopyMap(found);
      // Keep a local copy so the case can be captured offline from here on.
      await setObjectMethod(copy, false, false);
      return copy;
    } on _DuplicateIdException {
      rethrow;
    } catch (e) {
      debugPrint('IdentifySubject: online lookup failed: $e');
      return null;
    }
  }

  bool _matchesExpected(Map<String, dynamic> farmer) {
    final expected = widget.expectedSubject;
    if (expected == null) return true;
    return getObjectMethodUID(expected) == getObjectMethodUID(farmer);
  }

  /// Client-side hint for the duplicate rule; the cloud decides (TFC-F-38).
  int _localDuplicates(String nationalId) => DsStore.instance
      .farmers()
      .where((f) =>
          nationalId.isNotEmpty && DsStore.nationalIdOf(f) == nationalId)
      .length;

  void _finish(DsIdentification result) {
    if (!_matchesExpected(result.subject)) {
      setState(() => _error = dsT(
          context,
          'La persona identificada no es ${DsStore.nameOf(widget.expectedSubject!)}.',
          'The identified person is not ${DsStore.nameOf(widget.expectedSubject!)}.'));
      return;
    }
    Navigator.pop(context, result);
  }

  // ------------------------------------------------------------ QR

  Future<void> _scanQr() async {
    final appState = Provider.of<AppState>(context, listen: false);
    final code = await ScanningService.showScanDialog(context, appState, true);
    if (code == null || code.trim().isEmpty || !mounted) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final farmer = await _lookup(code);
      if (!mounted) return;
      if (farmer == null) {
        setState(() => _error = dsT(
            context,
            'No se encontró ningún productor con este código. Sin conexión solo se encuentran productores guardados en este teléfono.',
            'No producer found for this code. Offline, only producers stored on this phone can be found.'));
        return;
      }
      final position = await getPositionWithTimeout();
      _finish(DsIdentification(
        subject: farmer,
        method: DsIdentificationMethod.qrCarnet,
        numberSource: DsIdentityNumberSource.qr,
        nationalId: DsStore.nationalIdOf(farmer),
        evidenceHash: sha256OfText(code.trim()),
        position: position,
      ));
    } on _DuplicateIdException {
      if (mounted) setState(() => _error = _duplicateText());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  String _duplicateText() => dsT(
      context,
      'Este número de identidad está registrado para más de un productor. La solicitud no se puede enviar hasta que se aclare (el equipo de registro lo revisa).',
      'This ID number is registered for more than one producer. The application cannot be sent until this is resolved (the registry team checks it).');

  // ------------------------------------------------------------ photos

  Future<bool> _takePhoto() async {
    final photo = await ImagePicker().pickImage(
      source: ImageSource.camera,
      maxWidth: 1920,
      maxHeight: 1080,
      imageQuality: 85,
    );
    if (photo == null) return false;
    final bytes = await photo.readAsBytes();
    final position = await getPositionWithTimeout();
    String localPath = photo.path;
    if (!kIsWeb) {
      final dir = Directory(
          '${(await getApplicationDocumentsDirectory()).path}/dataspaceEvidence');
      if (!await dir.exists()) await dir.create(recursive: true);
      localPath = '${dir.path}/${const Uuid().v4()}.jpg';
      await File(localPath).writeAsBytes(bytes);
    }
    _photo = photo;
    _photoBytes = bytes;
    _photoLocalPath = localPath;
    _photoPosition = position;
    return true;
  }

  Future<void> _photographDocument() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (!await _takePhoto()) return;
      final ocr = _photoLocalPath != null && !kIsWeb
          ? await IdCardOcrService.read(_photoLocalPath!)
          : null;
      _ocrCandidates = ocr?.idCandidates ?? [];
      _ocrRan = true;
      final expectedId = widget.expectedSubject == null
          ? ''
          : DsStore.nationalIdOf(widget.expectedSubject!);
      _idController.text = _ocrCandidates.contains(expectedId)
          ? expectedId
          : (_ocrCandidates.isNotEmpty ? _ocrCandidates.first : expectedId);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmDocument() async {
    final typed = normalizeNationalId(_idController.text);
    if (typed.isEmpty) return;
    if (checkHondurasId(typed) == NationalIdFormat.wrongLength) {
      setState(() => _error = dsT(context, 'El DNI tiene 13 dígitos.',
          'The ID number has 13 digits.'));
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final farmer = await _lookup(typed, byNationalId: true);
      if (!mounted) return;
      if (farmer == null) {
        setState(() => _error = dsT(
            context,
            'No hay ningún productor registrado con el DNI $typed. Primero hay que registrarlo.',
            'No producer is registered with ID $typed. Register the producer first.'));
        return;
      }
      if (_localDuplicates(typed) > 1) {
        setState(() => _error = _duplicateText());
        return;
      }
      final source = !_ocrRan || _ocrCandidates.isEmpty
          ? DsIdentityNumberSource.typed
          : _ocrCandidates.contains(typed)
              ? DsIdentityNumberSource.ocrConfirmed
              : DsIdentityNumberSource.ocrCorrected;
      final image = await createImageObject(
        localPath: _photoLocalPath ?? _photo!.path,
        position: _photoPosition,
        imageName: 'ID document - ${DsStore.nameOf(farmer)}',
        bytes: _photoBytes,
      );
      _finish(DsIdentification(
        subject: farmer,
        method: DsIdentificationMethod.documentSighted,
        numberSource: source,
        nationalId: typed,
        evidenceImage: image,
        evidenceHash: sha256OfBytes(_photoBytes!),
        position: _photoPosition,
      ));
    } on _DuplicateIdException {
      if (mounted) setState(() => _error = _duplicateText());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Georeferenced photo of the farmer (acceptance, design §6.6).
  Future<void> _georefPhoto() async {
    final expected = widget.expectedSubject;
    if (expected == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      if (!await _takePhoto()) return;
      final accuracy = _photoPosition?.accuracy;
      if (accuracy == null || accuracy > widget.gnssAccuracyMaxM) {
        setState(() => _error = dsT(
            context,
            'La ubicación no es suficientemente precisa (${accuracy?.toStringAsFixed(0) ?? "?"} m, máximo ${widget.gnssAccuracyMaxM.toStringAsFixed(0)} m). Salga al aire libre e intente de nuevo.',
            'The location is not precise enough (${accuracy?.toStringAsFixed(0) ?? "?"} m, at most ${widget.gnssAccuracyMaxM.toStringAsFixed(0)} m). Go outside and try again.'));
        return;
      }
      final image = await createImageObject(
        localPath: _photoLocalPath ?? _photo!.path,
        position: _photoPosition,
        imageName: 'Acceptance photo - ${DsStore.nameOf(expected)}',
        bytes: _photoBytes,
      );
      _finish(DsIdentification(
        subject: expected,
        method: DsIdentificationMethod.georefPhoto,
        numberSource: DsIdentityNumberSource.registry,
        nationalId: DsStore.nationalIdOf(expected),
        evidenceImage: image,
        evidenceHash: sha256OfBytes(_photoBytes!),
        position: _photoPosition,
      ));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  // ------------------------------------------------------------ UI

  @override
  Widget build(BuildContext context) {
    final expected = widget.expectedSubject;
    return Theme(
      data: customTheme,
      child: Scaffold(
        appBar: AppBar(
          title: Text(dsT(context, 'Identificar al productor',
              'Identify the producer')),
        ),
        body: AbsorbPointer(
          absorbing: _busy,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (expected != null)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(DsStore.nameOf(expected)),
                    subtitle: Text(DsStore.nationalIdOf(expected)),
                  ),
                ),
              Text(
                widget.purpose == IdentificationPurpose.acceptance
                    ? dsT(
                        context,
                        'El productor tiene que estar presente. Elija cómo lo identifica:',
                        'The producer has to be present. Choose how to identify them:')
                    : dsT(context, 'Elija cómo identifica al productor:',
                        'Choose how to identify the producer:'),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              if (_allowed(DsIdentificationMethod.qrCarnet))
                _option(
                  icon: Icons.qr_code_scanner,
                  title: dsT(context, 'Escanear carnet', 'Scan ID card'),
                  subtitle: dsT(context, 'Código QR del carnet de productor',
                      'QR code of the producer card'),
                  onTap: _scanQr,
                ),
              if (_allowed(DsIdentificationMethod.documentSighted))
                _option(
                  icon: Icons.badge,
                  title: dsT(context, 'Fotografiar el DNI',
                      'Photograph the ID document'),
                  subtitle: dsT(
                      context,
                      'El número se lee de la foto; usted lo confirma o corrige',
                      'The number is read from the photo; you confirm or correct it'),
                  onTap: _photographDocument,
                ),
              if (_allowed(DsIdentificationMethod.georefPhoto) &&
                  expected != null)
                _option(
                  icon: Icons.add_a_photo,
                  title: dsT(context, 'Foto del productor con ubicación',
                      'Photo of the producer with location'),
                  subtitle: dsT(
                      context,
                      'Se guarda con lugar y hora como prueba',
                      'Stored with place and time as evidence'),
                  onTap: _georefPhoto,
                ),
              if (_photo != null &&
                  _allowed(DsIdentificationMethod.documentSighted) &&
                  _ocrRan) ...[
                const Divider(height: 32),
                if (_photoBytes != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.memory(_photoBytes!,
                        height: 180, fit: BoxFit.cover),
                  ),
                const SizedBox(height: 12),
                Text(
                  _ocrCandidates.isEmpty
                      ? dsT(
                          context,
                          'No se pudo leer el número. Escríbalo tal como aparece en el documento.',
                          'The number could not be read. Type it as shown on the document.')
                      : dsT(
                          context,
                          'Compare el número con el documento y corríjalo si hace falta.',
                          'Compare the number with the document and correct it if needed.'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _idController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: dsT(context, 'Número de DNI', 'ID number'),
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  icon: const Icon(Icons.check),
                  label: Text(dsT(context, 'Confirmar', 'Confirm')),
                  onPressed: _confirmDocument,
                ),
              ],
              if (_error != null) ...[
                const SizedBox(height: 16),
                Card(
                  color: Colors.red.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(_error!,
                        style: TextStyle(color: Colors.red.shade900)),
                  ),
                ),
              ],
              if (_busy)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: CircularProgressIndicator()),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _option({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      child: ListTile(
        leading: Icon(icon, size: 32),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class _DuplicateIdException implements Exception {
  _DuplicateIdException(this.count);
  final int count;
}
