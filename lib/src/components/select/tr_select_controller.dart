import 'package:flutter/foundation.dart';

/// Controlador que gerencia o valor selecionado de um [TrSelect].
class TrSelectController<T> extends ValueNotifier<T?> {
  /// Cria um [TrSelectController] com um [value] inicial opcional.
  TrSelectController({T? value}) : super(value);

  /// Atualiza a seleção atual para [next].
  void select(T? next) {
    if (value != next) {
      value = next;
    }
  }

  /// Limpa a seleção atual.
  void clear() {
    if (value != null) {
      value = null;
    }
  }

  /// Retorna `true` quando [item] é o valor atualmente selecionado.
  bool contains(T item) => value == item;
}
