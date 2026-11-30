import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trace_foodchain_app/dataspace/ds_constants.dart';
import 'package:trace_foodchain_app/dataspace/ds_methods.dart';
import 'package:trace_foodchain_app/dataspace/ds_text.dart';
import 'package:trace_foodchain_app/dataspace/use_case_registry.dart';
import 'package:trace_foodchain_app/services/open_ral_service.dart';
import 'package:uuid/uuid.dart';

import 'offer_comparison_page.dart';

const String ggmsUseCaseId = 'ggms.credit';
const String ggmsCurrency = 'HNL';

void registerGgmsCreditModule() {
  UseCaseRegistry.instance.registerModule(
    ggmsUseCaseId,
    UseCaseModule(
      createInputController: CreditApplicationController.new,
      inputBuilder: (context, controller) => CreditApplicationForm(
          controller: controller as CreditApplicationController),
      responseBuilder: (context, requestId) =>
          OfferComparisonPage(requestId: requestId),
      statusOf: ggmsStatus,
    ),
  );
}

/// Normalizes a typed amount to a decimal string with two places
/// ("40.000" / "40000,5" → "40000.00" / "40000.50"). Empty if not a number.
String normalizeAmount(String typed) {
  var t = typed.trim().replaceAll(' ', '');
  if (t.isEmpty) return '';
  // A comma followed by one or two digits at the end is the decimal mark.
  final decimalComma = RegExp(r',\d{1,2}$').hasMatch(t);
  if (decimalComma) {
    t = t.replaceAll('.', '').replaceAll(',', '.');
  } else {
    t = t.replaceAll(',', '');
    // "40.000" (thousands dot) vs "40.5" (decimal dot)
    if (RegExp(r'^\d{1,3}(\.\d{3})+$').hasMatch(t)) t = t.replaceAll('.', '');
  }
  final value = double.tryParse(t);
  if (value == null || value <= 0) return '';
  final parts = t.split('.');
  final whole = parts[0].replaceFirst(RegExp(r'^0+(?=\d)'), '');
  final frac = parts.length > 1 ? parts[1].padRight(2, '0').substring(0, 2) : '00';
  return '$whole.$frac';
}

/// Payload of the credit application (UC-2), design §4.1.
class CreditApplicationController extends UseCaseInputController {
  String amount = '';
  String loanPurpose = '';
  int? termMonths;
  String repayment = '';

  void update(void Function() change) {
    change();
    notifyListeners();
  }

  @override
  List<String> missingItems(BuildContext context) => [
        if (normalizeAmount(amount).isEmpty)
          dsT(context, 'Monto solicitado', 'Requested amount'),
        if (loanPurpose.isEmpty) dsT(context, 'Para qué es el crédito', 'Purpose of the credit'),
        if (termMonths == null) dsT(context, 'Plazo', 'Term'),
        if (repayment.isEmpty) dsT(context, 'Forma de pago', 'Repayment'),
      ];

  @override
  List<MapEntry<String, String>> summary(BuildContext context) => [
        MapEntry(dsT(context, 'Monto', 'Amount'),
            normalizeAmount(amount).isEmpty ? '' : 'L ${normalizeAmount(amount)}'),
        MapEntry(dsT(context, 'Para qué', 'Purpose'),
            loanPurposeLabel(context, loanPurpose)),
        MapEntry(dsT(context, 'Plazo', 'Term'),
            termMonths == null ? '' : '$termMonths ${dsT(context, 'meses', 'months')}'),
        MapEntry(dsT(context, 'Pago', 'Repayment'),
            repaymentLabel(context, repayment)),
      ];

