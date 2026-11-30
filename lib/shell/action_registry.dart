import 'package:flutter/material.dart';
import 'package:trace_foodchain_app/dataspace/acting_context.dart';
import 'package:trace_foodchain_app/dataspace/ds_constants.dart';
import 'package:trace_foodchain_app/dataspace/ds_text.dart';
import 'package:trace_foodchain_app/dataspace/identification/identify_subject_page.dart';
import 'package:trace_foodchain_app/widgets/shared_widgets.dart';

import 'shell_state.dart';
import 'tabs/productores_tab.dart';

/// An action the user can start - shown as quick access on "Inicio" and,
/// later, in the speed dial (design §6.3). Filtered by role; use case
/// actions only show where the use case is active.
class FirstMileAction {
  const FirstMileAction({
    required this.id,
    required this.icon,
    required this.label,
    required this.roles,
    required this.run,
  });

  final String id;
  final IconData icon;
  final String Function(BuildContext) label;
  final Set<String> roles;
  final Future<void> Function(BuildContext) run;
}

const _commerceRoles = {'Trader', 'Processor', 'Importer', 'SUPERADMIN', 'tfcAdmin'};
const _intermediaryRoles = {'Trader', 'Processor', 'SUPERADMIN', 'tfcAdmin'};
const _applicantRoles = {'Farmer', 'Trader', 'Processor', 'SUPERADMIN', 'tfcAdmin'};

class ActionRegistry {
  ActionRegistry._();
  static final ActionRegistry instance = ActionRegistry._();

  final List<FirstMileAction> _actions = [
    FirstMileAction(
      id: 'commerce.buyCoffee',
      icon: Icons.shopping_basket,
      label: (c) => dsT(c, 'Comprar café', 'Buy coffee'),
      roles: _commerceRoles,
      run: (c) => showBuyCoffeeOptions(c),
    ),
    FirstMileAction(
      id: 'dataspace.newApplication',
      icon: Icons.note_add,
      label: (c) => dsT(c, 'Nueva solicitud', 'New application'),
      roles: _applicantRoles,
      run: (c) async => ShellState.instance.goTo(ShellTab.mercado),
    ),
    FirstMileAction(
      id: 'dataspace.scanCarnet',
      icon: Icons.qr_code_scanner,
      label: (c) => dsT(c, 'Escanear carnet', 'Scan ID card'),
      roles: _intermediaryRoles,
      run: (c) async {
        final id = await IdentifySubjectPage.open(c,
            purpose: IdentificationPurpose.submission,
            allowedMethods: const [
              DsIdentificationMethod.qrCarnet,
              DsIdentificationMethod.documentSighted
            ]);
        if (id == null || !c.mounted) return;
        ActingContext.instance.select(id.subject);
        await openProducerProfile(c, id.subject);
      },
    ),
  ];

  void register(FirstMileAction action) {
    _actions.removeWhere((a) => a.id == action.id);
    _actions.add(action);
  }

  List<FirstMileAction> forRole(String? role) =>
      _actions.where((a) => a.roles.contains(role)).toList();
}
