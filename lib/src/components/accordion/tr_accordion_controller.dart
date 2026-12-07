import 'package:flutter/foundation.dart';

/// Controlador que gerencia os índices dos itens expandidos de um [TrAccordion].
///
/// Suporta quantidades configuráveis de itens expandidos simultaneamente com [min] e [max]. Quando
/// [max] é atingido e outro item é expandido, o item expandido mais antigo é
/// recolhido automaticamente para que acordeões de seleção única (`max: 1`) e de múltiplos itens
/// limitados façam a transição de forma fluida com um único toque.
class TrAccordionController extends ChangeNotifier {
  /// Cria um [TrAccordionController].
  ///
  /// Lança [ArgumentError] se [initialExpanded] contiver índices negativos ou
  /// exceder [max].
  TrAccordionController({
    this.min = 0,
    this.max,
    Set<int> initialExpanded = const <int>{},
  }) : assert(min >= 0, 'min must be non-negative'),
       assert(
         max == null || max >= min,
         'max must be greater than or equal to min',
       ) {
    for (final index in initialExpanded) {
      if (index < 0) {
        throw ArgumentError.value(
          index,
          'initialExpanded',
          'Accordion item index must be non-negative.',
        );
      }
    }
    final maxItems = max;
    if (maxItems != null && initialExpanded.length > maxItems) {
      throw ArgumentError.value(
        initialExpanded,
        'initialExpanded',
        'Initial expanded items (${initialExpanded.length}) exceed max ($maxItems).',
      );
    }
    _expandedIndices.addAll(initialExpanded);
  }

  /// Cria um [TrAccordionController] no estilo radio, permitindo no máximo 1 item aberto.
  factory TrAccordionController.radio({
    int? initialExpanded,
    bool collapsible = true,
  }) {
    return TrAccordionController(
      min: collapsible ? 0 : 1,
      max: 1,
      initialExpanded: initialExpanded != null
          ? <int>{initialExpanded}
          : const <int>{},
    );
  }

  /// Número mínimo de itens que devem permanecer expandidos após serem abertos.
  final int min;

  /// Número máximo opcional de itens expandidos simultaneamente (`null` = ilimitado).
  final int? max;

  final Set<int> _expandedIndices = <int>{};

  /// Cópia imutável dos índices de itens atualmente expandidos.
  Set<int> get expandedIndices => Set<int>.unmodifiable(_expandedIndices);

  /// Retorna `true` se o item em [index] estiver expandido no momento.
  bool isExpanded(int index) => _expandedIndices.contains(index);

  /// Alterna o item em [index] entre os estados expandido e recolhido.
  ///
  /// Retorna `true` se o estado do controlador mudou.
  bool toggle(int index) {
    RangeError.checkNotNegative(index, 'index');
    return isExpanded(index) ? collapse(index) : expand(index);
  }

  /// Expande o item em [index], respeitando [max].
  ///
  /// Retorna `true` se o estado do controlador mudou.
  bool expand(int index) {
    RangeError.checkNotNegative(index, 'index');
    if (_expandedIndices.contains(index)) {
      return false;
    }
    if (max == 0) {
      return false;
    }
    if (max != null && _expandedIndices.length >= max!) {
      // Remove o item expandido mais antigo para respeitar max sem impedir trocas.
      _expandedIndices.remove(_expandedIndices.first);
    }
    _expandedIndices.add(index);
    notifyListeners();
    return true;
  }

  /// Recolhe o item em [index], respeitando [min].
  ///
  /// Retorna `true` se o estado do controlador mudou.
  bool collapse(int index) {
    RangeError.checkNotNegative(index, 'index');
    if (!_expandedIndices.contains(index)) {
      return false;
    }
    if (_expandedIndices.length <= min) {
      return false;
    }
    _expandedIndices.remove(index);
    notifyListeners();
    return true;
  }

  /// Recolhe os itens expandidos até atingir [min] (todos os itens quando `min == 0`).
  void collapseAll() {
    if (_expandedIndices.length <= min) {
      return;
    }
    while (_expandedIndices.length > min) {
      _expandedIndices.remove(_expandedIndices.first);
    }
    notifyListeners();
  }
}
