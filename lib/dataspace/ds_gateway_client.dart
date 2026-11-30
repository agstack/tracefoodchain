import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:trace_foodchain_app/services/get_device_id.dart';

import 'ds_constants.dart';
import 'use_case_registry.dart';

/// Offering in the marketplace (design §6.3 "Mercado").
class DsOffering {
  DsOffering(this.raw);
  final Map<String, dynamic> raw;

  String get offeringId => raw['offeringId']?.toString() ?? '';
  String get useCaseId => raw['useCaseId']?.toString() ?? '';
  String get providerParticipantId =>
      raw['providerParticipantId']?.toString() ?? '';
  String get providerName =>
      raw['providerName']?.toString() ?? providerParticipantId;
  String get category => raw['category']?.toString() ?? 'CREDIT';
  List<String> get countries => _list(raw['countries']);
  List<String> get eligibleRoles => _list(raw['eligibleRoles']);
  List<String> get requirements => _list(raw['requirements']);
  DateTime? get validUntil =>
      DateTime.tryParse(raw['validUntil']?.toString() ?? '');

  String _localized(String key, String lang) {
    final v = raw[key];
    if (v is Map) {
      return (v[lang] ?? v['es'] ?? v['en'] ?? v.values.first).toString();
    }
    return v?.toString() ?? '';
  }

  String title(String lang) => _localized('title', lang);
  String summary(String lang) => _localized('summary', lang);

  static List<String> _list(dynamic v) =>
      v is List ? v.map((e) => e.toString()).toList() : <String>[];
}

/// Calls of the app to the TFC Cloud dataspace endpoints (contract §4).
///
/// Only the marketplace needs the network; everything signed goes through the
/// regular openRAL sync. Results are cached so the tabs work offline.
class DsGatewayClient {
  DsGatewayClient._();
  static final DsGatewayClient instance = DsGatewayClient._();

  static const _offeringsBox = 'ds_offerings';
  final ValueNotifier<DateTime?> offeringsUpdatedAt = ValueNotifier(null);

  Future<Map<String, dynamic>> _post(
      String endpoint, Map<String, dynamic> body) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw StateError('not signed in');
    final token = await user.getIdToken();
    final response = await http
        .post(Uri.parse('$dsGatewayBaseUrl/$endpoint'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode(body))
        .timeout(const Duration(seconds: 30));
    if (response.statusCode != 200) {
      throw Exception('$endpoint: HTTP ${response.statusCode}');
    }
    return Map<String, dynamic>.from(jsonDecode(response.body) as Map);
  }

  /// Offerings from the cache (no network).
  Future<List<DsOffering>> cachedOfferings() async {
    try {
      final box = await Hive.openBox<String>(_offeringsBox);
      final raw = box.get('list');
      final at = box.get('updatedAt');
      offeringsUpdatedAt.value = at == null ? null : DateTime.tryParse(at);
      if (raw == null) return _builtInOfferings();
      return (jsonDecode(raw) as List)
          .whereType<Map>()
          .map((m) => DsOffering(Map<String, dynamic>.from(m)))
          .toList();
    } catch (e) {
      debugPrint('DsGatewayClient: offering cache not readable: $e');
      return _builtInOfferings();
    }
  }

  /// Fetches the offerings for country and role and caches them.
  Future<List<DsOffering>> refreshOfferings(
      {required String country, required String role}) async {
    final result =
        await _post('dsListOfferings', {'country': country, 'role': role});
    final list = (result['offerings'] as List? ?? [])
        .whereType<Map>()
        .map((m) => Map<String, dynamic>.from(m))
        .toList();
    final box = await Hive.openBox<String>(_offeringsBox);
    final now = DateTime.now().toUtc();
    await box.put('list', jsonEncode(list));
    await box.put('updatedAt', now.toIso8601String());
    offeringsUpdatedAt.value = now;
    // Descriptors of the offered use cases, for offline use.
    for (final useCaseId in list.map((o) => o['useCaseId']).toSet()) {
      if (useCaseId == null) continue;
      try {
        final d = await _post('dsGetUseCase', {'useCaseId': useCaseId});
        final descriptor = d['useCase'];
        if (descriptor is Map) {
          await UseCaseRegistry.instance
              .store(Map<String, dynamic>.from(descriptor));
        }
      } catch (e) {
        debugPrint('DsGatewayClient: use case $useCaseId not loaded: $e');
      }
    }
    return list.map(DsOffering.new).toList();
  }

  /// Until the first refresh: the Garantía Verde offering (O-3: static).
  List<DsOffering> _builtInOfferings() => [
        DsOffering({
          'offeringId': 'confianza.ggms.credit',
          'useCaseId': 'ggms.credit',
          'providerParticipantId': 'confianza',
          'providerName': 'Confianza',
          'category': 'CREDIT',
          'countries': ['HN'],
          'eligibleRoles': ['Trader', 'Processor', 'Farmer'],
          'title': {
            'es': 'Microcrédito con Garantía Verde',
            'en': 'Microcredit with Green Guarantee',
          },
          'summary': {
            'es':
                'Crédito para productores con parcela registrada. Se revisa la deforestación de la parcela. Bancos y cooperativas hacen sus ofertas.',
            'en':
                'Credit for producers with a registered plot. The plot is checked for deforestation. Banks and cooperatives make their offers.',
          },
          'requirements': ['ID_DOCUMENT', 'PLOT', 'GRANTS:2'],
        }),
      ];

  /// Registers the FCM token of this device, so answers to cases captured
  /// here are notified (TFC-F-19). Best effort.
  Future<void> registerDevice() async {
    if (kIsWeb) return;
    try {
      final messaging = FirebaseMessaging.instance;
      await messaging.requestPermission();
      final token = await messaging.getToken();
      if (token == null) return;
      await _post('dsRegisterDevice',
          {'deviceId': await getDeviceId(), 'fcmToken': token});
    } catch (e) {
      debugPrint('DsGatewayClient: device not registered: $e');
    }
  }

  /// Technical state of cases (diagnosis only).
  Future<Map<String, dynamic>> caseStatus(List<String> requestIds) =>
      _post('dsCaseStatus', {'requestIds': requestIds});
}
