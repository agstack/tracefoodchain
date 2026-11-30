import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:geolocator/geolocator.dart';
import 'package:trace_foodchain_app/helpers/deep_copy_map.dart';
import 'package:trace_foodchain_app/helpers/utc_time.dart';
import 'package:trace_foodchain_app/main.dart';
import 'package:trace_foodchain_app/services/get_device_id.dart';
import 'package:trace_foodchain_app/services/open_ral_service.dart';
import 'package:uuid/uuid.dart';

import 'ds_constants.dart';
import 'ds_store.dart';
import 'ds_templates.dart';
import 'use_case_registry.dart';

/// How the subject (farmer) was identified for an act (design §6.5, §9).
class DsIdentification {
  DsIdentification({
    required this.subject,
    required this.method,
    required this.numberSource,
    required this.nationalId,
    this.evidenceImage,
    this.evidenceHash = '',
    this.position,
  });

  final Map<String, dynamic> subject;
  final String method;
  final String numberSource;
  final String nationalId;

  /// openRAL image object (photo of the ID card or of the farmer).
  final Map<String, dynamic>? evidenceImage;

  /// SHA-256 over the evidence (photo bytes or scanned code).
  final String evidenceHash;
  final Position? position;

  String get subjectUid => getObjectMethodUID(subject);

  Map<String, dynamic> get geolocationJson => position == null
      ? {}
      : {
          'latitude': position!.latitude,
          'longitude': position!.longitude,
          'accuracyM': position!.accuracy,
        };
}

String sha256Hex(List<int> bytes) => sha256.convert(bytes).toString();
String sha256OfText(String text) => sha256Hex(utf8.encode(text));
String sha256OfBytes(Uint8List bytes) => sha256Hex(bytes);

const _uuid = Uuid();

/// Template from the local store; falls back to the built-in one, so a device
/// with an old template box still writes the current version.
Future<Map<String, dynamic>> _template(String ralType) async {
  final t = await getOpenRALTemplate(ralType);
  if (t.isNotEmpty) return t;
  return deepCopyMap(dataspaceTemplates
      .firstWhere((x) => x['template']['RALType'] == ralType));
}

Map<String, dynamic> _set(
        Map<String, dynamic> doc, String key, dynamic value) =>
    setSpecificPropertyJSON(
        doc,
        key,
        value,
        value is Map || value is List
            ? 'json'
            : value is int
                ? 'int'
                : value is double
                    ? 'double'
                    : value is bool
                        ? 'boolean'
                        : 'String');

Future<Map<String, dynamic>> _executor() async {
  final user = await ensureAppUserDoc();
  if (user == null) {
    throw StateError('No user object - sign in again');
  }
  return user;
}

String _currentUid() => FirebaseAuth.instance.currentUser?.uid ?? '';

/// Owners of case objects: subject and acting party (contract §1.1).
List<Map<String, dynamic>> _owners(String subjectUid) {
  final acting = _currentUid();
  return [
    {'UID': subjectUid, 'role': 'subject'},
    if (acting.isNotEmpty && acting != subjectUid)
      {'UID': acting, 'role': 'actingParty'},
  ];
}

/// Writes a finished, signed method with its output objects.
Future<Map<String, dynamic>> _persist(
  Map<String, dynamic> job, {
  List<(Map<String, dynamic>, String)> inputs = const [],
  List<(Map<String, dynamic>, String)> outputs = const [],
}) async {
  job['executor'] = await _executor();
  job['methodState'] = 'finished';
  setObjectMethodUID(job, _uuid.v4());
  final methodUid = getObjectMethodUID(job);
  final ralType = job['template']['RALType'];

  for (final (obj, role) in inputs) {
    addInputobject(job, obj, role);
  }
  for (final (obj, role) in outputs) {
    final history = (obj['methodHistoryRef'] as List?) ?? [];
    if (!history.any((h) => h is Map && h['UID'] == methodUid)) {
      history.add({'UID': methodUid, 'RALType': ralType});
    }
    obj['methodHistoryRef'] = history;
    await setObjectMethod(obj, false, false);
    addOutputobject(job, await getLocalObjectMethod(getObjectMethodUID(obj)),
        role);
  }
  return setObjectMethod(job, true, true);
}

