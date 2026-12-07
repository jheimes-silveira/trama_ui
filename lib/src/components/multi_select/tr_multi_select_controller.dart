import 'package:flutter/foundation.dart';

/// Controlador que gerencia os valores selecionados de um [TrMultiSelect].
class TrMultiSelectController<T> extends ValueNotifier<Set<T>> {
  /// Cria um [TrMultiSelectController] com [value], [min] e [max] opcionais
  /// como limites de seleção.
  TrMultiSelectController({
    Set<T>? value,
    this.min = 0,
    this.max,
  }) : assert(min >= 0, 'min must be >= 0'),
       assert(max == null || max >= min, 'max must be >= min'),
       super(Set<T>.unmodifiable(value ?? <T>{}));

  /// Número mínimo de itens que devem permanecer selecionados.
  final int min;

  /// Número máximo opcional de itens que podem ser selecionados simultaneamente.
  final int? max;

  /// Retorna `true` quando [item] está selecionado no momento.
  bool contains(T item) => value.contains(item);

  /// Retorna `true` quando a seleção atingiu [max].
  bool get isFull => max != null && value.length >= max!;

  /// Adiciona [item] à seleção quando estiver abaixo de [max].
  void select(T item) {
    if (value.contains(item)) return;
    if (max != null && value.length >= max!) return;
    value = Set<T>.unmodifiable(<T>{...value, item});
  }

  /// Remove [item] da seleção quando estiver acima de [min].
  void deselect(T item) {
    if (!value.contains(item)) return;
    if (value.length <= min) return;
    final next = Set<T>.of(value)..remove(item);
    value = Set<T>.unmodifiable(next);
  }

  /// Alterna [item] dentro ou fora da seleção respeitando [min] e [max].
  void toggle(T item) {
    if (value.contains(item)) {
      deselect(item);
    } else {
      select(item);
    }
  }

  /// Remove [item] da seleção (atalho para [deselect]).
  void remove(T item) => deselect(item);

  /// Limpa todos os itens selecionados quando [min] for `0`.
  void clear() {
    if (min > 0 || value.isEmpty) return;
    value = Set<T>.unmodifiable(<T>{});
  }

  /// Substitui toda a seleção por [next].
  void replaceAll(Set<T> next) {
    if (setEquals(value, next)) return;
    value = Set<T>.unmodifiable(next);
  }
}
