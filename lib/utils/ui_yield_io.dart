/// Mobil und Desktop: Timer werden nicht gedrosselt.
Future<void> yieldToUi() => Future.delayed(Duration.zero);
