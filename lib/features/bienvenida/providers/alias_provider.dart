import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Guarda el alias del jugador. Cadena vacía = todavía no ha entrado.
class AliasNotifier extends Notifier<String> {
  @override
  String build() => '';

  void cambiar(String alias) {
    state = alias.trim();
  }
}

final aliasProvider = NotifierProvider<AliasNotifier, String>(
  AliasNotifier.new,
);
