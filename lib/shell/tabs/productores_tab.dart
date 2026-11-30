import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:trace_foodchain_app/dataspace/acting_context.dart';
import 'package:trace_foodchain_app/dataspace/cases/case_pages.dart';
import 'package:trace_foodchain_app/dataspace/ds_constants.dart';
import 'package:trace_foodchain_app/dataspace/ds_store.dart';
import 'package:trace_foodchain_app/dataspace/ds_text.dart';
import 'package:trace_foodchain_app/dataspace/grants/grant_widgets.dart';
import 'package:trace_foodchain_app/dataspace/identification/identify_subject_page.dart';
import 'package:trace_foodchain_app/dataspace/application/application_flow_page.dart';
import 'package:trace_foodchain_app/main.dart';
import 'package:trace_foodchain_app/services/field_geometry_service.dart';
import 'package:trace_foodchain_app/services/open_ral_service.dart';

Future<void> openProducerProfile(
    BuildContext context, Map<String, dynamic> producer) {
  return Navigator.push(
      context,
      MaterialPageRoute(
          builder: (_) => ProducerProfilePage(
              producerUid: getObjectMethodUID(producer))));
}

/// "Productores": farmers the user works with (design §6.3).
class ProductoresTab extends StatefulWidget {
  const ProductoresTab({super.key});

  @override
  State<ProductoresTab> createState() => _ProductoresTabState();
}

class _ProductoresTabState extends State<ProductoresTab> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _scan() async {
    final id = await IdentifySubjectPage.open(context,
        purpose: IdentificationPurpose.submission,
        allowedMethods: const [
          DsIdentificationMethod.qrCarnet,
          DsIdentificationMethod.documentSighted
        ]);
    if (id == null || !mounted) return;
    ActingContext.instance.select(id.subject);
    await openProducerProfile(context, id.subject);
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final farmers = DsStore.instance.searchFarmers(_search.text);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _search,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: dsT(context, 'Nombre o DNI', 'Name or ID'),
                    border: const OutlineInputBorder(),
                    isDense: true,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                tooltip: dsT(context, 'Escanear carnet', 'Scan ID card'),
                icon: const Icon(Icons.qr_code_scanner),
                onPressed: _scan,
              ),
            ],
          ),
        ),
        Expanded(
          child: farmers.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      dsT(
                          context,
                          'No hay productores en este teléfono. Escanee el carnet de un productor para buscarlo.',
                          'There are no producers on this phone. Scan a producer card to look one up.'),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : ListView.builder(
                  itemCount: farmers.length,
                  itemBuilder: (context, i) {
                    final f = farmers[i];
                    final active =
                        ActingContext.instance.activeProducerUid ==
                            getObjectMethodUID(f);
                    return ListTile(
                      leading: CircleAvatar(
                          child: Icon(active ? Icons.check : Icons.person)),
                      title: Text(DsStore.nameOf(f)),
                      subtitle: Text(DsStore.nationalIdOf(f)),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () async {
                        await openProducerProfile(context, f);
                        if (mounted) setState(() {});
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}

/// Profile of a farmer: plots, permissions, applications (design §6.3).
/// Also "Mis datos" for a farmer looking at themselves.
class ProducerProfilePage extends StatelessWidget {
  const ProducerProfilePage({super.key, required this.producerUid});
  final String producerUid;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: customTheme,
      child: Scaffold(
        appBar: AppBar(
            title: Text(dsT(context, 'Productor', 'Producer'))),
        body: ProducerProfileView(producerUid: producerUid, showSelect: true),
      ),
    );
  }
}

class ProducerProfileView extends StatefulWidget {
  const ProducerProfileView(
      {super.key, required this.producerUid, this.showSelect = false});
  final String producerUid;
  final bool showSelect;

  @override
  State<ProducerProfileView> createState() => _ProducerProfileViewState();
}

class _ProducerProfileViewState extends State<ProducerProfileView> {
  @override
  Widget build(BuildContext context) {
    final producer = DsStore.instance.byUid(widget.producerUid);
    if (producer == null) {
      return Center(
          child: Text(dsT(context, 'Productor no encontrado en este teléfono.',
              'Producer not found on this phone.')));
    }
    final fields = DsStore.instance.fieldsOf(widget.producerUid);
    final cases = DsStore.instance.cases(subjectUid: widget.producerUid);
    final active =
        ActingContext.instance.activeProducerUid == widget.producerUid;
    final t = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const CircleAvatar(radius: 28, child: Icon(Icons.person)),
          title: Text(DsStore.nameOf(producer), style: t.titleLarge),
          subtitle: Text(DsStore.nationalIdOf(producer)),
        ),
        if (widget.showSelect)
          active
              ? OutlinedButton.icon(
                  icon: const Icon(Icons.check),
                  label: Text(dsT(context, 'Productor activo', 'Active producer')),
                  onPressed: () {
                    ActingContext.instance.select(null);
                    setState(() {});
                  },
                )
              : FilledButton.icon(
                  icon: const Icon(Icons.person_pin),
                  label: Text(dsT(context, 'Trabajar con este productor',
                      'Work with this producer')),
                  onPressed: () {
                    ActingContext.instance.select(producer);
                    setState(() {});
                  },
                ),
        const SizedBox(height: 16),
        Text(dsT(context, 'Parcelas', 'Plots'), style: t.titleMedium),
        if (fields.isEmpty)
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(dsT(context, 'No hay parcelas en este teléfono.',
                'No plots on this phone.')),
          ),
        for (final f in fields) _PlotTile(field: f),
        const SizedBox(height: 16),
        Text(dsT(context, 'Autorizaciones', 'Permissions'),
            style: t.titleMedium),
        GrantsList(subjectUid: widget.producerUid),
        const SizedBox(height: 16),
        Text(dsT(context, 'Solicitudes', 'Applications'), style: t.titleMedium),
        if (cases.isEmpty)
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(dsT(context, 'Ninguna solicitud.', 'No applications.')),
          ),
        for (final c in cases)
          CaseTile(
              view: DsStore.instance.viewOf(c),
              onChanged: () => setState(() {})),
      ],
    );
  }
}

