import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:trace_foodchain_app/services/open_ral_service.dart';

import 'ds_store.dart';

/// "Productor activo": for whom the user is acting right now (design §6.1).
///
/// Null means nobody is selected. A farmer acting for themselves has their
/// own user object here ("Yo mismo") - there is no separate flow for it
/// (TFC-F-41).
class ActingContext {
  ActingContext._();
  static final ActingContext instance = ActingContext._();

  final ValueNotifier<Map<String, dynamic>?> activeProducer =
      ValueNotifier(null);

  String? get activeProducerUid {
    final p = activeProducer.value;
    return p == null ? null : getObjectMethodUID(p);
  }

  bool get isSelf =>
      activeProducerUid != null &&
      activeProducerUid == FirebaseAuth.instance.currentUser?.uid;

  void select(Map<String, dynamic>? producer) =>
      activeProducer.value = producer;

  String displayName() {
    final p = activeProducer.value;
    return p == null ? '' : DsStore.nameOf(p);
  }
}
