import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:trace_foodchain_app/helpers/utc_time.dart';
import 'package:trace_foodchain_app/main.dart';
import 'package:trace_foodchain_app/services/open_ral_service.dart';

import 'ds_constants.dart';

/// Object types of the dataspace that the app reads locally.
const _dsObjectTypes = {
  DsRalType.dataspaceCase,
  DsRalType.dataspaceResponse,
  DsRalType.creditOffer,
  DsRalType.riskAssessment,
  DsRalType.usageGrant,
  DsRalType.creditApplication,
};

bool _pullRunning = false;

/// Fetches the dataspace objects of the signed-in user (as subject or acting
/// party) straight from `TFC_objects` into the local store.
///
/// The regular sync does this too, but the landscape web app never pulls from
/// the cloud (`syncFromCloud: !isWebLandscape`), so answers of the gateway -
/// case states, offers - would never reach it. This query is small: only the
/// objects the gateway and the user wrote for dataspace cases.
///
/// Returns the number of new or changed local documents.
Future<int> pullDataspaceObjects() async {
  if (_pullRunning) return 0;
  final box = localStorage;
  final uid = FirebaseAuth.instance.currentUser?.uid;
  if (box == null || !box.isOpen || uid == null || uid.isEmpty) return 0;
  _pullRunning = true;
  try {
    final objects = FirebaseFirestore.instance.collection('TFC_objects');
    final snapshots = await Future.wait([
      for (final role in const ['actingParty', 'subject'])
        objects.where('currentOwners',
            arrayContains: {'UID': uid, 'role': role}).get(),
    ]);
    final updates = <String, Map<dynamic, dynamic>>{};
    for (final snap in snapshots) {
      for (final doc in snap.docs) {
        final data = _plain(doc.data()) as Map<String, dynamic>;
        if (!_dsObjectTypes.contains(data['template']?['RALType'])) continue;
        final docUid = getObjectMethodUID(data);
        if (docUid.isEmpty) continue;
        final local = box.get(docUid);
        // Never overwrite a local version that still waits for upload.
        if (local != null && local['needsSync'] == true) continue;
        if (local != null && _sameDoc(local, data)) continue;
        data.remove('needsSync');
        updates[docUid] = data;
      }
    }
    // The subject (farmer) of each case: needed to show the name and to
    // check the identification when an offer is accepted.
    final subjectUids = <String>{};
    for (final c in [
      ...box.values,
      ...updates.values,
    ].where((d) => d['template']?['RALType'] == DsRalType.dataspaceCase)) {
      final s = getSpecificPropertyfromJSON(
          Map<String, dynamic>.from(c), 'subjectUID');
      if (s is String && s.isNotEmpty && s != '-no data found-') {
        subjectUids.add(s);
      }
    }
    subjectUids
        .removeWhere((s) => box.containsKey(s) || updates.containsKey(s));
    Future<DocumentSnapshot<Map<String, dynamic>>?> fetch(String s) async {
      try {
        return await objects.doc(s).get();
      } catch (e) {
        debugPrint('[DS] subject $s not readable: $e');
        return null;
      }
    }

    final subjects = await Future.wait(subjectUids.map(fetch));
    for (final snap in subjects) {
      if (snap == null || !snap.exists) continue;
      final data = _plain(snap.data()) as Map<String, dynamic>;
      data.remove('needsSync');
      updates[snap.id] = data;
    }
    if (updates.isNotEmpty) await box.putAll(updates);
    debugPrint('[DS] pulled ${updates.length} dataspace object(s)');
    return updates.length;
  } catch (e) {
    debugPrint('[DS] dataspace pull failed: $e');
    return 0;
  } finally {
    _pullRunning = false;
  }
}

bool _sameDoc(Map<dynamic, dynamic> a, Map<String, dynamic> b) =>
    _canonical(a) == _canonical(b);

String _canonical(dynamic v) {
  if (v is Map) {
    final keys = v.keys
        .map((k) => k.toString())
        .where((k) => k != 'needsSync')
        .toList()
      ..sort();
    return '{${keys.map((k) => '$k:${_canonical(v[k])}').join(',')}}';
  }
  if (v is List) return '[${v.map(_canonical).join(',')}]';
  return '$v';
}

/// Firestore values as plain JSON types (timestamps as UTC ISO text).
dynamic _plain(dynamic v) {
  if (v is Timestamp) return toUtcIso(v.toDate());
  if (v is Map) {
    return <String, dynamic>{
      for (final e in v.entries) e.key.toString(): _plain(e.value)
    };
  }
  if (v is List) return v.map(_plain).toList();
  return v;
}