/// Grant for one purpose of a use case (design §7.1). Returns the grant.
Future<Map<String, dynamic>> grantDataUsage({
  required DsIdentification identification,
  required UseCaseDescriptor useCase,
  required UseCasePurpose purpose,
  required String requestId,
  required String consentStatementVersion,
  required String consentStatementText,
}) async {
  final now = utcNowIso();
  var grant = await _template(DsRalType.usageGrant);
  final grantId = _uuid.v4();
  setObjectMethodUID(grant, grantId);
  grant['identity']['name'] = '${purpose.purpose} - ${useCase.useCaseId}';
  grant['currentOwners'] = _owners(identification.subjectUid);
  grant = _set(grant, 'grantId', grantId);
  grant = _set(grant, 'subjectUID', identification.subjectUid);
  grant = _set(grant, 'actingPartyUID', _currentUid());
  grant = _set(grant, 'purpose', purpose.purpose);
  grant = _set(grant, 'granteeParticipants', purpose.grantees);
  grant = _set(grant, 'dataCategories', purpose.dataCategories);
  grant = _set(grant, 'scope', purpose.scope);
  grant = _set(grant, 'requestId', purpose.scope == 'CASE' ? requestId : '');
  grant = _set(grant, 'useCaseId', useCase.useCaseId);
  grant = _set(grant, 'instrumentVersion', purpose.instrument);
  grant = _set(grant, 'grantedAt', now);
  grant = _set(grant, 'identificationMethod', identification.method);
  grant = _set(grant, 'evidenceRef',
      identification.evidenceImage == null
          ? ''
          : getObjectMethodUID(identification.evidenceImage!));
  grant = _set(grant, 'evidenceHash', identification.evidenceHash);
  grant = _set(grant, 'representationChannel', _channel(identification));
  grant['linkedObjectRef'] = [
    {
      'UID': identification.subjectUid,
      'RALType': 'human',
      'role': 'subject'
    },
  ];

  var job = await _template(DsRalType.grantDataUsage);
  job = _set(job, 'purpose', purpose.purpose);
  job = _set(job, 'requestId', requestId);
  job = _set(job, 'consentStatementVersion', consentStatementVersion);
  job = _set(job, 'consentStatementHash', sha256OfText(consentStatementText));
  await _persist(job, inputs: [
    (identification.subject, 'subject')
  ], outputs: [
    (grant, 'grant'),
  ]);
  return (await getLocalObjectMethod(grantId));
}

/// The user acts for themselves: their own object, or a farmer account
/// applying for the farmer it identified (registered by a registrar under
/// another UID than the account).
bool _actsForSelf(String subjectUid) {
  if (subjectUid == _currentUid()) return true;
  final user = appUserDoc;
  return user != null && DsStore.prop(user, 'userRole') == 'Farmer';
}

String _channel(DsIdentification identification) =>
    _actsForSelf(identification.subjectUid)
        ? DsChannel.fieldAppSelf
        : DsChannel.fieldAppAssisted;

/// Withdraws a grant (design §7.3). Works offline.
Future<void> revokeDataUsage(Map<String, dynamic> grant,
    {String reason = ''}) async {
  final oldVersion = deepCopyMap(grant);
  final now = utcNowIso();
  var newVersion = deepCopyMap(grant);
  final channel = _actsForSelf(DsStore.prop(grant, 'subjectUID'))
      ? DsChannel.fieldAppSelf
      : DsChannel.fieldAppAssisted;
  newVersion = _set(newVersion, 'withdrawnAt', now);
  newVersion = _set(newVersion, 'withdrawalChannel', channel);

  var job = await _template(DsRalType.revokeDataUsage);
  job = _set(job, 'grantId', getObjectMethodUID(grant));
  job = _set(job, 'withdrawnAt', now);
  job = _set(job, 'withdrawalChannel', channel);
  job = _set(job, 'reason', reason);
  await _persist(job,
      inputs: [(oldVersion, 'grant')], outputs: [(newVersion, 'grant')]);
}

