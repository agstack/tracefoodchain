import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:trace_foodchain_app/helpers/utc_time.dart';
import 'package:trace_foodchain_app/main.dart';
import 'package:trace_foodchain_app/services/gps_helper.dart';
import 'package:trace_foodchain_app/services/open_ral_service.dart';
import 'package:uuid/uuid.dart';

import '../ds_constants.dart';
import '../ds_methods.dart';
import '../ds_store.dart';
import '../ds_text.dart';
import '../grants/grant_widgets.dart';
import '../use_case_registry.dart';

DsStatusDisplay statusFor(BuildContext context, DsCaseView view) {
  final useCaseId = DsStore.prop(view.caseObject, 'useCaseId');
  final module = UseCaseRegistry.instance.module(useCaseId);
  return module?.statusOf(context, view) ?? genericStatus(view);
}

String caseSubjectName(Map<String, dynamic> caseObj) {
  final subject = DsStore.instance.byUid(DsStore.prop(caseObj, 'subjectUID'));
  if (subject != null) return DsStore.nameOf(subject);
  final name = DsStore.nameOf(caseObj);
  final i = name.indexOf(' - ');
  return i >= 0 ? name.substring(i + 3) : name;
}

class CaseTile extends StatelessWidget {
  const CaseTile({super.key, required this.view, this.onChanged});
  final DsCaseView view;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    final status = statusFor(context, view);
    final offering = DsStore.prop(view.caseObject, 'useCaseId');
    return Card(
      child: ListTile(
        leading: Icon(
          status.group == DsCaseGroup.actionRequired
              ? Icons.notification_important
              : status.group == DsCaseGroup.closed
                  ? (status.isError ? Icons.cancel : Icons.check_circle)
                  : Icons.hourglass_empty,
          color: status.group == DsCaseGroup.actionRequired
              ? Colors.orange
              : status.isError
                  ? Colors.red
                  : null,
        ),
        title: Text(caseSubjectName(view.caseObject)),
        subtitle: Text(
            '${status.label} · ${dsAgo(context, view.stateAt)}\n$offering'),
        isThreeLine: true,
        trailing: const Icon(Icons.chevron_right),
        onTap: () async {
          await Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => CaseDetailPage(
                      requestId: getObjectMethodUID(view.caseObject))));
          onChanged?.call();
        },
      ),
    );
  }
}

/// Case detail: status, timeline of events, grants of the case (with
/// withdrawal), answers module, withdrawal and additional evidence.
class CaseDetailPage extends StatefulWidget {
  const CaseDetailPage({super.key, required this.requestId});
  final String requestId;

  @override
  State<CaseDetailPage> createState() => _CaseDetailPageState();
}

class _CaseDetailPageState extends State<CaseDetailPage> {
  bool _busy = false;

