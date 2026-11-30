//This is a collection of services for working with openRAL
//It has to work online and offline, so we have to use Hive to store templates
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:trace_foodchain_app/helpers/deep_copy_map.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:json_path/json_path.dart';
import 'package:share_plus/share_plus.dart';
import 'package:trace_foodchain_app/helpers/database_helper.dart';
import 'package:trace_foodchain_app/helpers/json_full_double_to_int.dart';
import 'package:trace_foodchain_app/helpers/object_diff.dart';
import 'package:trace_foodchain_app/helpers/sort_json_alphabetically.dart';
import 'package:trace_foodchain_app/main.dart';
import 'package:trace_foodchain_app/models/user_scope.dart';
import 'package:trace_foodchain_app/repositories/initial_data.dart';
import 'package:trace_foodchain_app/screens/settings_screen.dart';
import 'package:trace_foodchain_app/services/media_outbox_service.dart';
import 'package:uuid/uuid.dart';
import 'package:trace_foodchain_app/helpers/utc_time.dart';

var uuid = const Uuid();

//! 1. CloudConnectors

Future<Map<String, Map<String, dynamic>>> getCloudConnectors() async {
  Map<String, Map<String, dynamic>> rList = {};

  //Always populate with cloudConnectors from initial repo
  for (final cc in initialCloudConnectors) {
    final domain = getSpecificPropertyfromJSON(cc, "cloudDomain");
    rList.addAll({domain: cc});
    if (localStorage != null) {
      //update local storage

      localStorage!.put(getObjectMethodUID(cc), cc);
    }
  }

  return rList;
}

dynamic getCloudConnectionProperty(String domain, connectorType, property) {
  dynamic rObject;
  try {
    // domain und subconnector suchen (connectorType)
    Map<String, dynamic> subConnector = deepCopyMap(
        cloudConnectors[domain]!["linkedObjects"].firstWhere(
            (subConnector) => subConnector["role"] == connectorType));
    //read requested property
    rObject = getSpecificPropertyfromJSON(subConnector, property);
  } catch (e) {
    rObject = null;
  }

  return rObject;
}

//! 2. getTemplate: get an empty openRAL object or method template from local template storage

Future<Map<String, dynamic>> getOpenRALTemplate(String templateName) async {
  Map<String, dynamic> rMap = {};
  try {
    Map<String, dynamic> res =
        json.decode(json.encode(openRALTemplates.get(templateName)));
    rMap = deepCopyMap(res);
  } catch (e) {}
  return rMap;
}

Future<Map<String, dynamic>> getRALObjectMethodTemplateAsJSON(
    String objectType) async {
  Map<String, dynamic> json = {};

  try {
// Get a JSON template via REST API from RAL mothership
    var url2 =
        '${getCloudConnectionProperty("open-ral.io", "cloudFunctionsConnector", "smartRequestTemplateWeb")["url"]}?apiKey=${getCloudConnectionProperty("open-ral.io", "cloudFunctionsConnector", "apiKey")}&templateName=$objectType&returnFormat=JSON'; //no version requested = most current version
    Uri uri2 = Uri.parse(url2);

    var response2 = await http.get(uri2);
    if (response2.statusCode == 200) {
      //Valides Template kam zurück
      try {
        json = jsonDecode(response2.body);
      } catch (e) {}
    } else {}

    // _json = jsonDecode(jsonString);
  } catch (e) {
    //ToDo: Handle errors
  }

  return json;
}

//Get object or method from local database
Future<Map<String, dynamic>> getLocalObjectMethod(
    String objectMethodUID) async {
  Map<String, dynamic> doc2 = {};
  try {
    // Documents are stored under their UID (see setObjectMethod), so the
    // direct lookup is the normal case. The scan below only remains as a
    // fallback for documents stored under another key.
    final direct = localStorage!.get(objectMethodUID);
    if (direct != null &&
        direct['identity'] != null &&
        direct['identity']["UID"] == objectMethodUID) {
      return deepCopyMap(direct);
    }
    for (var doc in localStorage!.values) {
      if (doc['identity'] != null &&
          doc['identity']["UID"] == objectMethodUID) {
        doc2 = deepCopyMap(doc);
        break;
      }
      //return doc2;
    }
  } catch (e) {
    return {};
  }

  return doc2;
}

// a) IDENTITY
String getObjectMethodUID(Map<String, dynamic> objectMethod) {
  try {
    return objectMethod["identity"]["UID"];
  } catch (e) {
    return "";
  }
}

// b) LOCATION

// c) METHODHISTORY

// d) SPECIFIC PROPERTIES
dynamic getSpecificPropertyfromJSON(
    Map<String, dynamic> jsonDoc, String property) {
  dynamic rstring;
  final ssnodes = jsonDoc["specificProperties"];

//! ***************** Legacy Map ************************
  if (ssnodes is Map) {
    try {
      rstring = ssnodes[property];
      if (rstring == null) return "-no data found-";
      return rstring;
    } catch (e) {
      return "-no data found-";
    }
  } else {
    try {
      for (var node in ssnodes) {
        if (node["name"] != null) {
          if (node["name"] == property) {
            rstring = node["value"];
          }
        } else {
          if (node["key"] == property) {
            rstring = node["value"];
          }
        }
      }
    } catch (e) {}
    rstring ??= '-no data found-';
    return rstring;
  }
}

String getSpecificPropertyUnitfromJSON(
    Map<String, dynamic> jsonDoc, String property) {
  String rstring = '-no data found-';
  final ssnodes = jsonDoc["specificProperties"];
  for (var node in ssnodes) {
    if (node["name"] != null) {
      if (node["name"] == property) {
        rstring = node["unit"];
      }
    } else {
      if (node["key"] == property) {
        rstring = node["unit"];
      }
    }
  }
  return rstring;
}
// e) LINKED OBJECTS / OBJECT REFERENCES

// f) INPUTOBJECTS

// d) OUTPUTOBJECTS

//! 4.#########  setters for working with openRAL objects ########

