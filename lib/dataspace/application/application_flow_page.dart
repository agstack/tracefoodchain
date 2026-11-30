import 'package:flutter/material.dart';
import 'package:trace_foodchain_app/main.dart';
import 'package:trace_foodchain_app/services/field_geometry_service.dart';
import 'package:trace_foodchain_app/services/open_ral_service.dart';
import 'package:uuid/uuid.dart';

import '../acting_context.dart';
import '../ds_gateway_client.dart';
import '../ds_methods.dart';
import '../ds_store.dart';
import '../ds_text.dart';
import '../grants/consent_texts.dart';
import '../identification/identify_subject_page.dart';
import '../use_case_registry.dart';

/// Area up to which a point is enough for a plot (EUDR, design §8 step 2).
const double eudrPointMaxHa = 4.0;

/// Result of the plot rule (design §6.5 step 2).
enum PlotRuleResult { ok, polygonMissing, noLocation }

PlotRuleResult checkPlotRule(Map<String, dynamic> field) {
  final area = fieldAreaHa(field);
  final boundaries = DsStore.prop(field, 'boundaries');
  final hasPolygon = boundaries.contains('coordinates');
  if (area > eudrPointMaxHa) {
    return hasPolygon ? PlotRuleResult.ok : PlotRuleResult.polygonMissing;
  }
  final coords = field['currentGeolocation']?['geoCoordinates'];
  final hasPoint = coords is Map &&
      ((coords['latitude'] as num?) ?? 0) != 0 &&
      ((coords['longitude'] as num?) ?? 0) != 0;
  return hasPoint || hasPolygon ? PlotRuleResult.ok : PlotRuleResult.noLocation;
}

/// Generic application flow of a use case (design §6.5):
/// 1 Productor · 2 Parcela · 3 Autorizaciones · 4 Datos · 5 Revisar · 6 Guardar.
///
/// Steps 1 and 3 are the same for every use case; step 4 is the input
/// module of the use case. Everything is stored offline as signed methods
/// and goes out with the next sync. Returns the requestId when saved.
class ApplicationFlowPage extends StatefulWidget {
  const ApplicationFlowPage({super.key, required this.offering});

  final DsOffering offering;

  static Future<String?> open(BuildContext context, DsOffering offering) =>
      Navigator.push<String>(
          context,
          MaterialPageRoute(
              builder: (_) => ApplicationFlowPage(offering: offering)));

  @override
  State<ApplicationFlowPage> createState() => _ApplicationFlowPageState();
}

class _ApplicationFlowPageState extends State<ApplicationFlowPage> {
  late final UseCaseDescriptor? _useCase =
      UseCaseRegistry.instance.descriptor(widget.offering.useCaseId);
  late final UseCaseModule? _module =
      UseCaseRegistry.instance.module(widget.offering.useCaseId);
  late final UseCaseInputController? _input =
      _module?.createInputController();

