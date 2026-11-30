/// Gibt dem Event-Loop kurz die Kontrolle zurück, damit die Oberfläche in
/// langen Schleifen zeichnen kann.
///
/// Im Browser nicht über `Future.delayed(Duration.zero)`: das ist ein
/// `setTimeout`, und den drosselt Chrome in Tabs im Hintergrund auf bis zu
/// einmal pro Minute. Eine Schleife mit einer Pause je 50 Dokumente lief dort
/// minutenlang (Sync-Scan bis zu 19 Minuten). Im verborgenen Tab gibt es
/// nichts zu zeichnen - dort entfällt die Pause ganz.
library;

export 'ui_yield_io.dart' if (dart.library.html) 'ui_yield_web.dart';