Future<Map<String, dynamic>> setObjectMethod(
    Map<String, dynamic> objectMethod, bool signMethod, bool markForSyncToCloud,
    {bool syncFromCloud = true}) async {
  //Make sure it gets a valid
  if (getObjectMethodUID(objectMethod) == "") {
    throw ("ERROR: Object or Method has no UID!");
  } else {
    //***************  EXISTING OBJECT OR METHOD ***************
    if (objectMethod.containsKey("existenceStarts")) {
      //EXISTING METHOD
      if (objectMethod["existenceStarts"] == null) {
        // UTC als Text - signiert und hochgeladen wird genau dieser Wert
        // (siehe utc_time.dart).
        objectMethod["existenceStarts"] = utcNowIso();
      }
      //***************  EXISTING METHOD TO SIGN ***************
      if (signMethod == true) {
        //!DIGITAL SIGNATURE
        //if state is finished, always sign complete method
        //if is running and change container, it is an "inbox" method missing the container in io and oo
        //if is running and change owner, it is an "inbox" method missing the owner in io and oo
        //
        String signingObject = "";
        List<String> pathsToSign = ["\$"];
        //Online sale: We do not know the new container yet, but we know the content
        if ((objectMethod["methodState"] == "running") &&
            (objectMethod["template"]["RALType"] == "changeContainer")) {
          pathsToSign = [
            //sale online process, new container not yet known
            "\$.identity.UID",
            "\$.inputObjects[?(@.role=='item')]",
            //The new state of the item (with new container is not known at that time)
          ];
        }
        signingObject = createSigningObject(pathsToSign, objectMethod);
        // await Share.share(signingObject);
        if (kDebugMode) {
          // await Share.share(signingObject);
        }
        //
        //
        //
        //

        final signature =
            await digitalSignature.generateSignature(signingObject);
        if (objectMethod["digitalSignatures"] == null) {
          objectMethod["digitalSignatures"] = [];
        }
        objectMethod["digitalSignatures"].add({
          "signature": signature,
          "signerUID": FirebaseAuth.instance.currentUser?.uid,
          // "signedContent": ["\$"]
          "signedContent": pathsToSign
        });
      }
    }
  }

  if (objectMethod["role"] != null) {
    objectMethod.remove("role");
    //Remove unwanted role declaration of objects
  }

  //!tag for syncing with cloud
  if (markForSyncToCloud) objectMethod["needsSync"] = true;

  //Local storage
  await localStorage!.put(getObjectMethodUID(objectMethod), objectMethod);

  // Upload if tagged for this. The upload runs in the background (debounced,
  // push only) instead of blocking the caller until a complete sync cycle -
  // pull included - has finished. Connectivity and the upload pause are
  // checked when it runs; offline the item keeps its needsSync flag and goes
  // out with the next sync run.
  // [syncFromCloud] is no longer used here: the pull is left to the periodic
  // timer, the connectivity trigger and "sync now".
  if (objectMethod["needsSync"] == true) {
    cloudSyncService.scheduleSaveTriggeredSync();
  }
  return objectMethod;
}

// a) IDENTITY
Map<String, dynamic> setObjectMethodUID(
    Map<String, dynamic> objectMethod, String uid) {
  Map<String, dynamic> rMap = objectMethod;
  objectMethod["identity"]["UID"] = uid;

  // Tag dependent on isTestmode
  if (isTestmode) {
    objectMethod["isTestmode"] = true;
  }
  //once marked as testdata, it will always stay test data

  return rMap;
}

// b) LOCATION

// c) METHODHISTORY

// d) SPECIFIC PROPERTIES
Map<String, dynamic> setSpecificPropertyJSON(
    Map<String, dynamic> jsonDoc, String name, dynamic value, String unit) {
  Map<String, dynamic> jdoc = deepCopyMap(jsonDoc);
  String newUnit = "";
  if (unit == "") {
    newUnit = getSpecificPropertyUnitfromJSON(jsonDoc, name);
  } else {
    newUnit = unit;
  }
  try {
    jdoc["specificProperties"]
            .firstWhere((o) => o["name"] == name || o["key"] == name)['value'] =
        value;
    jdoc["specificProperties"]
            .firstWhere((o) => o["name"] == name || o["key"] == name)['unit'] =
        newUnit;
  } catch (e) {
//Property does not exist, add...
    try {
      (jdoc["specificProperties"] as List)
          .add({"key": name, "value": value, "unit": newUnit});
    } catch (e) {
      Map<String, dynamic> myAdd = {
        "key": name,
        "value": value,
        "unit": newUnit
      };

      (jdoc["specificProperties"] as List).add(myAdd);
    }
  }
  return jdoc;
}
// e) LINKED OBJECTS / OBJECT REFERENCES

// f) INPUTOBJECTS
Map<String, dynamic> addInputobject(
    Map<String, dynamic> method, Map<String, dynamic> object, String role) {
  if (method['inputObjects'] == null) {
    method['inputObjects'] = [];
  }
// Create a deep copy of the object using json encode/decode
  Map<String, dynamic> objectCopy = safeDeepCopy(object);

// Extract UID from the object copy to be added
  var newObjectUID = objectCopy['identity']?['UID'];

  // Find the index of the object with the same UID, if it exists
  int index = method['inputObjects']
      .indexWhere((o) => o['identity']?['UID'] == newObjectUID);

  if (index == -1) {
    // If the object does not exist, add it to the list
    objectCopy["role"] = role;
    method['inputObjects'].add(objectCopy);
  } else {
    // If the object exists, replace it

    objectCopy["role"] = role; // Ensure the role is updated
    method['inputObjects'][index] = objectCopy;
  }

// // Check if 'inputObjects' already contains an object with the same UID
//   bool exists =
//       method['inputObjects'].any((o) => o['identity']?['UID'] == newObjectUID);

//   if (!exists) {
//     objectCopy["role"] = role;
//     method['inputObjects'].add(objectCopy);
//   } else {
//
//   }

  return method;
}