class _PlotTile extends StatelessWidget {
  const _PlotTile({required this.field});
  final Map<String, dynamic> field;

  /// UC-1: whether IHCafé received the plot (design §11) - online only.
  Future<String?> _ihcafeState() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('TFC_ihcafe_sync')
          .doc(getObjectMethodUID(field))
          .get()
          .timeout(const Duration(seconds: 5));
      if (!doc.exists) return null;
      final data = doc.data()!;
      if (data['pushedAt'] != null && data['needsPush'] != true) return 'sent';
      return 'pending';
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final rule = checkPlotRule(field);
    return Card(
      child: ListTile(
        leading: Icon(Icons.landscape,
            color: rule == PlotRuleResult.ok ? Colors.green : Colors.orange),
        title: Text(DsStore.nameOf(field).isEmpty
            ? getObjectMethodUID(field).substring(0, 8)
            : DsStore.nameOf(field)),
        subtitle: FutureBuilder<String?>(
          future: _ihcafeState(),
          builder: (context, snap) {
            final parts = [
              '${fieldAreaHa(field).toStringAsFixed(2)} ha',
              if (rule == PlotRuleResult.polygonMissing)
                dsT(context, 'falta el contorno (> 4 ha)',
                    'boundary missing (> 4 ha)'),
              if (snap.data == 'sent')
                dsT(context, 'enviada a IHCafé', 'sent to IHCafé'),
              if (snap.data == 'pending')
                dsT(context, 'pendiente de envío a IHCafé',
                    'waiting to be sent to IHCafé'),
            ];
            return Text(parts.join(' · '));
          },
        ),
      ),
    );
  }
}
