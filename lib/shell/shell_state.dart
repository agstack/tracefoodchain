import 'package:flutter/foundation.dart';

enum ShellTab { inicio, comercio, mercado, solicitudes, productores }

/// Roles that get the First-Mile shell (design §2.1). Registrar roles keep
/// their own screens.
const Set<String> firstMileRoles = {
  'Farmer',
  'Trader',
  'Processor',
  'Importer',
  'SUPERADMIN',
  'tfcAdmin',
};

/// Selected tab of the shell - read by the home screen (speed dial only on
/// "Comercio") and set by actions.
class ShellState {
  ShellState._();
  static final ShellState instance = ShellState._();

  final ValueNotifier<ShellTab> tab = ValueNotifier(ShellTab.inicio);

  void goTo(ShellTab target) => tab.value = target;

  /// Tabs per role (design §2.1): the farmer has "Mis datos" instead of
  /// "Productores", the importer no marketplace and no cases yet.
  static List<ShellTab> tabsFor(String? role) {
    switch (role) {
      case 'Importer':
        return [ShellTab.inicio, ShellTab.comercio];
      default:
        return ShellTab.values;
    }
  }
}