// d) OUTPUTOBJECTS
Map<String, dynamic> addOutputobject(
    Map<String, dynamic> method, Map<String, dynamic> object, String role) {
  if (method['outputObjects'] == null) {
    method['outputObjects'] = [];
  }
// Create a deep copy of the object using json encode/decode
  Map<String, dynamic> objectCopy = safeDeepCopy(object);

  // Extract UID from the object to be added
  var newObjectUID = objectCopy['identity']?['UID'];

  // Find the index of the object with the same UID, if it exists
  int index = method['outputObjects']
      .indexWhere((o) => o['identity']?['UID'] == newObjectUID);

  if (index == -1) {
    // If the object does not exist, add it to the list
    objectCopy["role"] = role;
    method['outputObjects'].add(objectCopy);
  } else {
    // If the object exists, replace it

    objectCopy["role"] = role; // Ensure the role is updated
    method['outputObjects'][index] = objectCopy;
  }

  return method;
}

Future updateMethodHistories(Map<String, dynamic> jsonDoc) async {
  final methodUID = jsonDoc["identity"]["UID"];
  final methodRALType = jsonDoc["template"]["RALType"];
//Alle inputObject und outputobjects extrahieren
//Für jedes Objekt: Objekt laden, MethodHistoryRef holen - schaun ob das Objekt schon dranhängt, ansonsten dranhängen
  final ouidList = [];
  if (jsonDoc["inputObjects"] != null)
    for (final obj in jsonDoc["inputObjects"]) {
      ouidList.add(obj["identity"]["UID"]);
    }

  if (jsonDoc["inputObjectsRef"] != null)
    for (final obj in jsonDoc["inputObjectsRef"]) {
      if (!ouidList.contains(obj["UID"])) ouidList.add(obj["UID"]);
    }

  if (jsonDoc["outputObjects"] != null)
    for (final obj in jsonDoc["outputObjects"]) {
      if (!ouidList.contains(obj["UID"])) ouidList.add(obj["identity"]["UID"]);
    }

  if (jsonDoc["outputObjectsRef"] != null)
    for (final obj in jsonDoc["outputObjectsRef"]) {
      if (!ouidList.contains(obj["UID"])) ouidList.add(obj["UID"]);
    }

  for (final uid in ouidList) {
    // WP A1: remember which method references a media item. Its local copy is
    // only released once that method itself has reached the cloud (no orphans).
    if (mediaOutbox.isOpen && mediaOutbox.get(uid) != null) {
      await mediaOutbox.linkMethod(uid, methodUID);
    }

    final oDoc = await getLocalObjectMethod(uid);
    if (oDoc.isNotEmpty) {
      try {
        if (oDoc["methodHistoryRef"]
            .firstWhere((element) => element["UID"] == methodUID,
                orElse: () => {})
            .isEmpty) {
          //Check if already in List

          oDoc["methodHistoryRef"]
              .add({"UID": methodUID, "RALType": methodRALType});

          await setObjectMethod(oDoc, false, false);
        } else {}
      } catch (e) {
        oDoc["methodHistoryRef"] = {"UID": methodUID, "RALType": methodRALType};

        await setObjectMethod(oDoc, false, false);
      }
    }
  }
}

// ToDo: Convert to API call
Future<List<Map<String, dynamic>>> getFirebaseObjectsByAlternateUID(
    String uid) async {
  final querySnapshot = await FirebaseFirestore.instance
      .collection('TFC_objects')
      .where('identity.alternateIDs',
          arrayContains: {'UID': uid, 'issuedBy': 'Asset Registry'}).get();

  return querySnapshot.docs
      .map((doc) => doc.data() as Map<String, dynamic>)
      .toList();
}

// ToDo: Convert to API call - this is a helper function to get all objects of the current user - self-registred fields!
Stream<QuerySnapshot> getMyObjectsStream() {
  String? currentUserUID = appUserDoc?["identity"]["UID"];
  if (currentUserUID == null) {
    throw Exception('User not authenticated');
  }

  debugPrint('Getting objects for user UID: $currentUserUID');

  return FirebaseFirestore.instance.collection('TFC_objects').where(
      'currentOwners',
      arrayContains: {'UID': currentUserUID}).snapshots();
}

// Returns all field objects from the database regardless of ownership (SUPERADMIN only)
Stream<QuerySnapshot> getAllFieldsStream() {
  debugPrint('SUPERADMIN: Getting all field objects from database');
  return FirebaseFirestore.instance
      .collection('TFC_objects')
      .where('template.RALType', isEqualTo: 'field')
      .snapshots();
}

Future<Map<String, dynamic>> getObjectOrGenerateNew(
    String uid, List<String> types, String field) async {
  Map<String, dynamic> rDoc = {};
  //check all items with these types: do they have the id on the field?
  List<Map<dynamic, dynamic>> candidates = localStorage!.values
      .where((candidate) => types.contains(candidate['template']["RALType"]))
      .toList();
  for (dynamic candidate in candidates) {
    Map<String, dynamic> candidate2 = deepCopyMap(candidate);
    switch (field) {
      case "uid":
        if (candidate2["identity"]["UID"] == uid) rDoc = candidate2;
        break;
      case "alternateUid":
        if (candidate2["identity"]["alternateIDs"].length != 0) {
          if (candidate2["identity"]["alternateIDs"][0]["UID"] == uid) {
            rDoc = candidate2;
          }
        }
        break;
      default:
    }
    if (rDoc.isNotEmpty) break;
  }
  if (rDoc.isEmpty) {
    Map<String, dynamic> rDoc2 = await getOpenRALTemplate(types[0]);
    rDoc = rDoc2;
    rDoc["identity"]["UID"] = "";
  }
  return rDoc;
}

Future<bool> checkAlternateIDExists(String alternateID) async {
  List<Map<dynamic, dynamic>> allItems = localStorage!.values
      .where((item) => item['identity']?['alternateIDs'] != null)
      .toList();

  for (dynamic item in allItems) {
    Map<String, dynamic> itemMap = deepCopyMap(item);
    List alternateIDs = itemMap['identity']['alternateIDs'];

    if (alternateIDs.any((id) => id['UID'] == alternateID)) {
      return true;
    }
  }

  return false;
}

