import 'dart:html' as html;

/// Web: im verborgenen Tab keine Pause - der gedrosselte Timer würde die
/// Schleife sonst je Pause bis zu eine Minute anhalten, und gezeichnet wird
/// dort ohnehin nichts.
Future<void> yieldToUi() async {
  if (html.document.hidden ?? false) return;
  await Future.delayed(Duration.zero);
}