  @override
  Future<List<Map<String, dynamic>>> buildPayloadObjects(
      {required String requestId,
      required List<Map<String, dynamic>> owners}) async {
    var app = await dsTemplate(DsRalType.creditApplication);
    setObjectMethodUID(app, const Uuid().v4());
    app['identity']['name'] = 'Credit application $requestId';
    app['currentOwners'] = owners;
    app = dsSetProperty(app, 'requestId', requestId);
    app = dsSetProperty(app, 'requestedAmount',
        {'value': normalizeAmount(amount), 'currency': ggmsCurrency});
    app = dsSetProperty(app, 'loanPurpose', loanPurpose);
    app = dsSetProperty(app, 'requestedTermMonths', termMonths ?? 0);
    app = dsSetProperty(app, 'repaymentPreference', repayment);
    return [app];
  }
}

const loanPurposes = [
  'CROP_MAINTENANCE',
  'FERTILIZER',
  'HARVEST',
  'RENOVATION',
  'PROCESSING_EQUIPMENT',
  'OTHER'
];

String loanPurposeLabel(BuildContext context, String v) {
  switch (v) {
    case 'CROP_MAINTENANCE':
      return dsT(context, 'Mantenimiento del cafetal', 'Crop maintenance');
    case 'FERTILIZER':
      return dsT(context, 'Fertilizantes e insumos', 'Fertilizer and inputs');
    case 'HARVEST':
      return dsT(context, 'Gastos de cosecha', 'Harvest costs');
    case 'RENOVATION':
      return dsT(context, 'Renovación de plantas', 'Plant renovation');
    case 'PROCESSING_EQUIPMENT':
      return dsT(context, 'Equipo de beneficio', 'Processing equipment');
    case 'OTHER':
      return dsT(context, 'Otro', 'Other');
  }
  return v;
}

String repaymentLabel(BuildContext context, String v) {
  switch (v) {
    case 'MONTHLY':
      return dsT(context, 'mensual', 'monthly');
    case 'QUARTERLY':
      return dsT(context, 'cada tres meses', 'quarterly');
    case 'AT_HARVEST':
      return dsT(context, 'a la cosecha', 'at harvest');
  }
  return v;
}

class CreditApplicationForm extends StatelessWidget {
  const CreditApplicationForm({super.key, required this.controller});
  final CreditApplicationController controller;

  @override
  Widget build(BuildContext context) {
    final c = controller;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          initialValue: c.amount,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
          decoration: InputDecoration(
            labelText: dsT(context, 'Monto solicitado (Lempiras)',
                'Requested amount (Lempiras)'),
            prefixText: 'L ',
            border: const OutlineInputBorder(),
          ),
          onChanged: (v) => c.update(() => c.amount = v),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: c.loanPurpose.isEmpty ? null : c.loanPurpose,
          decoration: InputDecoration(
            labelText: dsT(context, '¿Para qué es el crédito?',
                'What is the credit for?'),
            border: const OutlineInputBorder(),
          ),
          items: [
            for (final p in loanPurposes)
              DropdownMenuItem(value: p, child: Text(loanPurposeLabel(context, p))),
          ],
          onChanged: (v) => c.update(() => c.loanPurpose = v ?? ''),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<int>(
          initialValue: c.termMonths,
          decoration: InputDecoration(
            labelText: dsT(context, 'Plazo', 'Term'),
            border: const OutlineInputBorder(),
          ),
          items: [
            for (final m in [6, 9, 12, 18, 24, 36])
              DropdownMenuItem(
                  value: m, child: Text('$m ${dsT(context, 'meses', 'months')}')),
          ],
          onChanged: (v) => c.update(() => c.termMonths = v),
        ),
        const SizedBox(height: 12),
        Text(dsT(context, '¿Cómo prefiere pagar?', 'How would you like to repay?')),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          children: [
            for (final r in ['MONTHLY', 'QUARTERLY', 'AT_HARVEST'])
              ChoiceChip(
                label: Text(repaymentLabel(context, r)),
                selected: c.repayment == r,
                onSelected: (_) => c.update(() => c.repayment = r),
              ),
          ],
        ),
      ],
    );
  }
}