Future<Map<String, dynamic>> getContainerByAlternateUID(String uid) async {
  Map<String, dynamic> rDoc = {};
  //check all items with this type: do they have the id on the field?
  List<Map<dynamic, dynamic>> candidates = localStorage!.values
      .where((candidate) => candidate['template']["RALType"] != "")
      .toList();
  for (dynamic candidate in candidates) {
    Map<String, dynamic> candidate2 = deepCopyMap(candidate);

    if (candidate2["identity"]["alternateIDs"].length != 0) {
      if (candidate2["identity"]["alternateIDs"][0]["UID"] == uid) {
        rDoc = candidate2;
      }
    }

    if (rDoc.isNotEmpty) break;
  }

  return rDoc;
}

/// True when every signature this user contributed to [method] verifies against
/// their CURRENT key.
///
/// Returns false when a signature carries this user's UID but was produced with
/// a different key - which is what happened while the private key was stored per
/// device instead of per user: a second user on the same device signed with the
/// first user's key. The cloud rejects those with `invalidSignature`.
Future<bool> hasValidOwnSignature(Map<String, dynamic> method) async {
  final myUid = FirebaseAuth.instance.currentUser?.uid;
  if (myUid == null) return false;

  final signatures = method["digitalSignatures"];
  if (signatures is! List || signatures.isEmpty) return false;

  bool foundOwn = false;
  for (final entry in signatures) {
    if (entry is! Map) continue;
    if (entry["signerUID"] != myUid) continue;
    foundOwn = true;

    final signedContent = entry["signedContent"];
    final paths = signedContent is List
        ? signedContent.map((p) => p.toString()).toList()
        : <String>["\$"];

    final payload = createSigningObject(paths, method);
    final signature = entry["signature"]?.toString();
    if (signature == null) return false;
    if (!await digitalSignature.isSignedByCurrentKey(payload, signature)) {
      return false;
    }
  }
  return foundOwn;
}

/// Replaces this user's signatures on [method] with fresh ones from the current
/// key, keeping signatures made by OTHER users untouched - those are the proof
/// the cloud's conflict resolution relies on.
///
/// Only safe for methods the cloud does not have yet: re-signing changes the
/// method content and therefore its hash.
Future<Map<String, dynamic>> resignAsCurrentUser(
    Map<String, dynamic> method) async {
  final myUid = FirebaseAuth.instance.currentUser?.uid;
  if (myUid == null) return method;

  final existing = method["digitalSignatures"];
  final List<dynamic> others = [];
  List<String> pathsToSign = ["\$"];

  if (existing is List) {
    for (final entry in existing) {
      if (entry is Map && entry["signerUID"] == myUid) {
        // Re-use the exact scope the original signature covered.
        final signedContent = entry["signedContent"];
        if (signedContent is List && signedContent.isNotEmpty) {
          pathsToSign = signedContent.map((p) => p.toString()).toList();
        }
        continue; // drop - it cannot be verified any more
      }
      others.add(entry);
    }
  }

  method["digitalSignatures"] = others;
  final payload = createSigningObject(pathsToSign, method);
  final signature = await digitalSignature.generateSignature(payload);
  method["digitalSignatures"].add({
    "signature": signature,
    "signerUID": myUid,
    "signedContent": pathsToSign,
  });

  debugPrint('Re-signed method ${getObjectMethodUID(method)} with the'
      ' current key (scope: ${pathsToSign.join(",")})');
  return method;
}

String createSigningObject(
    List<String> pathsToSign, Map<String, dynamic> objectMethod) {
  final copy = deepCopyMap(objectMethod);
  copy.remove("digitalSignatures"); //do not sign existing signatures again
  copy.remove("needsSync");
  copy.remove("hasMergeConflict");
  copy.remove("mergeConflictReason");

  List<dynamic> partsToSign = [];
  for (String path in pathsToSign) {
    if (!path.startsWith("\$.") && (path != "\$")) {
      path = "\$.$path";
    }
    JsonPath? jp;
    try {
      jp = JsonPath(path);
    } catch (e) {
      debugPrint(e.toString());
    }
    final matches = jp!.read(copy);
    if (matches.isNotEmpty) {
      if (matches.first.value is Map) {
        Map<String, dynamic> valueMap = deepCopyMap(matches.first.value as Map);
        valueMap = convertToJson(
            valueMap); //Replace Datetime and GeoPoint with JSON objects

        partsToSign.add(deepCopyMap(valueMap as Map));
      } else if (matches.first.value is List) {
        if (matches.first.value != null && matches.first.value is Iterable) {
          for (final item in matches.first.value as Iterable) {
            Map<String, dynamic> valueMap = deepCopyMap(item as Map);

            valueMap = convertToJson(
                valueMap); //Replace Datetime and GeoPoint with JSON objects

            partsToSign.add(valueMap);
          }
        }
      } else {
        partsToSign.add(matches.first.value);
      } //Only value
    }
  }

  partsToSign = jsonFullDoubleToInt(partsToSign);
  partsToSign = sortJsonAlphabetically(partsToSign);

  try {
    //ToDO: We need to convert DateTime to isostring and geopoint to a map before serializing
    final rstring = jsonEncode(partsToSign);
  } catch (e) {
    debugPrint(e.toString());
  }
  return jsonEncode(partsToSign);
}

Map<String, dynamic> safeDeepCopy(Map<String, dynamic> object) {
  Map<String, dynamic> objectCopy =
      json.decode(json.encode(object, toEncodable: (obj) {
    if (obj is DateTime) {
      return {'__type': 'DateTime', 'value': obj.toIso8601String()};
    }
    if (obj is Timestamp) {
      return {
        '__type': 'Timestamp',
        'seconds': obj.seconds,
        'nanoseconds': obj.nanoseconds
      };
    }
    if (obj is GeoPoint) {
      return {
        '__type': 'GeoPoint',
        'latitude': obj.latitude,
        'longitude': obj.longitude
      };
    }
    return obj;
  }));

  // Convert back special types
  _convertSpecialTypes(objectCopy);
  return objectCopy;
}

