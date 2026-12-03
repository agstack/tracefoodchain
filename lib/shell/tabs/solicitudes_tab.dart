import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:trace_foodchain_app/dataspace/cases/case_pages.dart';
import 'package:trace_foodchain_app/dataspace/ds_cloud_pull.dart';
import 'package:trace_foodchain_app/dataspace/ds_store.dart';
import 'package:trace_foodchain_app/dataspace/ds_text.dart';
import 'package:trace_foodchain_app/dataspace/use_case_registry.dart';

/// Case views of the signed-in user, grouped (design §6.3 "Solicitudes").
Map<DsCaseGroup, List<DsCaseView>> groupedCases(BuildContext context) {
  final uid = FirebaseAuth.instance.currentUser?.uid;
  final groups = {for (final g in DsCaseGroup.values) g: <DsCaseView>[]};
  for (final c in DsStore.instance.cases(userUid: uid)) {
    final view = DsStore.instance.viewOf(c);
    groups[statusFor(context, view).group]!.add(view);
  }
  return groups;
}

class SolicitudesTab extends StatefulWidget {
  const SolicitudesTab({super.key});

  @override
  State<SolicitudesTab> createState() => _SolicitudesTabState();
}

class _SolicitudesTabState extends State<SolicitudesTab> {
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  /// Fetches case states and offers from the cloud - the landscape web app
  /// gets them no other way (see [pullDataspaceObjects]).
  Future<void> _refresh() async {
    if (mounted) setState(() => _loading = true);
    await pullDataspaceObjects();
    if (mounted) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final groups = groupedCases(context);
    final total = groups.values.fold<int>(0, (n, l) => n + l.length);
    if (total == 0) {
      if (_loading) return const Center(child: CircularProgressIndicator());
      return RefreshIndicator(
        onRefresh: _refresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 160),
            Text(
              dsT(
                  context,
                  'Todavía no hay solicitudes. Las ofertas están en "Mercado".',
                  'No applications yet. Offerings are in "Marketplace".'),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }
    final titles = {
      DsCaseGroup.actionRequired:
          dsT(context, 'Requiere acción', 'Action required'),
      DsCaseGroup.waiting: dsT(context, 'En espera', 'Waiting'),
      DsCaseGroup.closed: dsT(context, 'Cerradas', 'Closed'),
    };
    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          if (_loading) const LinearProgressIndicator(),
          for (final g in DsCaseGroup.values)
            if (groups[g]!.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 4),
                child: Text('${titles[g]} (${groups[g]!.length})',
                    style: Theme.of(context).textTheme.titleMedium),
              ),
              for (final v in groups[g]!)
                CaseTile(view: v, onChanged: () => setState(() {})),
            ],
        ],
      ),
    );
  }
}