  void _snack(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  @override
  Widget build(BuildContext context) {
    final caseObj = DsStore.instance.byUid(widget.requestId);
    if (caseObj == null) {
      return Scaffold(
          appBar: AppBar(),
          body: Center(
              child: Text(dsT(context, 'Solicitud no encontrada.',
                  'Application not found.'))));
    }
    final view = DsStore.instance.viewOf(caseObj);
    final status = statusFor(context, view);
    final useCaseId = DsStore.prop(caseObj, 'useCaseId');
    final module = UseCaseRegistry.instance.module(useCaseId);
    final grants = DsStore.instance.grantsOfCase(widget.requestId);
    final risk = DsStore.instance
        .ofType(DsRalType.riskAssessment)
        .where((r) => DsStore.prop(r, 'requestId') == widget.requestId)
        .toList();
    final offersReady = view.state == DsCaseState.offersAvailable ||
        view.state == DsCaseState.acceptanceSent ||
        DsStore.instance.offersOf(widget.requestId).isNotEmpty;

    return Theme(
      data: customTheme,
      child: Scaffold(
        appBar: AppBar(title: Text(caseSubjectName(caseObj))),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              color: status.isError
                  ? Colors.red.shade50
                  : status.group == DsCaseGroup.actionRequired
                      ? Colors.orange.shade50
                      : null,
              child: ListTile(
                title: Text(status.label,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(
                    '${dsT(context, 'Solicitud', 'Application')} ${widget.requestId.substring(0, 8)} · ${dsAgo(context, view.stateAt)}'),
              ),
            ),
            if (status.group == DsCaseGroup.closed &&
                (view.state == DsCaseState.rejectedEudr ||
                    view.state == DsCaseState.invalid))
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(dsT(
                    context,
                    'Para intentar de nuevo hace falta una solicitud nueva.',
                    'To try again a new application is needed.')),
              ),
            if (offersReady && module?.responseBuilder != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: FilledButton.icon(
                  icon: const Icon(Icons.compare_arrows),
                  label: Text(dsT(context, 'Ver ofertas', 'View offers')),
                  onPressed: () async {
                    await Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (c) =>
                                module!.responseBuilder!(c, widget.requestId)));
                    if (mounted) setState(() {});
                  },
                ),
              ),
            if (risk.isNotEmpty) _riskCard(risk.last),
            const SizedBox(height: 8),
            Text(dsT(context, 'Historial', 'History'),
                style: Theme.of(context).textTheme.titleMedium),
            _timelineEntry(
                dsT(context, 'Solicitud guardada', 'Application saved'),
                parseStoredTime(DsStore.prop(caseObj, 'capturedAt'))),
            for (final r in view.responses)
              _timelineEntry(
                  _eventLabel(context, r), parseStoredTime(DsStore.prop(r, 'occurredAt'))),
            const SizedBox(height: 16),
            Text(dsT(context, 'Autorizaciones', 'Permissions'),
                style: Theme.of(context).textTheme.titleMedium),
            for (final g in grants)
              GrantTile(grant: g, onChanged: () => setState(() {})),
            const SizedBox(height: 16),
            if (!DsCaseState.terminal.contains(view.state))
              OutlinedButton.icon(
                icon: const Icon(Icons.attach_file),
                label: Text(dsT(context, 'Agregar documento', 'Add document')),
                onPressed: _busy ? null : () => _attachEvidence(caseObj),
              ),
            if (DsCaseState.withdrawable.contains(view.state))
              TextButton.icon(
                icon: const Icon(Icons.undo, color: Colors.red),
                label: Text(dsT(context, 'Retirar la solicitud',
                    'Withdraw the application'),
                    style: const TextStyle(color: Colors.red)),
                onPressed: _busy ? null : () => _withdraw(caseObj),
              ),
          ],
        ),
      ),
    );
  }

  String _eventLabel(BuildContext context, Map<String, dynamic> response) {
    final state = DsStore.prop(response, 'caseState');
    final view = DsCaseView(
      caseObject: const {},
      state: state,
      stateAt: null,
      responses: const [],
      isUploaded: true,
      reasonText: (DsStore.propJson(response, 'normalized') as Map?)?['reasonText']
          ?.toString(),
      submissionDeadline: parseStoredTime(
          (DsStore.propJson(response, 'normalized') as Map?)?['submissionDeadline']),
    );
    final useCaseId =
        DsStore.instance.byUid(widget.requestId) == null ? '' : DsStore.prop(DsStore.instance.byUid(widget.requestId)!, 'useCaseId');
    final module = UseCaseRegistry.instance.module(useCaseId);
    return module?.statusOf(context, view).label ??
        DsStore.prop(response, 'eventType');
  }

  Widget _timelineEntry(String label, DateTime? at) => ListTile(
        dense: true,
        leading: const Icon(Icons.circle, size: 10),
        title: Text(label),
        trailing: Text(at == null ? '' : dsDate(at)),
      );

  /// Explanation of the risk result (TFC-F-37).
  Widget _riskCard(Map<String, dynamic> risk) {
    final level = DsStore.prop(risk, 'eudrRiskLevel');
    String explanation;
    switch (level.toLowerCase()) {
      case 'low':
        explanation = dsT(
            context,
            'Riesgo bajo: en las imágenes de satélite no se ve deforestación en la parcela después de 2020.',
            'Low risk: satellite images show no deforestation on the plot after 2020.');
        break;
      case 'high':
        explanation = dsT(
            context,
            'Riesgo alto: las imágenes de satélite muestran posible pérdida de bosque en la parcela después de 2020. Confianza lo revisa.',
            'High risk: satellite images show possible forest loss on the plot after 2020. Confianza reviews it.');
        break;
      default:
        explanation = dsT(
            context,
            'Riesgo a revisar: los datos de satélite no son claros. Confianza lo revisa.',
            'Risk to be reviewed: the satellite data are not clear. Confianza reviews it.');
    }
    return Card(
      child: ListTile(
        leading: const Icon(Icons.satellite_alt),
        title: Text(dsT(context, 'Revisión de la parcela', 'Plot check')),
        subtitle: Text(explanation),
      ),
    );
  }

  Future<void> _withdraw(Map<String, dynamic> caseObj) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(dsT(context, '¿Retirar la solicitud?', 'Withdraw the application?')),
        content: Text(dsT(
            context,
            'La solicitud se retira y no se puede volver a activar. Para pedir el crédito más adelante hace falta una solicitud nueva.',
            'The application is withdrawn and cannot be reactivated. To apply later a new application is needed.')),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: Text(dsT(context, 'Volver', 'Back'))),
          FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: Text(dsT(context, 'Retirar', 'Withdraw'))),
        ],
      ),
    );
    if (ok != true) return;
    setState(() => _busy = true);
    try {
      await withdrawDataspaceCase(caseObj);
    } catch (e) {
      if (mounted) _snack('$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Additional evidence (TFC-F-35): photo of a document.
  Future<void> _attachEvidence(Map<String, dynamic> caseObj) async {
    final photo = await ImagePicker().pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85);
    if (photo == null) return;
    setState(() => _busy = true);
    try {
      final bytes = await photo.readAsBytes();
      final Position? position = await getPositionWithTimeout();
      String localPath = photo.path;
      if (!kIsWeb) {
        final dir = Directory(
            '${(await getApplicationDocumentsDirectory()).path}/dataspaceEvidence');
        if (!await dir.exists()) await dir.create(recursive: true);
        localPath = '${dir.path}/${const Uuid().v4()}.jpg';
        await File(localPath).writeAsBytes(bytes);
      }
      final image = await createImageObject(
        localPath: localPath,
        position: position,
        imageName: 'Case evidence ${widget.requestId.substring(0, 8)}',
        bytes: bytes,
      );
      await attachCaseEvidence(
        caseObject: caseObj,
        image: image,
        evidenceHash: sha256OfBytes(bytes),
        evidenceType: 'DOCUMENT_PHOTO',
      );
      if (mounted) {
        _snack(dsT(context, 'Documento agregado. Se envía con la próxima conexión.',
            'Document added. It is sent with the next connection.'));
      }
    } catch (e) {
      if (mounted) _snack('$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }
}
