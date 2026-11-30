import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:trace_foodchain_app/dataspace/application/application_flow_page.dart';
import 'package:trace_foodchain_app/dataspace/ds_constants.dart';
import 'package:trace_foodchain_app/dataspace/ds_templates.dart';
import 'package:trace_foodchain_app/dataspace/use_case_registry.dart';
import 'package:trace_foodchain_app/use_cases/ggms_credit/ggms_credit_module.dart';

Map<String, dynamic> _field({double area = 1, bool polygon = false, bool point = true}) => {
      'identity': {'UID': 'f1', 'name': 'Plot'},
      'template': {'RALType': 'field'},
      'specificProperties': [
        {'key': 'area', 'value': area, 'unit': 'double'},
        if (polygon)
          {
            'key': 'boundaries',
            'value': jsonEncode({
              'coordinates': [
                [14.1, -87.2],
                [14.2, -87.2],
                [14.2, -87.1],
                [14.1, -87.2]
              ]
            }),
            'unit': 'String'
          },
      ],
      'currentGeolocation': {
        'geoCoordinates': point
            ? {'latitude': 14.1, 'longitude': -87.2}
            : {'latitude': 0.0, 'longitude': 0.0}
      },
    };

void main() {
  group('normalizeAmount', () {
    test('plain and grouped numbers', () {
      expect(normalizeAmount('40000'), '40000.00');
      expect(normalizeAmount('40.000'), '40000.00');
      expect(normalizeAmount('40,000'), '40000.00');
      expect(normalizeAmount('40000,5'), '40000.50');
      expect(normalizeAmount('1.250,75'), '1250.75');
      expect(normalizeAmount('40.5'), '40.50');
    });
    test('rejects empty and non-positive input', () {
      expect(normalizeAmount(''), '');
      expect(normalizeAmount('abc'), '');
      expect(normalizeAmount('0'), '');
    });
  });

  group('plot rule (EUDR: point up to 4 ha, polygon above)', () {
    test('small plot with point is fine', () {
      expect(checkPlotRule(_field(area: 2)), PlotRuleResult.ok);
    });
    test('large plot needs a polygon', () {
      expect(checkPlotRule(_field(area: 6)), PlotRuleResult.polygonMissing);
      expect(checkPlotRule(_field(area: 6, polygon: true)), PlotRuleResult.ok);
    });
    test('exactly 4 ha counts as small', () {
      expect(checkPlotRule(_field(area: 4)), PlotRuleResult.ok);
    });
    test('no location at all', () {
      expect(checkPlotRule(_field(area: 1, point: false)),
          PlotRuleResult.noLocation);
    });
  });

  group('use case descriptor', () {
    test('built-in Garantía Verde descriptor', () {
      final d = UseCaseDescriptor.fromMap(
          Map<String, dynamic>.from(ggmsCreditDescriptor));
      expect(d.useCaseId, 'ggms.credit');
      expect(d.providerParticipantId, 'confianza');
      expect(d.purposes.map((p) => p.purpose), [
        DsPurpose.creditApplication,
        DsPurpose.deforestationRiskAnalysis
      ]);
      expect(d.purposes.every((p) => p.required && p.scope == 'CASE'), isTrue);
      expect(d.identificationAtAcceptance,
          contains(DsIdentificationMethod.georefPhoto));
      expect(d.gnssAccuracyMaxM, 20);
    });
  });

  group('templates', () {
    test('every dataspace template has an English definition and a RALType',
        () {
      for (final t in dataspaceTemplates) {
        final type = t['template']['RALType'] as String;
        expect(type, isNotEmpty);
        final text = t['definition']['definitionText'] as String;
        expect(text.length, greaterThan(40), reason: type);
        expect(RegExp(r'[äöüß]').hasMatch(text), isFalse, reason: type);
      }
    });
    test('contract keys are present', () {
      List<String> keys(Map<String, dynamic> t) => (t['specificProperties']
              as List)
          .map((p) => p['key'] as String)
          .toList();
      expect(
          keys(initialObjectTemplateDataspaceCase),
          containsAll([
            'requestId',
            'subjectUID',
            'submittedByUID',
            'submittedByRole',
            'identificationMethod',
            'identityNumberSource',
            'grantUIDs',
            'capturedOnDeviceId'
          ]));
      expect(
          keys(initialObjectTemplateUsageGrant),
          containsAll([
            'purpose',
            'granteeParticipants',
            'scope',
            'instrumentVersion',
            'evidenceHash',
            'withdrawnAt'
          ]));
      expect(
          keys(initialObjectTemplateCreditOffer),
          containsAll([
            'effectiveAnnualRateSource',
            'totalCostOfCreditSource',
            'derivationVersion',
            'displayOrder'
          ]));
    });
  });
}