  final String _requestId = const Uuid().v4();
  int _step = 0;
  DsIdentification? _identification;
  Map<String, dynamic>? _plot;
  final Map<String, bool> _consents = {};
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _input?.addListener(_refresh);
  }

  @override
  void dispose() {
    _input?.removeListener(_refresh);
    _input?.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  Future<void> _identify() async {
    final useCase = _useCase!;
    // Always identified in person (card or document), also when farmers
    // apply for themselves: an app account says nothing about who registered
    // the plots, and self-registered accounts were never checked.
    final result = await IdentifySubjectPage.open(
      context,
      purpose: IdentificationPurpose.submission,
      allowedMethods: useCase.identificationAtSubmission,
      expectedSubject: ActingContext.instance.activeProducer.value,
      gnssAccuracyMaxM: useCase.gnssAccuracyMaxM,
    );
    if (result == null || !mounted) return;
    final open = DsStore.instance
        .openCaseFor(result.subjectUid, widget.offering.offeringId);
    if (open != null) {
      _snack(dsT(
          context,
          '${DsStore.nameOf(result.subject)} ya tiene una solicitud en curso para esta oferta.',
          '${DsStore.nameOf(result.subject)} already has an open application for this offering.'));
      return;
    }
    ActingContext.instance.select(result.subject);
    setState(() {
      _identification = result;
      _plot = null;
      _step = 1;
    });
  }

  void _snack(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  List<String> _missing() {
    final missing = <String>[];
    if (_identification == null) {
      missing.add(dsT(context, 'Productor identificado', 'Producer identified'));
    }
    if (_plot == null) {
      missing.add(dsT(context, 'Parcela elegida', 'Plot selected'));
    } else if (checkPlotRule(_plot!) != PlotRuleResult.ok) {
      missing.add(dsT(context, 'Ubicación de la parcela válida',
          'Valid plot location'));
    }
    for (final p in _useCase!.purposes.where((p) => p.required)) {
      if (_consents[p.purpose] != true) {
        missing.add(
            consentStatementFor(context, p.purpose, _useCase!.providerName)
                .title);
      }
    }
    if (_input != null) missing.addAll(_input!.missingItems(context));
    return missing;
  }

  Future<void> _save() async {
    if (_missing().isNotEmpty || _saving) return;
    setState(() => _saving = true);
    try {
      final useCase = _useCase!;
      final identification = _identification!;
      final statements = {
        for (final p in useCase.purposes)
          p.purpose:
              consentStatementFor(context, p.purpose, useCase.providerName)
      };
      final grants = <Map<String, dynamic>>[];
      for (final purpose in useCase.purposes) {
        if (_consents[purpose.purpose] != true) continue;
        final statement = statements[purpose.purpose]!;
        grants.add(await grantDataUsage(
          identification: identification,
          useCase: useCase,
          purpose: purpose,
          requestId: _requestId,
          consentStatementVersion: statement.version,
          consentStatementText: statement.text,
        ));
      }
      final payload = await _input!.buildPayloadObjects(
          requestId: _requestId,
          owners: dsOwnersFor(identification.subjectUid));
      await submitDataspaceCase(
        requestId: _requestId,
        useCase: useCase,
        offeringId: widget.offering.offeringId,
        identification: identification,
        plots: [_plot!],
        grants: grants,
        payload: payload,
      );
      if (!mounted) return;
      Navigator.pop(context, _requestId);
    } catch (e) {
      if (mounted) {
        _snack(dsT(context, 'No se pudo guardar: $e', 'Could not save: $e'));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = dsLang(context);
    if (_useCase == null || _module == null || _input == null) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.offering.title(lang))),
        body: Center(
          child: Text(dsT(
              context,
              'Esta oferta todavía no se puede solicitar con esta versión de la aplicación.',
              'This offering cannot be requested with this version of the app yet.')),
        ),
      );
    }
    return Theme(
      data: customTheme,
      child: Scaffold(
        appBar: AppBar(title: Text(widget.offering.title(lang))),
        body: Stepper(
          currentStep: _step,
          onStepTapped: (i) => setState(() => _step = i),
          controlsBuilder: (context, details) => const SizedBox.shrink(),
          steps: [
            _producerStep(),
            _plotStep(),
            _grantStep(),
            Step(
              title: Text(dsT(context, 'Datos', 'Details')),
              isActive: _step >= 3,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _module!.inputBuilder(context, _input!),
                  const SizedBox(height: 12),
                  _next(4),
                ],
              ),
            ),
            _reviewStep(),
          ],
        ),
      ),
    );
  }

  Widget _next(int step, {bool enabled = true}) => Align(
        alignment: Alignment.centerRight,
        child: FilledButton(
          onPressed: enabled ? () => setState(() => _step = step) : null,
          child: Text(dsT(context, 'Siguiente', 'Next')),
        ),
      );

  Step _producerStep() {
    final id = _identification;
    return Step(
      title: Text(dsT(context, 'Productor', 'Producer')),
      subtitle: id == null ? null : Text(DsStore.nameOf(id.subject)),
      isActive: _step >= 0,
      state: id == null ? StepState.indexed : StepState.complete,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (id != null)
            ListTile(
              leading: const Icon(Icons.verified_user, color: Colors.green),
              title: Text(DsStore.nameOf(id.subject)),
              subtitle: Text('${id.nationalId} · ${_methodLabel(id.method)}'),
            ),
          OutlinedButton.icon(
            icon: const Icon(Icons.badge),
            label: Text(id == null
                ? dsT(context, 'Identificar', 'Identify')
                : dsT(context, 'Identificar de nuevo', 'Identify again')),
            onPressed: _identify,
          ),
        ],
      ),
    );
  }

  String _methodLabel(String method) {
    switch (method) {
      case 'QR_CARNET':
        return dsT(context, 'carnet escaneado', 'card scanned');
      case 'DOCUMENT_SIGHTED':
        return dsT(context, 'DNI fotografiado', 'ID photographed');
      case 'GEOREF_PHOTO':
        return dsT(context, 'foto con ubicación', 'photo with location');
      case 'SELF_ACCOUNT':
        return dsT(context, 'cuenta propia', 'own account');
    }
    return method;
  }

  Step _plotStep() {
    final id = _identification;
    final fields = id == null
        ? <Map<String, dynamic>>[]
        : DsStore.instance.fieldsOf(id.subjectUid);
    return Step(
      title: Text(dsT(context, 'Parcela', 'Plot')),
      subtitle: _plot == null ? null : Text(DsStore.nameOf(_plot!)),
      isActive: _step >= 1,
      state: _plot != null && checkPlotRule(_plot!) == PlotRuleResult.ok
          ? StepState.complete
          : StepState.indexed,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (id == null)
            Text(dsT(context, 'Primero identifique al productor.',
                'Identify the producer first.'))
          else if (fields.isEmpty)
            Text(dsT(
                context,
                'No hay parcelas de este productor en el teléfono. Las parcelas se registran en el registro de productores; después de sincronizar aparecen aquí.',
                'There are no plots of this producer on the phone. Plots are registered in the producer registry; after syncing they appear here.'))
          else
            for (final field in fields) _plotTile(field),
          const SizedBox(height: 8),
          _next(2,
              enabled: _plot != null &&
                  checkPlotRule(_plot!) == PlotRuleResult.ok),
        ],
      ),
    );
  }

  Widget _plotTile(Map<String, dynamic> field) {
    final area = fieldAreaHa(field);
    final rule = checkPlotRule(field);
    final selected =
        _plot != null && getObjectMethodUID(_plot!) == getObjectMethodUID(field);
    String ruleText;
    switch (rule) {
      case PlotRuleResult.ok:
        ruleText = area > eudrPointMaxHa
            ? dsT(context, 'con contorno', 'with boundary')
            : dsT(context, 'punto basta (≤ 4 ha)', 'point is enough (≤ 4 ha)');
        break;
      case PlotRuleResult.polygonMissing:
        ruleText = dsT(
            context,
            'más de 4 ha: falta el contorno de la parcela',
            'more than 4 ha: the plot boundary is missing');
        break;
      case PlotRuleResult.noLocation:
        ruleText = dsT(context, 'falta la ubicación', 'location missing');
        break;
    }
    return Card(
      color: selected ? Colors.green.shade50 : null,
      child: ListTile(
        leading: Icon(
            rule == PlotRuleResult.ok ? Icons.landscape : Icons.warning_amber,
            color: rule == PlotRuleResult.ok ? null : Colors.orange),
        title: Text(DsStore.nameOf(field).isEmpty
            ? getObjectMethodUID(field).substring(0, 8)
            : DsStore.nameOf(field)),
        subtitle: Text('${area.toStringAsFixed(2)} ha · $ruleText'),
        trailing: selected ? const Icon(Icons.check_circle) : null,
        onTap: () => setState(() => _plot = field),
      ),
    );
  }

  Step _grantStep() {
    final useCase = _useCase!;
    final allRequired = useCase.purposes
        .where((p) => p.required)
        .every((p) => _consents[p.purpose] == true);
    return Step(
      title: Text(dsT(context, 'Autorizaciones', 'Permissions')),
      isActive: _step >= 2,
      state: allRequired ? StepState.complete : StepState.indexed,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(dsT(
              context,
              'Lea cada autorización al productor. Cada una se confirma por separado.',
              'Read each permission to the producer. Each one is confirmed separately.')),
          const SizedBox(height: 8),
          for (final purpose in useCase.purposes)
            _consentCard(purpose, useCase.providerName),
          const SizedBox(height: 8),
          _next(3, enabled: allRequired),
        ],
      ),
    );
  }

  Widget _consentCard(UseCasePurpose purpose, String providerName) {
    final statement =
        consentStatementFor(context, purpose.purpose, providerName);
    final confirmed = _consents[purpose.purpose] == true;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(statement.title,
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(statement.text),
            const SizedBox(height: 8),
            Text('${dsT(context, 'Quién recibe los datos', 'Who receives the data')}: ${statement.recipients}',
                style: Theme.of(context).textTheme.bodySmall),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: confirmed,
              title: Text(dsT(context, 'El productor está de acuerdo',
                  'The producer agrees')),
              subtitle: purpose.required
                  ? Text(dsT(context, 'Necesaria para la solicitud',
                      'Required for the application'))
                  : null,
              onChanged: (v) =>
                  setState(() => _consents[purpose.purpose] = v == true),
            ),
          ],
        ),
      ),
    );
  }

  Step _reviewStep() {
    final missing = _missing();
    return Step(
      title: Text(dsT(context, 'Revisar y guardar', 'Review and save')),
      isActive: _step >= 4,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_identification != null)
            _summaryRow(dsT(context, 'Productor', 'Producer'),
                DsStore.nameOf(_identification!.subject)),
          if (_plot != null)
            _summaryRow(dsT(context, 'Parcela', 'Plot'),
                '${DsStore.nameOf(_plot!)} (${fieldAreaHa(_plot!).toStringAsFixed(2)} ha)'),
          for (final e in _input!.summary(context)) _summaryRow(e.key, e.value),
          const SizedBox(height: 12),
          if (missing.isNotEmpty) ...[
            Text(dsT(context, 'Falta:', 'Missing:'),
                style: const TextStyle(fontWeight: FontWeight.bold)),
            for (final m in missing)
              ListTile(
                dense: true,
                leading: const Icon(Icons.radio_button_unchecked),
                title: Text(m),
              ),
          ] else
            Text(dsT(
                context,
                'Todo completo. La solicitud se guarda en el teléfono y se envía con la próxima conexión. La respuesta puede tardar varios días.',
                'Everything is complete. The application is stored on the phone and sent with the next connection. The answer can take several days.')),
          const SizedBox(height: 12),
          FilledButton.icon(
            icon: _saving
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.save),
            label: Text(dsT(context, 'Guardar solicitud', 'Save application')),
            onPressed: missing.isEmpty && !_saving ? _save : null,
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
                width: 130,
                child: Text(label,
                    style: const TextStyle(fontWeight: FontWeight.w600))),
            Expanded(child: Text(value)),
          ],
        ),
      );
}
