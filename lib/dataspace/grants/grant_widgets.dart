import 'package:flutter/material.dart';
import 'package:trace_foodchain_app/helpers/utc_time.dart';

import '../ds_methods.dart';
import '../ds_store.dart';
import '../ds_text.dart';
import 'consent_texts.dart';

String purposeLabel(BuildContext context, String purpose) =>
    consentStatementFor(context, purpose, '').title;

String _recipients(Map<String, dynamic> grant) {
  final list = DsStore.propList(grant, 'granteeParticipants');
  return list.isEmpty ? '–' : list.join(', ');
}

/// One grant with its state and a withdrawal button (design §7.3).
class GrantTile extends StatelessWidget {
  const GrantTile({super.key, required this.grant, this.onChanged});
  final Map<String, dynamic> grant;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    final withdrawn = DsStore.isWithdrawn(grant);
    final grantedAt = parseStoredTime(DsStore.prop(grant, 'grantedAt'));
    final withdrawnAt = parseStoredTime(DsStore.prop(grant, 'withdrawnAt'));
    final purpose = DsStore.prop(grant, 'purpose');
    return Card(
      child: ListTile(
        leading: Icon(withdrawn ? Icons.block : Icons.verified,
            color: withdrawn ? Colors.grey : Colors.green),
        title: Text(purposeLabel(context, purpose)),
        subtitle: Text([
          '${dsT(context, 'Para', 'For')}: ${_recipients(grant)}',
          '${dsT(context, 'Dada el', 'Given on')} ${dsDate(grantedAt)}',
          if (withdrawn)
            '${dsT(context, 'Retirada el', 'Withdrawn on')} ${dsDate(withdrawnAt)}',
        ].join('\n')),
        isThreeLine: true,
        trailing: withdrawn
            ? null
            : TextButton(
                onPressed: () => _withdraw(context),
                child: Text(dsT(context, 'Retirar', 'Withdraw')),
              ),
      ),
    );
  }

  Future<void> _withdraw(BuildContext context) async {
    final recipients = _recipients(grant);
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(dsT(context, '¿Retirar la autorización?',
            'Withdraw the permission?')),
        content: Text(withdrawalNotice(context, recipients)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: Text(dsT(context, 'Volver', 'Back'))),
          FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: Text(dsT(context, 'Retirar', 'Withdraw'))),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await revokeDataUsage(grant);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(dsT(
                context,
                'Autorización retirada. Se comunica con la próxima conexión.',
                'Permission withdrawn. It is passed on with the next connection.'))));
      }
      onChanged?.call();
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('$e')));
      }
    }
  }
}

/// All grants of a subject ("Autorizaciones" / "Mis autorizaciones").
class GrantsList extends StatefulWidget {
  const GrantsList({super.key, required this.subjectUid});
  final String subjectUid;

  @override
  State<GrantsList> createState() => _GrantsListState();
}

class _GrantsListState extends State<GrantsList> {
  @override
  Widget build(BuildContext context) {
    final grants = DsStore.instance.grantsOfSubject(widget.subjectUid);
    if (grants.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(8),
        child: Text(dsT(context, 'Todavía no hay autorizaciones.',
            'No permissions yet.')),
      );
    }
    return Column(
      children: [
        for (final g in grants)
          GrantTile(grant: g, onChanged: () => setState(() {})),
      ],
    );
  }
}