/// Status display of Garantía Verde (design §6.4, `ggms.statusMap.v1`).
/// Only stages the app can derive from received events; no invented progress.
DsStatusDisplay ggmsStatus(BuildContext context, DsCaseView view) {
  String t(String es, String en) => dsT(context, es, en);
  const wait = DsCaseGroup.waiting;
  const act = DsCaseGroup.actionRequired;
  const closed = DsCaseGroup.closed;
  final reason = view.reasonText ?? '';
  switch (view.state) {
    case DsCaseState.savedNotSent:
      return DsStatusDisplay(t('Guardada, falta enviar', 'Saved, not sent yet'), act);
    case DsCaseState.submitted:
    case DsCaseState.waitingForGrants:
    case DsCaseState.readyToPublish:
      return DsStatusDisplay(t('Recibida', 'Received'), wait);
    case DsCaseState.riskAnalysisPending:
      return DsStatusDisplay(t('Revisando la parcela', 'Checking the plot'), wait);
    case DsCaseState.riskAnalysisFailed:
      return DsStatusDisplay(
          t('No se pudo revisar la parcela, se reintenta',
              'The plot could not be checked, retrying'),
          wait);
    case DsCaseState.published:
      return DsStatusDisplay(t('Lista para Confianza', 'Ready for Confianza'), wait);
    case DsCaseState.transferred:
      return DsStatusDisplay(t('Enviada a Confianza', 'Sent to Confianza'), wait);
    case DsCaseState.underAnalysis:
    case DsCaseState.preApproved:
      return DsStatusDisplay(t('Con Confianza', 'With Confianza'), wait);
    case DsCaseState.evidenceDefect:
      return DsStatusDisplay(
          t('Con Confianza (problema técnico, lo resolvemos)',
              'With Confianza (technical problem, we are fixing it)'),
          wait);
    case DsCaseState.marketplaceOpen:
      final until = view.submissionDeadline;
      return DsStatusDisplay(
          until == null
              ? t('Con los bancos', 'With the banks')
              : t('Con los bancos, hasta ${dsDate(until)}',
                  'With the banks, until ${dsDate(until)}'),
          wait);
    case DsCaseState.offersAvailable:
      return DsStatusDisplay(t('Ofertas listas', 'Offers ready'), act);
    case DsCaseState.acceptanceSent:
      return DsStatusDisplay(
          t('Oferta elegida, se está enviando', 'Offer chosen, being sent'), wait);
    case DsCaseState.accepted:
    case DsCaseState.disbursementPending:
      return DsStatusDisplay(
          t('Oferta aceptada, el banco le contactará',
              'Offer accepted, the bank will contact you'),
          wait);
    case DsCaseState.guaranteeIssued:
      return DsStatusDisplay(t('Garantía emitida', 'Guarantee issued'), closed);
    case DsCaseState.rejectedEudr:
      return DsStatusDisplay(
          reason.isEmpty ? t('No aprobada', 'Not approved') : t('No aprobada – $reason', 'Not approved – $reason'),
          closed,
          isError: true);
    case DsCaseState.noOffers:
      return DsStatusDisplay(t('Sin ofertas', 'No offers'), closed);
    case DsCaseState.guaranteeExpired:
      return DsStatusDisplay(t('Venció', 'Expired'), closed);
    case DsCaseState.guaranteeCancelled:
      return DsStatusDisplay(
          t('Cancelada (no hubo desembolso)', 'Cancelled (no disbursement)'), closed);
    case DsCaseState.guaranteeRevoked:
      return DsStatusDisplay(t('Garantía revocada', 'Guarantee revoked'), closed,
          isError: true);
    case DsCaseState.withdrawn:
      return DsStatusDisplay(t('Retirada', 'Withdrawn'), closed);
    case DsCaseState.grantWithdrawn:
      return DsStatusDisplay(
          t('Autorización retirada', 'Permission withdrawn'), closed);
    case DsCaseState.invalid:
      return DsStatusDisplay(
          reason.isEmpty
              ? t('No se pudo enviar', 'Could not be sent')
              : t('No se pudo enviar – $reason', 'Could not be sent – $reason'),
          closed,
          isError: true);
  }
  return DsStatusDisplay(view.state, wait);
}
