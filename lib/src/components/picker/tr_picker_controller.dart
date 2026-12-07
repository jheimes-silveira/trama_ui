import 'package:flutter/foundation.dart';

/// Controlador que gerencia os índices dos itens selecionados de uma ou mais
/// rodas em [TrPicker].
class TrPickerController extends ValueNotifier<List<int>> {
  /// Cria um [TrPickerController] com [initialIndexes].
  TrPickerController({List<int> initialIndexes = const <int>[0]})
    : assert(
        initialIndexes.isNotEmpty,
        'TrPickerController requires at least one initial index.',
      ),
      super(List<int>.unmodifiable(initialIndexes));

  /// Getter de conveniência que retorna o índice selecionado da primeira roda.
  int get selectedIndex => value.first;

  /// Retorna o índice selecionado para [wheelIndex].
  int indexAt(int wheelIndex) {
    RangeError.checkValidIndex(wheelIndex, value, 'wheelIndex');
    return value[wheelIndex];
  }

  /// Atualiza o índice selecionado de um único [wheelIndex].
  void setIndex(int wheelIndex, int newIndex) {
    RangeError.checkValidIndex(wheelIndex, value, 'wheelIndex');
    if (value[wheelIndex] == newIndex) {
      return;
    }
    final next = List<int>.of(value);
    next[wheelIndex] = newIndex;
    value = List<int>.unmodifiable(next);
  }

  /// Substitui todos os índices das rodas de uma só vez.
  void setIndexes(List<int> newIndexes) {
    assert(
      newIndexes.isNotEmpty,
      'TrPickerController requires at least one index.',
    );
    if (listEquals(value, newIndexes)) {
      return;
    }
    value = List<int>.unmodifiable(newIndexes);
  }
}
