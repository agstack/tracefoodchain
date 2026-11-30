import 'dart:convert';

import 'package:trace_foodchain_app/helpers/deep_copy_map.dart';
import 'package:trace_foodchain_app/helpers/field_trust.dart';
import 'package:trace_foodchain_app/helpers/national_id.dart';
import 'package:trace_foodchain_app/helpers/utc_time.dart';
import 'package:trace_foodchain_app/main.dart';
import 'package:trace_foodchain_app/services/open_ral_service.dart';

import 'ds_constants.dart';
import 'use_case_registry.dart';

/// Read access to the dataspace objects on the device.
///
/// Everything here is derived from the local openRAL store (Hive), which the
/// regular sync fills - cases, grants and the gateway's responses arrive the
/// same way as every other object. Works offline.
class DsStore {
  DsStore._();
  static final DsStore instance = DsStore._();

  Iterable<Map<String, dynamic>> _all() sync* {
    final box = localStorage;
    if (box == null || !box.isOpen) return;
    for (final raw in box.values) {
      yield Map<String, dynamic>.from(raw);
    }
  }

  static String ralTypeOf(Map<String, dynamic> doc) =>
      doc['template']?['RALType']?.toString() ?? '';

  static String prop(Map<String, dynamic> doc, String key) {
    final v = getSpecificPropertyfromJSON(doc, key);
    if (v == null || v == '-no data found-') return '';
    return v is String ? v : jsonEncode(v);
  }

  static dynamic propJson(Map<String, dynamic> doc, String key) {
    final v = getSpecificPropertyfromJSON(doc, key);
    if (v == null || v == '-no data found-' || v == '') return null;
    if (v is String) {
      try {
        return jsonDecode(v);
      } catch (_) {
        return v;
      }
    }
    return v;
  }

  static List<String> propList(Map<String, dynamic> doc, String key) {
    final v = propJson(doc, key);
    return v is List ? v.map((e) => e.toString()).toList() : <String>[];
  }

  List<Map<String, dynamic>> ofType(String ralType) =>
      _all().where((d) => ralTypeOf(d) == ralType).toList();

  Map<String, dynamic>? byUid(String uid) {
    final raw = localStorage?.get(uid);
    return raw == null ? null : deepCopyMap(Map<String, dynamic>.from(raw));
  }

  // ------------------------------------------------------------ farmers

  List<Map<String, dynamic>> farmers() => ofType('human')
      .where((h) =>
          prop(h, 'userRole') == 'Farmer' ||
          h['currentOwners'] is List &&
              (h['currentOwners'] as List)
                  .any((o) => o is Map && o['role'] == 'registrar'))
      .toList();

  static String nationalIdOf(Map<String, dynamic> human) {
    final ids = human['identity']?['alternateIDs'];
    if (ids is List) {
      for (final id in ids) {
        if (id is Map && id['issuedBy'] == 'National ID') {
          return id['UID']?.toString() ?? '';
        }
      }
    }
    return '';
  }

  static String nameOf(Map<String, dynamic> obj) =>
      obj['identity']?['name']?.toString() ?? '';

  /// Farmers whose name or national ID contains [query].
  List<Map<String, dynamic>> searchFarmers(String query) {
    final q = query.trim().toLowerCase();
    final digits = normalizeNationalId(query);
    final list = farmers();
    if (q.isEmpty) return list..sort(_byName);
    return list.where((f) {
      if (nameOf(f).toLowerCase().contains(q)) return true;
      final id = nationalIdOf(f);
      return digits.isNotEmpty && id.contains(digits);
    }).toList()
      ..sort(_byName);
  }

  static int _byName(Map<String, dynamic> a, Map<String, dynamic> b) =>
      nameOf(a).toLowerCase().compareTo(nameOf(b).toLowerCase());

  /// Farmer by UID, national ID or any alternate ID (QR code of the carnet).
  Map<String, dynamic>? findFarmerByCode(String code) {
    final c = code.trim();
    if (c.isEmpty) return null;
    final direct = byUid(c);
    if (direct != null && ralTypeOf(direct) == 'human') return direct;
    final digits = normalizeNationalId(c);
    for (final f in ofType('human')) {
      final ids = f['identity']?['alternateIDs'];
      if (ids is! List) continue;
      for (final id in ids) {
        if (id is! Map) continue;
        final uid = id['UID']?.toString() ?? '';
        if (uid == c || (digits.length >= 8 && uid == digits)) return f;
      }
    }
    return null;
  }

  // ------------------------------------------------------------ plots

  List<Map<String, dynamic>> farmsOf(String farmerUid) => ofType('farm')
      .where((farm) => ownerUidOfFarm(farm) == farmerUid)
      .toList();

  List<Map<String, dynamic>> fieldsOf(String farmerUid) {
    final farmUids = farmsOf(farmerUid).map(getObjectMethodUID).toSet();
    return ofType('field')
        .where((field) =>
            field['objectState'] != 'deleted' &&
            farmUids.contains(farmUidOfField(field)))
        .toList();
  }

  // ------------------------------------------------------------ grants

  List<Map<String, dynamic>> grantsOfSubject(String subjectUid) =>
      ofType(DsRalType.usageGrant)
          .where((g) => prop(g, 'subjectUID') == subjectUid)
          .toList()
        ..sort((a, b) => prop(b, 'grantedAt').compareTo(prop(a, 'grantedAt')));

  List<Map<String, dynamic>> grantsOfCase(String requestId) =>
      ofType(DsRalType.usageGrant)
          .where((g) => prop(g, 'requestId') == requestId)
          .toList();

  static bool isWithdrawn(Map<String, dynamic> grant) =>
      prop(grant, 'withdrawnAt').isNotEmpty;

