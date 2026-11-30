import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:hive/hive.dart';

import 'ds_constants.dart';

/// One purpose a subject has to grant for a use case (design §5).
class UseCasePurpose {
  UseCasePurpose({
    required this.purpose,
    required this.required,
    required this.grantees,
    required this.dataCategories,
    required this.scope,
    required this.instrument,
  });

  final String purpose;
  final bool required;
  final List<String> grantees;
  final List<String> dataCategories;
  final String scope;
  final String instrument;

  factory UseCasePurpose.fromMap(Map<String, dynamic> m) => UseCasePurpose(
        purpose: m['purpose']?.toString() ?? '',
        required: m['required'] == true,
        grantees: _strings(m['grantees']),
        dataCategories: _strings(m['dataCategories']),
        scope: m['scope']?.toString() ?? 'CASE',
        instrument: m['instrument']?.toString() ?? '',
      );
}

/// Declarative part of a use case. Screens that are specific to a use case
/// are registered as code modules in [UseCaseModuleRegistry].
class UseCaseDescriptor {
  UseCaseDescriptor({
    required this.useCaseId,
    required this.version,
    required this.providerParticipantId,
    required this.providerName,
    required this.countries,
    required this.eligibleRoles,
    required this.identificationAtSubmission,
    required this.identificationAtAcceptance,
    required this.gnssAccuracyMaxM,
    required this.purposes,
    required this.inputModule,
    required this.preSubmitChecks,
    required this.responseModule,
    required this.statusDisplay,
    required this.terminalStates,
  });

  final String useCaseId;
  final String version;
  final String providerParticipantId;
  final String providerName;
  final List<String> countries;
  final List<String> eligibleRoles;
  final List<String> identificationAtSubmission;
  final List<String> identificationAtAcceptance;
  final double gnssAccuracyMaxM;
  final List<UseCasePurpose> purposes;
  final String inputModule;
  final List<String> preSubmitChecks;
  final String responseModule;
  final String statusDisplay;
  final List<String> terminalStates;

  factory UseCaseDescriptor.fromMap(Map<String, dynamic> m) {
    final provider = (m['provider'] as Map?) ?? {};
    final identification = (m['identification'] as Map?) ?? {};
    return UseCaseDescriptor(
      useCaseId: m['useCaseId']?.toString() ?? '',
      version: m['version']?.toString() ?? '1.0.0',
      providerParticipantId: provider['participantId']?.toString() ?? '',
      providerName: provider['displayName']?.toString() ?? '',
      countries: _strings(m['countries']),
      eligibleRoles: _strings(m['eligibleRoles']),
      identificationAtSubmission: _strings(identification['atSubmission']),
      identificationAtAcceptance: _strings(identification['atAcceptance']),
      gnssAccuracyMaxM:
          (identification['gnssAccuracyMaxM'] as num?)?.toDouble() ?? 20,
      purposes: ((m['purposes'] as List?) ?? [])
          .whereType<Map>()
          .map((p) => UseCasePurpose.fromMap(Map<String, dynamic>.from(p)))
          .toList(),
      inputModule: ((m['inputs'] as Map?)?['module'])?.toString() ?? '',
      preSubmitChecks: _strings(m['preSubmitChecks']),
      responseModule: m['responseModule']?.toString() ?? '',
      statusDisplay: m['statusDisplay']?.toString() ?? '',
      terminalStates: _strings(m['terminalStates']),
    );
  }
}

List<String> _strings(dynamic v) =>
    v is List ? v.map((e) => e.toString()).toList() : <String>[];

/// Built-in descriptor of Garantía Verde (design §5). A version from the
/// cloud (`dsGetUseCase`) replaces it once it was fetched.
const Map<String, dynamic> ggmsCreditDescriptor = {
  'useCaseId': 'ggms.credit',
  'version': '1.0.0',
  'provider': {'participantId': 'confianza', 'displayName': 'Confianza'},
  'countries': ['HN'],
  'eligibleRoles': ['Trader', 'Processor', 'Farmer'],
  'subject': 'farmer',
  'identification': {
    'atSubmission': [
      DsIdentificationMethod.qrCarnet,
      DsIdentificationMethod.documentSighted
    ],
    'atAcceptance': [
      DsIdentificationMethod.qrCarnet,
      DsIdentificationMethod.georefPhoto
    ],
    'gnssAccuracyMaxM': 20,
  },
  'purposes': [
    {
      'purpose': DsPurpose.creditApplication,
      'required': true,
      'grantees': ['confianza', 'confianza.fi-network'],
      'dataCategories': [
        'PERSON',
        'NATIONAL_ID',
        'PLOT_GEOMETRY',
        'CREDIT_DATA'
      ],
      'scope': 'CASE',
      'instrument': 'R13-2026-08-19',
    },
    {
      'purpose': DsPurpose.deforestationRiskAnalysis,
      'required': true,
      'grantees': ['whisp'],
      'dataCategories': ['PLOT_GEOMETRY'],
      'scope': 'CASE',
      'instrument': 'R13-2026-08-19',
    },
  ],
  'inputs': {'module': 'ggms.creditApplication'},
  'preSubmitChecks': ['plotGeometryRule.eudr', 'completeness'],
  'evidence': [
    {'type': 'WHISP', 'perCase': true, 'reuse': false}
  ],
  'catalogProjection': [
    'datasetType',
    'region',
    'commodity',
    'createdAt',
    'riskPCrop',
    'requestId'
  ],
  'inboundEvents': ['EUDR_DECISION', 'OFFER_LIST', 'GUARANTEE_STATUS'],
  'responseModule': 'ggms.offerComparison',
  'statusDisplay': 'ggms.statusMap.v1',
  'terminalStates': [
    'REJECTED_EUDR',
    'NO_OFFERS',
    'GUARANTEE_EXPIRED',
    'GUARANTEE_CANCELLED',
    'GUARANTEE_REVOKED'
  ],
};

