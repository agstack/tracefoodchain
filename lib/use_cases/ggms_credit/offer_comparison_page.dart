import 'package:flutter/material.dart';
import 'package:trace_foodchain_app/dataspace/ds_constants.dart';
import 'package:trace_foodchain_app/dataspace/ds_methods.dart';
import 'package:trace_foodchain_app/dataspace/ds_store.dart';
import 'package:trace_foodchain_app/dataspace/ds_text.dart';
import 'package:trace_foodchain_app/dataspace/identification/identify_subject_page.dart';
import 'package:trace_foodchain_app/dataspace/use_case_registry.dart';
import 'package:trace_foodchain_app/helpers/utc_time.dart';
import 'package:trace_foodchain_app/main.dart';

import 'ggms_credit_module.dart';

const String acceptanceConfirmationVersion = 'accept.ggms.v1';

/// Offer comparison and acceptance (design §6.6, TFC-F-20…24, DC-5).
///
/// All offers side by side in the order the gateway fixed per case - no
/// sorting by attractiveness, no highlighted or preselected offer. Figures
/// the institution did not quote are marked "calculado por el sistema".
class OfferComparisonPage extends StatefulWidget {
  const OfferComparisonPage({super.key, required this.requestId});
  final String requestId;

  @override
  State<OfferComparisonPage> createState() => _OfferComparisonPageState();
}

class _OfferComparisonPageState extends State<OfferComparisonPage> {
  bool _busy = false;

  Map<String, dynamic>? get _case => DsStore.instance.byUid(widget.requestId);

  String _money(dynamic v) {
    if (v is Map && (v['value'] ?? '') != '') {
      final currency = v['currency']?.toString() ?? '';
      return '${currency == 'HNL' ? 'L' : currency} ${_group(v['value'].toString())}';
    }
    return '–';
  }