  // ------------------------------------------------------------ cases

  /// Cases the user submitted or is the subject of; newest first.
  List<Map<String, dynamic>> cases({String? userUid, String? subjectUid}) {
    return ofType(DsRalType.dataspaceCase).where((c) {
      if (subjectUid != null) return prop(c, 'subjectUID') == subjectUid;
      if (userUid == null) return true;
      return prop(c, 'submittedByUID') == userUid ||
          prop(c, 'subjectUID') == userUid;
    }).toList()
      ..sort((a, b) => prop(b, 'capturedAt').compareTo(prop(a, 'capturedAt')));
  }

  List<Map<String, dynamic>> _methods(String ralType, String requestId) =>
      ofType(ralType).where((m) => prop(m, 'requestId') == requestId).toList();

  List<Map<String, dynamic>> responsesOf(String requestId) =>
      ofType(DsRalType.dataspaceResponse)
          .where((r) => prop(r, 'requestId') == requestId)
          .toList()
        ..sort(
            (a, b) => prop(a, 'occurredAt').compareTo(prop(b, 'occurredAt')));

  /// Offers of the latest offer list of the case, in the stable order the
  /// gateway assigned (`displayOrder`) - never sorted by attractiveness.
  List<Map<String, dynamic>> offersOf(String requestId) {
    final offers = ofType(DsRalType.creditOffer)
        .where((o) => prop(o, 'requestId') == requestId)
        .toList();
    final lists = responsesOf(requestId)
        .where((r) => prop(r, 'eventType') == 'OFFER_LIST')
        .toList();
    if (lists.isNotEmpty) {
      final normalized = propJson(lists.last, 'normalized');
      final ids = normalized is Map && normalized['offerIds'] is List
          ? (normalized['offerIds'] as List).map((e) => e.toString()).toSet()
          : null;
      if (ids != null && ids.isNotEmpty) {
        offers.retainWhere((o) => ids.contains(prop(o, 'offerId')));
      }
    }
    int order(Map<String, dynamic> o) =>
        int.tryParse(prop(o, 'displayOrder')) ?? 0;
    offers.sort((a, b) => order(a).compareTo(order(b)));
    return offers;
  }

  /// Gathers what the device knows about a case (design §6.4).
  DsCaseView viewOf(Map<String, dynamic> caseObject) {
    final requestId = getObjectMethodUID(caseObject);
    final responses = responsesOf(requestId);
    final submits = _methods(DsRalType.submitDataspaceCase, requestId);
    final uploaded = responses.isNotEmpty ||
        (submits.isNotEmpty && submits.every((m) => m['needsSync'] != true));

    String state = uploaded ? DsCaseState.submitted : DsCaseState.savedNotSent;
    DateTime? stateAt = parseStoredTime(prop(caseObject, 'capturedAt'));
    String? reason;
    DateTime? deadline;
    for (final r in responses) {
      final s = prop(r, 'caseState');
      if (s.isNotEmpty) {
        state = s;
        stateAt = parseStoredTime(prop(r, 'occurredAt')) ?? stateAt;
      }
      final normalized = propJson(r, 'normalized');
      if (normalized is Map) {
        final text = normalized['reasonText']?.toString();
        if (text != null && text.isNotEmpty) reason = text;
        final d = normalized['submissionDeadline']?.toString();
        if (d != null && d.isNotEmpty) deadline = parseStoredTime(d);
      }
    }

    // Local acts that the gateway has not answered yet.
    String? acceptedOffer;
    final accepts = _methods(DsRalType.acceptDataspaceOffer, requestId);
    if (accepts.isNotEmpty) {
      acceptedOffer = prop(accepts.last, 'offerId');
      if (state == DsCaseState.offersAvailable) {
        state = DsCaseState.acceptanceSent;
      }
    }
    if (_methods(DsRalType.withdrawDataspaceCase, requestId).isNotEmpty &&
        !DsCaseState.terminal.contains(state)) {
      state = DsCaseState.withdrawn;
    }

    return DsCaseView(
      caseObject: caseObject,
      state: state,
      stateAt: stateAt,
      responses: responses,
      isUploaded: uploaded,
      reasonText: reason,
      submissionDeadline: deadline,
      acceptedOfferId: acceptedOffer,
    );
  }

  /// Open case of [subjectUid] for [offeringId], if any (one at a time).
  Map<String, dynamic>? openCaseFor(String subjectUid, String offeringId) {
    for (final c in cases(subjectUid: subjectUid)) {
      if (prop(c, 'offeringId') != offeringId) continue;
      if (!DsCaseState.terminal.contains(viewOf(c).state)) return c;
    }
    return null;
  }

  /// Number of local dataspace methods still waiting for upload.
  int pendingUploads() => _all()
      .where((d) =>
          d['needsSync'] == true &&
          {
            DsRalType.grantDataUsage,
            DsRalType.revokeDataUsage,
            DsRalType.submitDataspaceCase,
            DsRalType.acceptDataspaceOffer,
            DsRalType.withdrawDataspaceCase,
            DsRalType.attachCaseEvidence,
          }.contains(ralTypeOf(d)))
      .length;
}

/// Display status of a case, using the use case module if there is one.
DsStatusDisplay genericStatus(DsCaseView view) {
  if (DsCaseState.terminal.contains(view.state)) {
    return DsStatusDisplay(view.state, DsCaseGroup.closed);
  }
  if (view.state == DsCaseState.savedNotSent ||
      view.state == DsCaseState.offersAvailable) {
    return DsStatusDisplay(view.state, DsCaseGroup.actionRequired);
  }
  return DsStatusDisplay(view.state, DsCaseGroup.waiting);
}

String utcNow() => utcNowIso();