/// Input form of a use case: edits the payload of a case.
typedef UseCaseInputBuilder = Widget Function(
    BuildContext context, UseCaseInputController controller);

/// Answer screen of a use case (e.g. offer comparison).
typedef UseCaseResponseBuilder = Widget Function(
    BuildContext context, String requestId);

/// Collects the payload of a use case and says whether it is complete.
abstract class UseCaseInputController extends ChangeNotifier {
  /// Missing items for the completeness list (TFC-F-11), localized.
  List<String> missingItems(BuildContext context);

  /// Summary lines for the review step.
  List<MapEntry<String, String>> summary(BuildContext context);

  /// Payload objects (openRAL) for the given case. Called once on save.
  Future<List<Map<String, dynamic>>> buildPayloadObjects(
      {required String requestId, required List<Map<String, dynamic>> owners});
}

class UseCaseModule {
  UseCaseModule({
    required this.createInputController,
    required this.inputBuilder,
    this.responseBuilder,
    required this.statusOf,
  });

  final UseCaseInputController Function() createInputController;
  final UseCaseInputBuilder inputBuilder;
  final UseCaseResponseBuilder? responseBuilder;

  /// Display status from the case state (design §6.4).
  final DsStatusDisplay Function(BuildContext context, DsCaseView view)
      statusOf;
}

/// Group of a case in the "Solicitudes" tab.
enum DsCaseGroup { actionRequired, waiting, closed }

class DsStatusDisplay {
  const DsStatusDisplay(this.label, this.group, {this.isError = false});
  final String label;
  final DsCaseGroup group;
  final bool isError;
}

/// What the app knows about a case: derived from local objects only.
class DsCaseView {
  DsCaseView({
    required this.caseObject,
    required this.state,
    required this.stateAt,
    required this.responses,
    required this.isUploaded,
    this.reasonText,
    this.submissionDeadline,
    this.acceptedOfferId,
  });

  final Map<String, dynamic> caseObject;
  final String state;
  final DateTime? stateAt;
  final List<Map<String, dynamic>> responses;
  final bool isUploaded;
  final String? reasonText;
  final DateTime? submissionDeadline;
  final String? acceptedOfferId;
}

/// Registry of use cases: descriptors (declarative) and modules (code).
class UseCaseRegistry {
  UseCaseRegistry._();
  static final UseCaseRegistry instance = UseCaseRegistry._();

  static const _boxName = 'ds_usecases';

  final Map<String, UseCaseDescriptor> _descriptors = {
    'ggms.credit': UseCaseDescriptor.fromMap(ggmsCreditDescriptor),
  };
  final Map<String, UseCaseModule> _modules = {};

  void registerModule(String useCaseId, UseCaseModule module) =>
      _modules[useCaseId] = module;

  UseCaseDescriptor? descriptor(String useCaseId) => _descriptors[useCaseId];
  UseCaseModule? module(String useCaseId) => _modules[useCaseId];

  Iterable<UseCaseDescriptor> get descriptors => _descriptors.values;

  /// Loads descriptors cached from the cloud.
  Future<void> loadCached() async {
    try {
      final box = await Hive.openBox<String>(_boxName);
      for (final raw in box.values) {
        final d = UseCaseDescriptor.fromMap(
            Map<String, dynamic>.from(jsonDecode(raw) as Map));
        if (d.useCaseId.isNotEmpty) _descriptors[d.useCaseId] = d;
      }
    } catch (e) {
      debugPrint('UseCaseRegistry: cache not readable: $e');
    }
  }

  Future<void> store(Map<String, dynamic> raw) async {
    final d = UseCaseDescriptor.fromMap(raw);
    if (d.useCaseId.isEmpty) return;
    _descriptors[d.useCaseId] = d;
    try {
      final box = await Hive.openBox<String>(_boxName);
      await box.put(d.useCaseId, jsonEncode(raw));
    } catch (e) {
      debugPrint('UseCaseRegistry: could not cache ${d.useCaseId}: $e');
    }
  }
}
