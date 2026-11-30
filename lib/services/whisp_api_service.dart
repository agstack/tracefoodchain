import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'country_config_service.dart';

class WhispApiService {
  static const String _geoJsonProxyUrl =
      'https://europe-west3-tracefoodchain.cloudfunctions.net/checkWhispGeoJson';
  static const String _wktProxyUrl =
      'https://europe-west3-tracefoodchain.cloudfunctions.net/checkWhispWkt';

  /// Name of the feature property used to identify a plot across the API call.
  /// WHISP echoes it back as "external_id" on each result feature when it is
  /// passed as "externalIdColumn" in the analysis options.
  static const String externalIdProperty = 'external_id';

  /// The proxy only answers signed-in users (the Whisp key stays in the
  /// cloud, design AP0).
  static Future<Map<String, String>> _headers() async {
    final token = await FirebaseAuth.instance.currentUser?.getIdToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  /// Länder mit nationalen WHISP-Datensätzen: die bisherigen plus alle aus
  /// der Länder-Konfiguration.
  static List<String> get nationalCodes => {
        'hn',
        'ke',
        'de',
        for (final c in countryConfigService.all)
          if (c.whispNationalCode.trim().isNotEmpty)
            c.whispNationalCode.trim().toLowerCase(),
      }.toList();

  Future<Map<String, dynamic>> checkWhispGeoJson(
      List<Map<String, dynamic>> features) async {
    if (features.isEmpty) {
      throw ArgumentError('Features list cannot be empty');
    }

    final response = await http
        .post(
          Uri.parse(_geoJsonProxyUrl),
          headers: await _headers(),
          body: jsonEncode({
            'type': 'FeatureCollection',
            'features': features,
            'analysisOptions': {
              'unitType': 'ha',
              'nationalCodes': nationalCodes,
              'externalIdColumn': externalIdProperty,
            },
          }),
        )
        .timeout(const Duration(seconds: 120));

    if (response.statusCode == 200) {
      debugPrint('WHISP GeoJSON proxy response: ${response.body}');
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      debugPrint(
          'WHISP GeoJSON proxy error: ${response.statusCode} - ${response.body}');
      throw Exception('WHISP error ${response.statusCode}: ${response.body}');
    }
  }

  Future<Map<String, dynamic>> checkWhispWkt(String wkt) async {
    if (wkt.isEmpty) {
      throw ArgumentError('WKT string cannot be empty');
    }

    final response = await http
        .post(
          Uri.parse(_wktProxyUrl),
          headers: await _headers(),
          body: jsonEncode({
            'wkt': wkt,
            'analysisOptions': {
              'unitType': 'ha',
            },
          }),
        )
        .timeout(const Duration(seconds: 120));

    if (response.statusCode == 200) {
      debugPrint('WHISP WKT proxy response: ${response.body}');
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception('WHISP error ${response.statusCode}: ${response.body}');
    }
  }
}