void _convertSpecialTypes(dynamic obj) {
  if (obj is Map<String, dynamic>) {
    for (var key in obj.keys.toList()) {
      var value = obj[key];
      if (value is Map<String, dynamic> && value['__type'] != null) {
        switch (value['__type']) {
          case 'DateTime':
            obj[key] = DateTime.parse(value['value']);
            break;
          case 'Timestamp':
            obj[key] = Timestamp(value['seconds'], value['nanoseconds']);
            break;
          case 'GeoPoint':
            obj[key] = GeoPoint(value['latitude'], value['longitude']);
            break;
        }
      } else if (value is Map || value is List) {
        _convertSpecialTypes(value);
      }
    }
  } else if (obj is List) {
    for (var i = 0; i < obj.length; i++) {
      _convertSpecialTypes(obj[i]);
    }
  }
}

/// Nutzerobjekt der angemeldeten Person (lokal, sonst aus der Cloud).
Future<Map<String, dynamic>?> ensureAppUserDoc() => _ensureAppUserDoc();

// Helper-Funktion um sicherzustellen, dass appUserDoc initialisiert ist
Future<Map<String, dynamic>?> _ensureAppUserDoc() async {
  if (appUserDoc != null) {
    return appUserDoc;
  }

  // Versuche appUserDoc aus localStorage zu laden
  if (localStorage != null && FirebaseAuth.instance.currentUser != null) {
    final currentUserUID = FirebaseAuth.instance.currentUser!.uid;

    for (var doc in localStorage!.values) {
      if (doc['template'] != null && doc['template']["RALType"] == "human") {
        final doc2 = Map<String, dynamic>.from(doc);
        if (getObjectMethodUID(doc2) == currentUserUID) {
          appUserDoc = doc2;
          debugPrint('appUserDoc successfully loaded from localStorage');
          return appUserDoc;
        }
      }
    }
  }

  // Wenn nicht in localStorage, versuche aus Firestore zu laden
  if (FirebaseAuth.instance.currentUser != null) {
    try {
      final currentUserUID = FirebaseAuth.instance.currentUser!.uid;
      final userDoc = await FirebaseFirestore.instance
          .collection('TFC_objects')
          .doc(currentUserUID)
          .get();

      if (userDoc.exists) {
        appUserDoc = Map<String, dynamic>.from(userDoc.data()!);
        debugPrint('appUserDoc successfully loaded from Firestore');
        return appUserDoc;
      }
    } catch (e) {
      debugPrint('Error loading appUserDoc from Firestore: $e');
    }
  }

  debugPrint('Warning: appUserDoc could not be loaded');
  return null;
}

Future<String> generateDigitalSibling(Map<String, dynamic> newItem,
    {bool syncFromCloud = true}) async {
  if (getObjectMethodUID(newItem) == "") {
    setObjectMethodUID(newItem, const Uuid().v4());
  }
  final generateDSJob = await getOpenRALTemplate("generateDigitalSibling");
  //Add Executor
  final userDoc = await _ensureAppUserDoc();
  if (userDoc == null) {
    throw Exception('appUserDoc is null and could not be loaded');
  }
  generateDSJob["executor"] = userDoc;
  generateDSJob["methodState"] = "finished";
  //Step 1: get method an uuid (for method history entries)
  setObjectMethodUID(generateDSJob, const Uuid().v4());
  //Step 2: save the object a first time to get it the method history change
  await setObjectMethod(newItem, false, false, syncFromCloud: syncFromCloud);
  //Step 3: add the output objects with updated method history to the method
  addOutputobject(generateDSJob, newItem, "item");
  //Step 4: update method history in all affected objects (will also tag them for syncing)
  await updateMethodHistories(generateDSJob);
  //Step 5: again add Outputobjects to generate valid representation in the method
  newItem = await getLocalObjectMethod(getObjectMethodUID(newItem));
  addOutputobject(generateDSJob, newItem, "item");
  //Step 6: persist process
  await setObjectMethod(generateDSJob, true, true,
      syncFromCloud: syncFromCloud); //sign it!
  return getObjectMethodUID(newItem);
}

/// Kontext einer Datenänderung - landet als `changeContext` im signierten
/// changeObjectData-Job und unterscheidet im Audit z.B. eine QC-Korrektur von
/// einer Bearbeitung durch den Registrar oder einer technischen Reparatur.
const String changeContextQcCorrection = 'qcCorrection';
const String changeContextRegistrarEdit = 'registrarEdit';

/// Feldgrenze im QC durch eine extern (z.B. in QGIS) korrigierte Geometrie
/// ersetzt. Der Job trägt dann zusätzlich `externalCorrection`: Werkzeug,
/// Methode, Bearbeiter, Datum, Quelldatei und Fingerabdruck des Features.
const String changeContextExternalGeometryReplacement =
    'externalGeometryReplacement';