/// Saves a case with its payload and sends it with the next sync (design
/// §6.5 step 6). Grants must have been created before for [requestId].
Future<Map<String, dynamic>> submitDataspaceCase({
  required String requestId,
  required UseCaseDescriptor useCase,
  required String offeringId,
  required DsIdentification identification,
  required List<Map<String, dynamic>> plots,
  required List<Map<String, dynamic>> grants,
  required List<Map<String, dynamic>> payload,
}) async {
  final now = utcNowIso();
  final subjectUid = identification.subjectUid;
  var caseObj = await _template(DsRalType.dataspaceCase);
  setObjectMethodUID(caseObj, requestId);
  caseObj['identity']['name'] =
      '${useCase.useCaseId} - ${DsStore.nameOf(identification.subject)}';
  caseObj['currentOwners'] = _owners(subjectUid);
  final self = _actsForSelf(subjectUid);
  String deviceId = '';
  try {
    deviceId = await getDeviceId();
  } catch (_) {}
  caseObj = _set(caseObj, 'requestId', requestId);
  caseObj = _set(caseObj, 'useCaseId', useCase.useCaseId);
  caseObj = _set(caseObj, 'useCaseVersion', useCase.version);
  caseObj = _set(caseObj, 'offeringId', offeringId);
  caseObj = _set(caseObj, 'subjectUID', subjectUid);
  caseObj = _set(caseObj, 'submittedByUID', _currentUid());
  caseObj = _set(caseObj, 'submittedByRole',
      self ? DsSubmittedByRole.self : DsSubmittedByRole.intermediary);
  caseObj = _set(caseObj, 'identificationMethod', identification.method);
  caseObj = _set(caseObj, 'identityNumberSource', identification.numberSource);
  caseObj = _set(caseObj, 'nationalId', identification.nationalId);
  caseObj = _set(caseObj, 'grantUIDs', grants.map(getObjectMethodUID).toList());
  caseObj = _set(caseObj, 'plotUIDs', plots.map(getObjectMethodUID).toList());
  caseObj =
      _set(caseObj, 'payloadUIDs', payload.map(getObjectMethodUID).toList());
  caseObj = _set(caseObj, 'capturedOnDeviceId', deviceId);
  caseObj = _set(caseObj, 'capturedAt', now);
  caseObj = _set(caseObj, 'capturedGeolocation', identification.geolocationJson);
  caseObj = _set(caseObj, 'representationChannel', _channel(identification));
  caseObj['linkedObjectRef'] = [
    {'UID': subjectUid, 'RALType': 'human', 'role': 'subject'},
    for (final p in plots)
      {'UID': getObjectMethodUID(p), 'RALType': 'field', 'role': 'plot'},
    for (final g in grants)
      {'UID': getObjectMethodUID(g), 'RALType': 'usageGrant', 'role': 'grant'},
    if (identification.evidenceImage != null)
      {
        'UID': getObjectMethodUID(identification.evidenceImage!),
        'RALType': 'image',
        'role': 'identificationEvidence'
      },
  ];

  var job = await _template(DsRalType.submitDataspaceCase);
  job = _set(job, 'requestId', requestId);
  job = _set(job, 'useCaseId', useCase.useCaseId);
  job = _set(job, 'offeringId', offeringId);
  await _persist(job, inputs: [
    (identification.subject, 'subject'),
    for (final p in plots) (p, 'plot'),
    for (final g in grants) (g, 'grant'),
  ], outputs: [
    (caseObj, 'case'),
    if (identification.evidenceImage != null)
      (identification.evidenceImage!, 'evidence'),
    for (final p in payload) (p, 'payload'),
  ]);
  return (await getLocalObjectMethod(requestId));
}

/// Acceptance of exactly one offer by the subject (TFC-F-22/23).
Future<void> acceptDataspaceOffer({
  required Map<String, dynamic> caseObject,
  required Map<String, dynamic> offer,
  required DsIdentification identification,
  required String confirmationTextVersion,
}) async {
  final requestId = getObjectMethodUID(caseObject);
  var job = await _template(DsRalType.acceptDataspaceOffer);
  job = _set(job, 'requestId', requestId);
  job = _set(job, 'offerId', DsStore.prop(offer, 'offerId'));
  job = _set(job, 'acceptedAt', utcNowIso());
  job = _set(job, 'identificationMethod', identification.method);
  job = _set(job, 'evidenceRef',
      identification.evidenceImage == null
          ? ''
          : getObjectMethodUID(identification.evidenceImage!));
  job = _set(job, 'evidenceHash', identification.evidenceHash);
  job = _set(job, 'acceptanceGeolocation', identification.geolocationJson);
  job = _set(job, 'confirmationTextVersion', confirmationTextVersion);
  await _persist(job, inputs: [
    (caseObject, 'case'),
    (offer, 'offer'),
    (identification.subject, 'subject'),
  ], outputs: [
    if (identification.evidenceImage != null)
      (identification.evidenceImage!, 'evidence'),
  ]);
}

/// Withdrawal of a case before a decision (TFC-F-16).
Future<void> withdrawDataspaceCase(Map<String, dynamic> caseObject,
    {String reason = ''}) async {
  var job = await _template(DsRalType.withdrawDataspaceCase);
  job = _set(job, 'requestId', getObjectMethodUID(caseObject));
  job = _set(job, 'reason', reason);
  job = _set(job, 'withdrawnAt', utcNowIso());
  await _persist(job, inputs: [(caseObject, 'case')]);
}

/// Additional evidence for an existing case (TFC-F-35).
Future<void> attachCaseEvidence({
  required Map<String, dynamic> caseObject,
  required Map<String, dynamic> image,
  required String evidenceHash,
  required String evidenceType,
  String note = '',
}) async {
  var job = await _template(DsRalType.attachCaseEvidence);
  job = _set(job, 'requestId', getObjectMethodUID(caseObject));
  job = _set(job, 'evidenceType', evidenceType);
  job = _set(job, 'evidenceHash', evidenceHash);
  job = _set(job, 'note', note);
  await _persist(job,
      inputs: [(caseObject, 'case')], outputs: [(image, 'evidence')]);
}

/// Owners for payload objects built by use case modules.
List<Map<String, dynamic>> dsOwnersFor(String subjectUid) =>
    _owners(subjectUid);

/// Sets a specific property with the unit derived from the value.
Map<String, dynamic> dsSetProperty(
        Map<String, dynamic> doc, String key, dynamic value) =>
    _set(doc, key, value);

/// Template of a dataspace object (local box or built-in).
Future<Map<String, dynamic>> dsTemplate(String ralType) => _template(ralType);
