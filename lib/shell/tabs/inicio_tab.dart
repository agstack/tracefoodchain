import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trace_foodchain_app/dataspace/cases/case_pages.dart';
import 'package:trace_foodchain_app/dataspace/ds_constants.dart';
import 'package:trace_foodchain_app/dataspace/ds_store.dart';
import 'package:trace_foodchain_app/dataspace/ds_text.dart';
import 'package:trace_foodchain_app/dataspace/use_case_registry.dart';
import 'package:trace_foodchain_app/main.dart';
import 'package:trace_foodchain_app/providers/app_state.dart';
import 'package:trace_foodchain_app/screens/inbox_screen.dart';
import 'package:trace_foodchain_app/services/open_ral_service.dart';

import '../action_registry.dart';
import '../shell_state.dart';
import 'solicitudes_tab.dart';

/// "Inicio": what is to be done now, then what is waiting (design §6.3).
class InicioTab extends StatelessWidget {
  const InicioTab({super.key});

  String _greeting(BuildContext context) {
    final h = DateTime.now().hour;
    if (h < 12) return dsT(context, 'Buenos días', 'Good morning');
    if (h < 19) return dsT(context, 'Buenas tardes', 'Good afternoon');
    return dsT(context, 'Buenas noches', 'Good evening');
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final name = appUserDoc == null
        ? ''
        : (DsStore.prop(appUserDoc!, 'firstName').isNotEmpty
            ? DsStore.prop(appUserDoc!, 'firstName')
            : DsStore.nameOf(appUserDoc!));
    final groups = groupedCases(context);
    final pending = DsStore.instance.pendingUploads();
    final t = Theme.of(context).textTheme;
    final todo = <Widget>[];

    for (final v in groups[DsCaseGroup.actionRequired]!) {
      if (v.state == DsCaseState.offersAvailable) {
        DateTime? until;
        for (final o in DsStore.instance
            .offersOf(getObjectMethodUID(v.caseObject))) {
          final u = DateTime.tryParse(DsStore.prop(o, 'validUntil'));
          if (u != null && (until == null || u.isBefore(until))) until = u;
        }
        final n = DsStore.instance
            .offersOf(getObjectMethodUID(v.caseObject))
            .length;
        todo.add(_TodoCard(
          icon: Icons.payments,
          title: dsT(context,
              '$n ofertas de crédito para ${caseSubjectName(v.caseObject)}',
              '$n credit offers for ${caseSubjectName(v.caseObject)}'),
          subtitle: until == null
              ? null
              : dsT(context, 'vencen el ${dsDate(until)}',
                  'expire on ${dsDate(until)}'),
          action: dsT(context, 'Ver ofertas', 'View offers'),
          onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => CaseDetailPage(
                      requestId: getObjectMethodUID(v.caseObject)))),
        ));
      }
    }
    if (pending > 0) {
      todo.add(_TodoCard(
        icon: Icons.cloud_upload,
        title: dsT(context, '$pending datos de solicitudes sin enviar',
            '$pending application records not sent'),
        subtitle: appState.isConnected
            ? dsT(context, 'se están enviando', 'being sent')
            : dsT(context, 'se envían con conexión', 'sent when online'),
        action: dsT(context, 'Detalles', 'Details'),
        onTap: () => ShellState.instance.goTo(ShellTab.solicitudes),
      ));
    }
    if (inboxCount.value > 0) {
      todo.add(_TodoCard(
        icon: Icons.inbox,
        title: dsT(context, '${inboxCount.value} envíos de café por recibir',
            '${inboxCount.value} coffee transfers to receive'),
        action: dsT(context, 'Abrir', 'Open'),
        onTap: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => const InboxScreen())),
      ));
    }

    final waiting = groups[DsCaseGroup.waiting]!;
    final actions = ActionRegistry.instance.forRole(appState.userRole);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('${_greeting(context)}${name.isEmpty ? '' : ', $name'}',
            style: t.headlineSmall),
        const SizedBox(height: 16),
        Text(dsT(context, 'PARA HACER', 'TO DO'), style: t.labelLarge),
        if (todo.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(dsT(context, 'Nada pendiente.', 'Nothing pending.')),
          ),
        ...todo,
        if (waiting.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(dsT(context, 'EN ESPERA', 'WAITING'), style: t.labelLarge),
          for (final v in waiting.take(5))
            ListTile(
              dense: true,
              title: Text(caseSubjectName(v.caseObject)),
              subtitle: Text(
                  '${statusFor(context, v).label} · ${dsAgo(context, v.stateAt)}'),
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => CaseDetailPage(
                          requestId: getObjectMethodUID(v.caseObject)))),
            ),
        ],
        if (actions.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(dsT(context, 'ACCESOS RÁPIDOS', 'QUICK ACCESS'),
              style: t.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final a in actions)
                ActionChip(
                  avatar: Icon(a.icon, size: 18),
                  label: Text(a.label(context)),
                  onPressed: () => a.run(context),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _TodoCard extends StatelessWidget {
  const _TodoCard({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.action,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          leading: Icon(icon, color: Colors.orange),
          title: Text(title),
          subtitle: subtitle == null ? null : Text(subtitle!),
          trailing: TextButton(onPressed: onTap, child: Text(action)),
        ),
      );
}