/// Schreibt eine neue Fassung eines Objekts als signierten changeObjectData-Job.
///
/// Die Methode trägt alte Fassung (Input) und neue Fassung (Output), dazu
/// [changeReason], [changeContext] und die daraus berechneten `changedFields`
/// (Pfad, alter und neuer Wert) - so ist im Audit direkt lesbar, wer was wann
/// warum geändert hat. [jobProperties] sind weitere Angaben zum Vorgang, die
/// mitsigniert werden (z.B. `externalCorrection`).
Future<void> changeObjectData(Map<String, dynamic> newObjectVersion,
    {bool syncFromCloud = true,
    String changeReason = '',
    String changeContext = '',
    Map<String, dynamic> jobProperties = const {}}) async {
  //Get the old object version (from local storage or from cloud if newer and connected)
  final oldObjectVersion =
      await getLocalObjectMethod(newObjectVersion["identity"]["UID"]);
  //In case the object is not in local storage, we have to get it from the cloud in case we are online
  if (oldObjectVersion.isEmpty) {
    final connectivityResult = await (Connectivity().checkConnectivity());
    if (!connectivityResult.contains(ConnectivityResult.none)) {
      //get it from TFC_objects
      final querySnapshot = await FirebaseFirestore.instance
          .collection('TFC_objects')
          .where('identity.UID', isEqualTo: newObjectVersion["identity"]["UID"])
          .get();
      if (querySnapshot.docs.isNotEmpty) {
        oldObjectVersion.addAll(querySnapshot.docs.first.data());
      }
    }
  }
  //in case the object is still not found, we have to throw an error
  if (oldObjectVersion.isEmpty) {
    throw Exception(
        "The object with UID ${newObjectVersion["identity"]["UID"]} could not be found in local storage or cloud!");
  }
  // Before anything is written: the field-level difference for the audit.
  final changedFields = diffObjectVersions(oldObjectVersion, newObjectVersion);

  //Save the new version of the object locally
  await setObjectMethod(newObjectVersion, false, false,
      syncFromCloud: syncFromCloud);

  //Get the changeObjectData job template
  var changeObjectDataJob = await getOpenRALTemplate("changeObjectData");
  if (changeObjectDataJob["template"]?["version"] !=
      initialMethodTemplateChangeObjectData["template"]["version"]) {
    // Hive-Box stammt aus einer Version ohne Grund und Änderungsliste.
    changeObjectDataJob = deepCopyMap(initialMethodTemplateChangeObjectData);
  }
  changeObjectDataJob = setSpecificPropertyJSON(
      changeObjectDataJob, "changeReason", changeReason, "String");
  changeObjectDataJob = setSpecificPropertyJSON(
      changeObjectDataJob, "changeContext", changeContext, "String");
  changeObjectDataJob = setSpecificPropertyJSON(
      changeObjectDataJob, "changedFields", changedFields, "json");
  for (final MapEntry(:key, :value) in jobProperties.entries) {
    changeObjectDataJob = setSpecificPropertyJSON(changeObjectDataJob, key,
        value, value is Map || value is List ? "json" : "String");
  }
  //Add Executor
  final userDoc = await _ensureAppUserDoc();
  if (userDoc == null) {
    throw Exception('appUserDoc is null and could not be loaded');
  }
  changeObjectDataJob["executor"] = userDoc;
  changeObjectDataJob["methodState"] = "finished";
  //get method an uuid (for method history entries)
  setObjectMethodUID(changeObjectDataJob, const Uuid().v4());

  // Inputobject = old version of the object
  addInputobject(changeObjectDataJob, oldObjectVersion, "item");

  //save the object a first time to get it the method history change
  await setObjectMethod(changeObjectDataJob, false, false,
      syncFromCloud: syncFromCloud);

  //add the output objects with updated method history to the method
  addOutputobject(changeObjectDataJob, newObjectVersion, "item");

  //update method history in all affected objects (will also tag them for syncing)
  await updateMethodHistories(changeObjectDataJob);

  //again add Outputobjects to generate valid representation including updated method history in the method
  newObjectVersion =
      await getLocalObjectMethod(getObjectMethodUID(newObjectVersion));
  addOutputobject(changeObjectDataJob, newObjectVersion, "item");

  //Step 6: persist process
  await setObjectMethod(changeObjectDataJob, true, true,
      syncFromCloud: syncFromCloud); //including signing and syncing to cloud
  debugPrint(
      'Object data change process using method ${getObjectMethodUID(changeObjectDataJob)} completed successfully');
}

/// Current version of an object as a change has to build on it: the local copy
/// if there is one (it may carry changes not yet in the cloud), otherwise the
/// cloud version. Empty if the object exists in neither.
Future<Map<String, dynamic>> getCurrentObjectVersion(String uid) async {
  final local = await getLocalObjectMethod(uid);
  if (local.isNotEmpty) return local;

  final connectivityResult = await (Connectivity().checkConnectivity());
  if (connectivityResult.contains(ConnectivityResult.none)) return {};

  final doc =
      await FirebaseFirestore.instance.collection('TFC_objects').doc(uid).get();
  if (!doc.exists || doc.data() == null) return {};
  return deepCopyMap(doc.data()!);
}

/// Schreibt eine QC-Entscheidung als einen einzigen, signierten QC-Job.
///
/// Anders als [changeObjectData] trägt die Methode alle Objekte der geprüften
/// Einheit (Farm, Farmer, Felder, verknüpfte Fotos) gemeinsam als Input (alte
/// Fassung) und Output (neue Fassung). Dazu kommen die vom Prüfer abgehakte
/// Checkliste, Entscheidung und Notizen - die Signatur über die gesamte Methode
/// macht damit nachweisbar, wer was geprüft und entschieden hat.
///
/// [checklist]: je Prüfpunkt `objectUID`, `objectType`, `check`, `checked`
/// und `checkedAt` (ISO-8601, leer wenn nicht abgehakt).
Future<Map<String, dynamic>> performQualityControl({
  required List<Map<String, dynamic>> newObjectVersions,
  required String decision,
  required String notes,
  required List<Map<String, dynamic>> checklist,
  String subjectUID = "",
  bool syncFromCloud = true,
}) async {
  if (newObjectVersions.isEmpty) {
    throw ArgumentError('A quality control job needs at least one object');
  }

  // Alte Fassungen zuerst sammeln - bevor die neuen lokal gespeichert werden.
  final oldVersions = <Map<String, dynamic>>[];
  for (final newVersion in newObjectVersions) {
    final uid = getObjectMethodUID(newVersion);
    final old = await getCurrentObjectVersion(uid);
    if (old.isEmpty) {
      throw Exception(
          "The object with UID $uid could not be found in local storage or cloud!");
    }
    oldVersions.add(old);
  }

  for (final newVersion in newObjectVersions) {
    await setObjectMethod(newVersion, false, false,
        syncFromCloud: syncFromCloud);
  }

  Map<String, dynamic> qcJob = await getOpenRALTemplate("performQualityControl");
  if (qcJob.isEmpty) {
    // Hive-Box stammt aus einer Version ohne dieses Template.
    qcJob = deepCopyMap(initialMethodTemplatePerformQualityControl);
  }
  final userDoc = await _ensureAppUserDoc();
  if (userDoc == null) {
    throw Exception('appUserDoc is null and could not be loaded');
  }
  qcJob["executor"] = userDoc;
  qcJob["methodState"] = "finished";
  setObjectMethodUID(qcJob, const Uuid().v4());

  qcJob = setSpecificPropertyJSON(qcJob, "qcDecision", decision, "String");
  qcJob = setSpecificPropertyJSON(qcJob, "qcNotes", notes, "String");
  qcJob = setSpecificPropertyJSON(qcJob, "qcSubjectUID", subjectUID, "String");
  qcJob = setSpecificPropertyJSON(qcJob, "qcChecklist", checklist, "json");

  for (final old in oldVersions) {
    addInputobject(qcJob, old, "item");
  }

  await setObjectMethod(qcJob, false, false, syncFromCloud: syncFromCloud);

  for (final newVersion in newObjectVersions) {
    addOutputobject(qcJob, newVersion, "item");
  }

  //update method history in all affected objects
  await updateMethodHistories(qcJob);

  //again add Outputobjects to generate valid representation including updated method history in the method
  for (final newVersion in newObjectVersions) {
    final stored = await getLocalObjectMethod(getObjectMethodUID(newVersion));
    addOutputobject(qcJob, stored, "item");
  }

  //persist, sign and sync
  qcJob = await setObjectMethod(qcJob, true, true, syncFromCloud: syncFromCloud);
  debugPrint('Quality control job ${getObjectMethodUID(qcJob)} ($decision, '
      '${newObjectVersions.length} objects) completed successfully');
  return qcJob;
}