  String _group(String decimal) {
    final parts = decimal.split('.');
    final whole = parts[0].replaceAllMapped(
        RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]}.');
    return parts.length > 1 && parts[1] != '00' ? '$whole,${parts[1]}' : whole;
  }

  String _rate(String v) => v.isEmpty ? '–' : '${v.replaceAll('.', ',')} %';

  bool _expired(Map<String, dynamic> offer) {
    final until = parseStoredTime(DsStore.prop(offer, 'validUntil'));
    return until != null && until.isBefore(DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    final caseObj = _case;
    if (caseObj == null) {
      return Scaffold(
          appBar: AppBar(),
          body: Center(
              child: Text(dsT(context, 'Solicitud no encontrada.',
                  'Application not found.'))));
    }
    final view = DsStore.instance.viewOf(caseObj);
    final offers = DsStore.instance.offersOf(widget.requestId);
    final subject = DsStore.instance.byUid(DsStore.prop(caseObj, 'subjectUID'));
    final canAccept = view.state == DsCaseState.offersAvailable &&
        view.acceptedOfferId == null;
    DateTime? earliest;
    for (final o in offers) {
      final u = parseStoredTime(DsStore.prop(o, 'validUntil'));
      if (u != null && (earliest == null || u.isBefore(earliest))) earliest = u;
    }
    final anyDerived = offers.any((o) =>
        DsStore.prop(o, 'effectiveAnnualRateSource') == 'DERIVED' ||
        DsStore.prop(o, 'totalCostOfCreditSource') == 'DERIVED');

    return Theme(
      data: customTheme,
      child: Scaffold(
        appBar: AppBar(
          title: Text(dsT(context, 'Ofertas', 'Offers')),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              '${dsT(context, 'Ofertas para', 'Offers for')} ${subject == null ? '' : DsStore.nameOf(subject)}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            if (earliest != null)
              Text(dsT(context, 'Vencen el ${dsDate(earliest)}',
                  'Expire on ${dsDate(earliest)}')),
            const SizedBox(height: 12),
            if (offers.isEmpty)
              Text(dsT(context, 'Todavía no hay ofertas.', 'No offers yet.'))
            else
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: _table(offers, canAccept, caseObj, subject),
              ),
            if (anyDerived) ...[
              const SizedBox(height: 12),
              Text(
                dsT(
                    context,
                    'ⓘ calculado por el sistema, no cotizado por la institución',
                    'ⓘ calculated by the system, not quoted by the institution'),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            if (view.acceptedOfferId != null) ...[
              const SizedBox(height: 16),
              Card(
                color: Colors.green.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(dsT(
                      context,
                      'Ya se eligió una oferta para esta solicitud.',
                      'An offer has already been chosen for this application.')),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _table(List<Map<String, dynamic>> offers, bool canAccept,
      Map<String, dynamic> caseObj, Map<String, dynamic>? subject) {
    String p(Map<String, dynamic> o, String k) => DsStore.prop(o, k);
    String mark(Map<String, dynamic> o, String sourceKey) =>
        p(o, sourceKey) == 'DERIVED' ? ' ⓘ' : '';
    final rows = <(String, String Function(Map<String, dynamic>))>[
      (dsT(context, 'Monto', 'Amount'), (o) => _money(DsStore.propJson(o, 'amount'))),
      (dsT(context, 'Tasa anual', 'Annual rate'), (o) => _rate(p(o, 'nominalAnnualRate'))),
      (
        dsT(context, 'Tasa efectiva', 'Effective rate'),
        (o) => p(o, 'effectiveAnnualRateSource') == 'UNAVAILABLE'
            ? '–'
            : '${_rate(p(o, 'effectiveAnnualRate'))}${mark(o, 'effectiveAnnualRateSource')}'
      ),
      (
        dsT(context, 'Plazo', 'Term'),
        (o) => '${p(o, 'termMonths')} ${dsT(context, 'meses', 'months')}'
      ),
      (
        dsT(context, 'Gracia', 'Grace'),
        (o) => (int.tryParse(p(o, 'gracePeriodMonths')) ?? 0) == 0
            ? '0'
            : '${p(o, 'gracePeriodMonths')} ${dsT(context, 'meses', 'months')}'
      ),
      (dsT(context, 'Comisiones', 'Fees'), (o) => _money(DsStore.propJson(o, 'fees'))),
      (
        dsT(context, 'Costo total', 'Total cost'),
        (o) => p(o, 'totalCostOfCreditSource') == 'UNAVAILABLE'
            ? '–'
            : '${_money(DsStore.propJson(o, 'totalCostOfCredit'))}${mark(o, 'totalCostOfCreditSource')}'
      ),
      (dsT(context, 'Pago', 'Repayment'), (o) => repaymentLabel(context, p(o, 'repaymentSchedule'))),
      (
        dsT(context, 'Válida hasta', 'Valid until'),
        (o) => dsDate(parseStoredTime(p(o, 'validUntil')))
      ),
    ];
    return DataTable(
      columnSpacing: 24,
      columns: [
        const DataColumn(label: Text('')),
        for (final o in offers)
          DataColumn(
              label: Text(p(o, 'institutionName'),
                  style: const TextStyle(fontWeight: FontWeight.bold))),
      ],
      rows: [
        for (final (label, value) in rows)
          DataRow(cells: [
            DataCell(Text(label,
                style: const TextStyle(fontWeight: FontWeight.w600))),
            for (final o in offers) DataCell(Text(value(o))),
          ]),
        DataRow(cells: [
          const DataCell(Text('')),
          for (final o in offers)
            DataCell(
              _expired(o)
                  ? Text(dsT(context, 'Vencida', 'Expired'),
                      style: const TextStyle(color: Colors.grey))
                  : OutlinedButton(
                      onPressed: canAccept && !_busy && subject != null
                          ? () => _accept(caseObj, o, subject)
                          : null,
                      child: Text(
                          '${dsT(context, 'Elegir', 'Choose')} ${p(o, 'institutionName')}'),
                    ),
            ),
        ]),
      ],
    );
  }

  Future<void> _accept(Map<String, dynamic> caseObj, Map<String, dynamic> offer,
      Map<String, dynamic> subject) async {
    final useCase = UseCaseRegistry.instance.descriptor(ggmsUseCaseId);
    final identification = await IdentifySubjectPage.open(
      context,
      purpose: IdentificationPurpose.acceptance,
      allowedMethods: useCase?.identificationAtAcceptance ??
          const [
            DsIdentificationMethod.qrCarnet,
            DsIdentificationMethod.georefPhoto
          ],
      expectedSubject: subject,
      gnssAccuracyMaxM: useCase?.gnssAccuracyMaxM ?? 20,
    );
    if (identification == null || !mounted) return;
    if (_expired(offer)) {
      _snack(dsT(context, 'La oferta venció mientras tanto.',
          'The offer expired in the meantime.'));
      return;
    }
    final institution = DsStore.prop(offer, 'institutionName');
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(dsT(context, 'Confirmar la oferta', 'Confirm the offer')),
        content: Text(dsT(
            context,
            '${DsStore.nameOf(subject)} elige la oferta de $institution por ${_money(DsStore.propJson(offer, 'amount'))} a ${DsStore.prop(offer, 'termMonths')} meses.\n\nSolo se puede elegir una oferta. $institution le contactará para firmar el contrato del crédito. Elegir la oferta todavía no es el contrato.',
            '${DsStore.nameOf(subject)} chooses the offer of $institution for ${_money(DsStore.propJson(offer, 'amount'))} over ${DsStore.prop(offer, 'termMonths')} months.\n\nOnly one offer can be chosen. $institution will contact them to sign the credit contract. Choosing the offer is not yet the contract.')),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(dsT(context, 'Volver', 'Back'))),
          FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(dsT(context, 'Sí, elegir esta oferta',
                  'Yes, choose this offer'))),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _busy = true);
    try {
      await acceptDataspaceOffer(
        caseObject: caseObj,
        offer: offer,
        identification: identification,
        confirmationTextVersion: acceptanceConfirmationVersion,
      );
      if (!mounted) return;
      _snack(dsT(context, 'Oferta elegida. Se envía con la próxima conexión.',
          'Offer chosen. It is sent with the next connection.'));
      Navigator.pop(context);
    } catch (e) {
      if (mounted) _snack('$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _snack(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
}
