import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trace_foodchain_app/dataspace/acting_context.dart';
import 'package:trace_foodchain_app/dataspace/ds_cloud_pull.dart';
import 'package:trace_foodchain_app/dataspace/ds_gateway_client.dart';
import 'package:trace_foodchain_app/dataspace/ds_text.dart';
import 'package:trace_foodchain_app/main.dart';
import 'package:trace_foodchain_app/providers/app_state.dart';
import 'package:trace_foodchain_app/screens/trader_screen.dart';

import 'shell_state.dart';
import 'tabs/inicio_tab.dart';
import 'tabs/mercado_tab.dart';
import 'tabs/productores_tab.dart';
import 'tabs/solicitudes_tab.dart';

/// First-Mile shell for farmers, traders and processors (design §6.2):
/// Inicio · Comercio · Mercado · Solicitudes · Productores (farmer: Mis datos).
///
/// Bottom navigation on phones, a navigation rail on wide screens. Lives in
/// the body of the home screen, which keeps app bar, sync and speed dial.
class FirstMileShell extends StatefulWidget {
  const FirstMileShell({super.key});

  @override
  State<FirstMileShell> createState() => _FirstMileShellState();
}

class _FirstMileShellState extends State<FirstMileShell> {
  @override
  void initState() {
    super.initState();
    DsGatewayClient.instance.registerDevice();
    repaintContainerList.addListener(_onRepaint);
    _pullDataspace();
  }

  @override
  void dispose() {
    repaintContainerList.removeListener(_onRepaint);
    super.dispose();
  }

  /// Case states and offers for the dashboard - the landscape web app gets
  /// them only this way (see [pullDataspaceObjects]).
  Future<void> _pullDataspace() async {
    final changed = await pullDataspaceObjects();
    if (changed > 0 && mounted) setState(() {});
  }

  /// The sync only ever sets the flag to true; reset it so the next sync
  /// notifies again (a ValueNotifier skips true -> true). Each sync also
  /// refreshes the dataspace objects.
  void _onRepaint() {
    if (!repaintContainerList.value) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      repaintContainerList.value = false;
    });
    _pullDataspace();
  }

  ({IconData icon, String label}) _destination(
      BuildContext context, ShellTab tab, bool isFarmer) {
    switch (tab) {
      case ShellTab.inicio:
        return (icon: Icons.home, label: dsT(context, 'Inicio', 'Home'));
      case ShellTab.comercio:
        return (
          icon: Icons.swap_horiz,
          label: dsT(context, 'Comercio', 'Trade')
        );
      case ShellTab.mercado:
        return (
          icon: Icons.storefront,
          label: dsT(context, 'Mercado', 'Market')
        );
      case ShellTab.solicitudes:
        return (
          icon: Icons.assignment,
          label: dsT(context, 'Solicitudes', 'Applications')
        );
      case ShellTab.productores:
        return isFarmer
            ? (icon: Icons.person, label: dsT(context, 'Mis datos', 'My data'))
            : (
                icon: Icons.groups,
                label: dsT(context, 'Productores', 'Producers')
              );
    }
  }

  // New instances on every build (no const): the tabs read the local store
  // directly and must rebuild after a sync (repaintContainerList).
  Widget _content(ShellTab tab, bool isFarmer) {
    switch (tab) {
      case ShellTab.inicio:
        // ignore: prefer_const_constructors
        return InicioTab();
      case ShellTab.comercio:
        // ignore: prefer_const_constructors
        return TraderScreen();
      case ShellTab.mercado:
        // ignore: prefer_const_constructors
        return MercadoTab();
      case ShellTab.solicitudes:
        // ignore: prefer_const_constructors
        return SolicitudesTab();
      case ShellTab.productores:
        final self = FirebaseAuth.instance.currentUser?.uid;
        return isFarmer && self != null
            ? ProducerProfileView(producerUid: self)
            // ignore: prefer_const_constructors
            : ProductoresTab();
    }
  }

  @override
  Widget build(BuildContext context) {
    final role = Provider.of<AppState>(context).userRole;
    final isFarmer = role == 'Farmer';
    final tabs = ShellState.tabsFor(role);
    final wide = MediaQuery.of(context).size.width >= 900;

    return AnimatedBuilder(
      animation: Listenable.merge([
        ShellState.instance.tab,
        ActingContext.instance.activeProducer,
        repaintContainerList,
      ]),
      builder: (context, _) {
        var current = ShellState.instance.tab.value;
        if (!tabs.contains(current)) current = tabs.first;
        final index = tabs.indexOf(current);
        final content = Column(
          children: [
            if (ActingContext.instance.activeProducer.value != null &&
                !isFarmer)
              _ActiveProducerChip(),
            Expanded(
              child: KeyedSubtree(
                key: ValueKey(current.name),
                child: _content(current, isFarmer),
              ),
            ),
          ],
        );
        if (wide) {
          return Row(
            children: [
              NavigationRail(
                selectedIndex: index,
                labelType: NavigationRailLabelType.all,
                onDestinationSelected: (i) => ShellState.instance.goTo(tabs[i]),
                destinations: [
                  for (final tab in tabs)
                    NavigationRailDestination(
                      icon: Icon(_destination(context, tab, isFarmer).icon),
                      label: Text(_destination(context, tab, isFarmer).label),
                    ),
                ],
              ),
              const VerticalDivider(width: 1),
              Expanded(child: content),
            ],
          );
        }
        return Column(
          children: [
            Expanded(child: content),
            NavigationBar(
              selectedIndex: index,
              height: 64,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              onDestinationSelected: (i) => ShellState.instance.goTo(tabs[i]),
              destinations: [
                for (final tab in tabs)
                  NavigationDestination(
                    icon: Icon(_destination(context, tab, isFarmer).icon),
                    label: _destination(context, tab, isFarmer).label,
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

/// "Productor activo: María López ▾" - always visible while set (design §6.1).
class _ActiveProducerChip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final producer = ActingContext.instance.activeProducer.value!;
    return Container(
      width: double.infinity,
      color: Colors.green.shade50,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: InputChip(
              avatar: const Icon(Icons.person_pin, size: 18),
              label: Text(
                  '${dsT(context, 'Productor activo', 'Active producer')}: ${ActingContext.instance.displayName()}',
                  overflow: TextOverflow.ellipsis),
              onPressed: () => openProducerProfile(context, producer),
              onDeleted: () => ActingContext.instance.select(null),
            ),
          ),
        ],
      ),
    );
  }
}