Map<String, dynamic> addLinkedObjectRef(
  Map<String, dynamic> object,
  Map<String, dynamic> linkedObject,
  String role,
) {
  final test = object["linkedObjectRef"].firstWhere(
    (k) => (k["UID"] == linkedObject["identity"]["UID"] && k["role"] == role),
    orElse: () => null,
  );
  if (test == null) {
    // noch nicht verlinked
    object["linkedObjectRef"].add({
      "UID": linkedObject["identity"]["UID"],
      "role": role,
    });
  }
  return object;
}

//! User Profile Management

class OpenRALService {
  /// Updates the user profile with additional information after sign-up
  static Future<void> updateUserProfile({
    required String firstName,
    required String lastName,
    required String role,
    required String country,
    String? avatarUrl,
  }) async {
    try {
      final User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('No authenticated user found');
      }

      // Get existing user object or create new one
      Map<String, dynamic>? userObject = await _getUserObject();

      if (userObject == null) {
        // Create new user object from template
        userObject = deepCopyMap(initialObjectTemplateHuman);
        userObject["identity"]["UID"] = user.uid;
      }

      // Update specific properties
      _updateSpecificProperty(userObject, "firstName", firstName);
      _updateSpecificProperty(userObject, "lastName", lastName);
      _updateSpecificProperty(userObject, "userRole", role);
      _updateSpecificProperty(userObject, "emailAddress", user.email ?? "");

      if (avatarUrl != null && avatarUrl.isNotEmpty) {
        _updateSpecificProperty(userObject, "downloadURL", avatarUrl);
      }

      // Update country in geolocation
      if (userObject["currentGeolocation"]["postalAddress"] != null) {
        userObject["currentGeolocation"]["postalAddress"]["country"] = country;
      }

      // Update identity name with full name
      userObject["identity"]["name"] = "$firstName $lastName";

      // Save to local storage
      if (localStorage != null) {
        await localStorage!.put(user.uid, userObject);
      }

      // Sync to cloud if online
      await _syncUserObjectToCloud(userObject);

      debugPrint('User profile updated successfully');
    } catch (e) {
      debugPrint('Error updating user profile: $e');
      throw Exception('Failed to update user profile: $e');
    }
  }

  /// Updates the user profile with role request (sets requestedUserRole instead of userRole)
  static Future<void> updateUserProfileWithRoleRequest({
    required String firstName,
    required String lastName,
    String? requestedRole, // Kann null sein wenn bereits eine Rolle existiert
    required String country,
    String? avatarUrl,
  }) async {
    try {
      final User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('No authenticated user found');
      }

      // Get existing user object or create new one
      Map<String, dynamic>? userObject = await _getUserObject();

      if (userObject == null) {
        // Create new user object from template
        userObject = deepCopyMap(initialObjectTemplateHuman);
        userObject["identity"]["UID"] = user.uid;
      }

      // Update specific properties
      _updateSpecificProperty(userObject, "firstName", firstName);
      _updateSpecificProperty(userObject, "lastName", lastName);
      _updateSpecificProperty(userObject, "emailAddress", user.email ?? "");

      // Nur requestedUserRole setzen wenn eine Rolle angefragt wurde
      if (requestedRole != null) {
        _updateSpecificProperty(userObject, "requestedUserRole", requestedRole);
      }

      if (avatarUrl != null && avatarUrl.isNotEmpty) {
        _updateSpecificProperty(userObject, "downloadURL", avatarUrl);
      }

      // Update country in geolocation
      if (userObject["currentGeolocation"]["postalAddress"] != null) {
        userObject["currentGeolocation"]["postalAddress"]["country"] = country;
      }

      // Update identity name with full name
      userObject["identity"]["name"] = "$firstName $lastName";

      // Save to local storage
      if (localStorage != null) {
        await localStorage!.put(user.uid, userObject);
      }

      // Sync to cloud if online
      await _syncUserObjectToCloud(userObject);

      debugPrint(
          'User profile updated successfully with role request: $requestedRole');
    } catch (e) {
      debugPrint('Error updating user profile: $e');
      throw Exception('Failed to update user profile: $e');
    }
  }

  /// Get the current user's openRAL object
  static Future<Map<String, dynamic>?> _getUserObject() async {
    try {
      final User? user = FirebaseAuth.instance.currentUser;
      if (user == null) return null;

      // Try to get from local storage first
      if (localStorage != null) {
        final localObject = localStorage!.get(user.uid);
        if (localObject != null) {
          return deepCopyMap(localObject);
        }
      }

      // Try to get from cloud
      return await _getUserObjectFromCloud(user.uid);
    } catch (e) {
      debugPrint('Error getting user object: $e');
      return null;
    }
  }

  /// Public method to get user object by UID
  static Future<Map<String, dynamic>?> getUserObjectByUID(String uid) async {
    try {
      // Try to get from local storage first
      if (localStorage != null) {
        final localObject = localStorage!.get(uid);
        if (localObject != null) {
          return deepCopyMap(localObject);
        }
      }

      // Try to get from cloud
      return await _getUserObjectFromCloud(uid);
    } catch (e) {
      debugPrint('Error getting user object by UID: $e');
      return null;
    }
  }

  /// Get user object from cloud storage
  static Future<Map<String, dynamic>?> _getUserObjectFromCloud(
      String uid) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('TFC_objects')
          .doc(uid)
          .get();

      if (doc.exists) {
        return deepCopyMap(doc.data() ?? {});
      }
      return null;
    } catch (e) {
      debugPrint('Error getting user object from cloud: $e');
      return null;
    }
  }

  /// Sync user object to cloud
  static Future<void> _syncUserObjectToCloud(
      Map<String, dynamic> userObject) async {
    try {
      // Check if online
      final connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult == ConnectivityResult.none) {
        debugPrint('No internet connection, skipping cloud sync');
        return;
      }

      final uid = userObject["identity"]["UID"];
      if (uid == null || uid.isEmpty) {
        throw Exception('User UID is missing');
      }

      final docRef =
          FirebaseFirestore.instance.collection('TFC_objects').doc(uid);

      // Gebiet und Team setzen Koordinatoren von anderen Geräten aus. merge
      // ersetzt specificProperties als Ganzes - ohne diesen Schritt würde
      // eine veraltete lokale Kopie die Zuweisung wieder löschen.
      final cloudDoc = await docRef.get();
      if (cloudDoc.exists) {
        for (final (key, unit) in [
          (UserScope.propertyKey, 'json'),
          (UserScope.coordinatorKey, 'String'),
        ]) {
          final cloudValue = UserScope.rawProperty(cloudDoc.data()!, key);
          if (cloudValue != null) {
            userObject =
                setSpecificPropertyJSON(userObject, key, cloudValue, unit);
          }
        }
      }

      await docRef.set(userObject, SetOptions(merge: true));

      debugPrint('User object synced to cloud successfully');
    } catch (e) {
      debugPrint('Error syncing user object to cloud: $e');
      // Don't throw error here, allow offline operation
    }
  }

  /// Helper method to update or add a specific property
  static void _updateSpecificProperty(
      Map<String, dynamic> userObject, String key, String value) {
    final properties = userObject["specificProperties"] as List<dynamic>;

    // Find existing property
    final existingPropertyIndex =
        properties.indexWhere((prop) => prop["key"] == key);

    if (existingPropertyIndex != -1) {
      // Update existing property
      properties[existingPropertyIndex]["value"] = value;
    } else {
      // Add new property
      properties.add({
        "key": key,
        "value": value,
        "unit": "String",
      });
    }
  }

  /// Get user profile information
  static Future<Map<String, String>> getUserProfile() async {
    try {
      final userObject = await _getUserObject();
      if (userObject == null) {
        return {};
      }

      final properties = userObject["specificProperties"] as List<dynamic>;
      final Map<String, String> profile = {};

      // Extract specific properties
      for (final prop in properties) {
        final key = prop["key"] as String?;
        final value = prop["value"] as String?;
        if (key != null && value != null && value.isNotEmpty) {
          profile[key] = value;
        }
      }

      // Add country from geolocation
      final country =
          userObject["currentGeolocation"]?["postalAddress"]?["country"];
      if (country != null && country != "unknown") {
        profile["country"] = country;
      }

      // Add full name from identity
      final fullName = userObject["identity"]?["name"];
      if (fullName != null && fullName.isNotEmpty) {
        profile["fullName"] = fullName;
      }

      return profile;
    } catch (e) {
      debugPrint('Error getting user profile: $e');
      return {};
    }
  }
}

