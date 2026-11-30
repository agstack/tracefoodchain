import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trace_foodchain_app/dataspace/acting_context.dart';
import 'package:trace_foodchain_app/dataspace/application/application_flow_page.dart';
import 'package:trace_foodchain_app/dataspace/cases/case_pages.dart';
import 'package:trace_foodchain_app/dataspace/ds_gateway_client.dart';
import 'package:trace_foodchain_app/dataspace/ds_store.dart';
import 'package:trace_foodchain_app/dataspace/ds_text.dart';
import 'package:trace_foodchain_app/main.dart';
import 'package:trace_foodchain_app/providers/app_state.dart';
import 'package:trace_foodchain_app/services/open_ral_service.dart';

/// Country of the user for the marketplace filter.
String userCountry() {
  final c = appUserDoc?['currentGeolocation']?['postalAddress']?['country']
      ?.toString()
      .trim()
      .toUpperCase();
  return (c == null || c.isEmpty || c == 'UNKNOWN') ? 'HN' : c;
}

/// "Mercado": offerings from the dataspace (design §6.3, AP11).
///
/// Neutral (DC-5): cards in the order the catalog delivers them, no ranking,
/// no highlight. Works offline with the last stored state; only refreshing
/// needs the network.
class MercadoTab extends StatefulWidget {
  const MercadoTab({super.key});

  @override
  State<MercadoTab> createState() => _MercadoTabState();
}

class _MercadoTabState extends State<MercadoTab> {
  List<DsOffering> _offerings = [];
  String _category = 'ALL';
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final appState = Provider.of<AppState>(context, listen: false);
    final cached = await DsGatewayClient.instance.cachedOfferings();
    if (!mounted) return;
    setState(() => _offerings = cached);
    if (appState.isConnected) await _refresh();
  }

  Future<void> _refresh() async {
    final appState = Provider.of<AppState>(context, listen: false);
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final list = await DsGatewayClient.instance
          .refreshOfferings(country: userCountry(), role: appState.userRole ?? '');
      if (mounted) setState(() => _offerings = list);
    } catch (e) {
      if (mounted) {
        setState(() => _error = dsT(context, 'Sin conexión con el mercado.',
            'No connection to the marketplace.'));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final role = Provider.of<AppState>(context).userRole ?? '';
    final country = userCountry();
    final visible = _offerings.where((o) {
      if (o.countries.isNotEmpty && !o.countries.contains(country)) return false;
      if (o.eligibleRoles.isNotEmpty &&
          !o.eligibleRoles.contains(role) &&
          role != 'SUPERADMIN' &&
          role != 'tfcAdmin') {
        return false;
      }
      final until = o.validUntil;
      if (until != null && until.isBefore(DateTime.now())) return false;
      return _category == 'ALL' || o.category == _category;
    }).toList();

    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Text(dsT(context, 'Mercado', 'Marketplace'),
                  style: Theme.of(context).textTheme.titleLarge),
              const Spacer(),
              Chip(label: Text(country)),
              IconButton(
                tooltip: dsT(context, 'Actualizar', 'Refresh'),
                icon: _loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.refresh),
                onPressed: _loading ? null : _refresh,
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final (key, es, en) in [
                ('ALL', 'Todos', 'All'),
                ('CREDIT', 'Crédito', 'Credit'),
                ('SALE', 'Venta', 'Sale'),
                ('SERVICES', 'Servicios', 'Services'),
              ])
                ChoiceChip(
                  label: Text(dsT(context, es, en)),
                  selected: _category == key,
                  onSelected: (_) => setState(() => _category = key),
                ),
            ],
          ),
          const SizedBox(height: 12),
          for (final o in visible) _OfferingCard(offering: o, onChanged: () => setState(() {})),
          if (visible.isEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(dsT(context, 'No hay ofertas en esta categoría.',
                  'No offerings in this category.')),
            ),
          const SizedBox(height: 12),
          Text(
            dsT(context,
                'Próximamente: ofertas de compra de café, seguros, insumos …',
                'Coming soon: coffee purchase offers, insurance, inputs …'),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          ValueListenableBuilder<DateTime?>(
            valueListenable: DsGatewayClient.instance.offeringsUpdatedAt,
            builder: (context, at, _) => Text(
              [
                if (at != null)
                  '${dsT(context, 'Actualizado', 'Updated')} ${dsAgo(context, at.toLocal())}',
                if (_error != null) _error!,
              ].join(' · '),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

class _OfferingCard extends StatelessWidget {
  const _OfferingCard({required this.offering, required this.onChanged});
  final DsOffering offering;
  final VoidCallback onChanged;

  String _requirement(BuildContext context, String r) {
    if (r == 'ID_DOCUMENT') return dsT(context, 'carnet o DNI', 'ID card or document');
    if (r == 'PLOT') return dsT(context, 'parcela', 'plot');
    if (r.startsWith('GRANTS:')) {
      final n = r.substring(7);
      return dsT(context, '$n autorizaciones', '$n permissions');
    }
    return r;
  }

  @override
  Widget build(BuildContext context) {
    final lang = dsLang(context);
    final producerUid = ActingContext.instance.activeProducerUid;
    final open = producerUid == null
        ? null
        : DsStore.instance.openCaseFor(producerUid, offering.offeringId);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(offering.category == 'CREDIT' ? Icons.eco : Icons.storefront,
                    color: Colors.green),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(offering.title(lang),
                      style: Theme.of(context).textTheme.titleMedium),
                ),
              ],
            ),
            Text(offering.providerName,
                style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            Text(offering.summary(lang)),
            if (offering.requirements.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                  '${dsT(context, 'Requiere', 'Requires')}: ${offering.requirements.map((r) => _requirement(context, r)).join(', ')}',
                  style: Theme.of(context).textTheme.bodySmall),
            ],
            Align(
              alignment: Alignment.centerRight,
              child: open != null
                  ? TextButton(
                      onPressed: () async {
                        await Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => CaseDetailPage(
                                    requestId: getObjectMethodUID(open))));
                        onChanged();
                      },
                      child: Text(dsT(context, 'Solicitud en curso',
                          'Application in progress')),
                    )
                  : FilledButton(
                      onPressed: () async {
                        final requestId =
                            await ApplicationFlowPage.open(context, offering);
                        if (requestId != null && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text(dsT(
                                  context,
                                  'Solicitud guardada. Se envía con la próxima conexión.',
                                  'Application saved. It is sent with the next connection.'))));
                        }
                        onChanged();
                      },
                      child: Text(dsT(context, 'Solicitar', 'Apply')),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
