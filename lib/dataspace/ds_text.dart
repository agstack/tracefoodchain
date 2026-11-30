import 'package:flutter/widgets.dart';

/// Texts of the dataspace screens.
///
/// Spanish is the primary language (farmers and traders in Honduras, design
/// O-1: plain language, to be reviewed with Confianza and a farmers'
/// representative); every other locale gets the English text. Kept next to
/// the widgets instead of the ARB files while the wording is still being
/// reviewed - move to l10n once it is final.
String dsT(BuildContext context, String es, String en) {
  final lang = Localizations.maybeLocaleOf(context)?.languageCode ?? 'es';
  return lang == 'es' ? es : en;
}

String dsLang(BuildContext context) {
  final lang = Localizations.maybeLocaleOf(context)?.languageCode ?? 'es';
  return lang == 'es' ? 'es' : 'en';
}

/// "hace 2 días" / "2 days ago" - waiting time is shown, never a progress.
String dsAgo(BuildContext context, DateTime? time) {
  if (time == null) return '';
  final d = DateTime.now().difference(time);
  final es = dsLang(context) == 'es';
  if (d.inMinutes < 1) return es ? 'ahora' : 'now';
  if (d.inHours < 1) {
    return es ? 'hace ${d.inMinutes} min' : '${d.inMinutes} min ago';
  }
  if (d.inDays < 1) return es ? 'hace ${d.inHours} h' : '${d.inHours} h ago';
  return es
      ? 'hace ${d.inDays} ${d.inDays == 1 ? "día" : "días"}'
      : '${d.inDays} ${d.inDays == 1 ? "day" : "days"} ago';
}

String dsDate(DateTime? time) {
  if (time == null) return '';
  final t = time.toLocal();
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(t.day)}.${two(t.month)}.${t.year}';
}