/// Creates an openRAL image object with GPS coordinates and separate local/cloud URLs
///
/// [localPath] - Local file path of the image (stored in localDownloadURL)
/// [position] - GPS position where photo was taken
/// [imageName] - Name/description of the image
/// Returns a Map representing the image object
/// Note: downloadURL will be set to cloud URL after successful upload via CloudSyncService
/// [bytes] must be supplied on web. There, [localPath] is a `blob:` URL whose
/// lifetime is tied to the page, and it cannot be read back later: package:http
/// fetches with a `credentials` option, which browsers reject for blob URLs
/// ("Failed to fetch"). The bytes therefore have to be handed over at capture
/// time, where the XFile is still available.
Future<Map<String, dynamic>> createImageObject({
  required String localPath,
  required Position? position,
  required String imageName,
  Uint8List? bytes,
}) async {
  try {
    // Get image template
    Map<String, dynamic> imageObj = await getOpenRALTemplate('image');

    // Set UID
    final imageUID = uuid.v4();
    setObjectMethodUID(imageObj, imageUID);

    // Set name
    imageObj['identity']['name'] = imageName;
    imageObj['objectState'] = 'qcPending';

    // Set localDownloadURL with local path (used for upload)
    imageObj = setSpecificPropertyJSON(
        imageObj, 'localDownloadURL', localPath, 'String');

    // Keep downloadURL empty - will be set after successful cloud upload
    imageObj = setSpecificPropertyJSON(imageObj, 'downloadURL', '', 'String');

    // Set capture timestamp
    final timestamp = DateTime.now().toUtc().toIso8601String();
    imageObj = setSpecificPropertyJSON(
        imageObj, 'captureTimestamp', timestamp, 'String');

    // Set GPS coordinates if available
    if (position != null) {
      imageObj['currentGeolocation']['geoCoordinates'] = {
        'latitude': position.latitude,
        'longitude': position.longitude,
      };
      debugPrint('Image GPS: ${position.latitude}, ${position.longitude}');
    } else {
      debugPrint('Warning: No GPS position for image $imageName');
    }

    // WP A1: register the media in the durable outbox right at capture time.
    // From here on it is tracked through
    // capturedLocal -> uploading -> uploadedUnverified -> confirmedRemote,
    // survives app kills, and is retried until the remote copy is verified.
    await mediaOutbox.enqueue(
      mediaUID: imageUID,
      localPath: localPath,
      imageName: imageName,
      bytes: bytes,
    );

    debugPrint('Created image object: $imageUID for $imageName');
    return imageObj;
  } catch (e) {
    debugPrint('Error creating image object: $e');
    rethrow;
  }
}
