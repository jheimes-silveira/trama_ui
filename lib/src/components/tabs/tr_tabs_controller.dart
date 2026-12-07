import 'package:flutter/foundation.dart';

/// Controlador para [TrTabs] que gerencia o índice da aba ativa dentro de `0..length-1`.
class TrTabsController extends ChangeNotifier {
  /// Cria um [TrTabsController].
  TrTabsController({
    required int length,
    int initialIndex = 0,
  }) : assert(length >= 1, 'TrTabsController requires length >= 1.'),
       assert(
         initialIndex >= 0 && initialIndex < length,
         'initialIndex must be within 0..length-1.',
       ),
       _length = length,
       _index = initialIndex;

  int _length;
  int _index;

  /// Número total de abas.
  int get length => _length;

  /// Índice baseado em 0 da aba atualmente ativa.
  int get index => _index;

  /// Seleciona [newIndex] quando estiver dentro dos limites e for diferente de [index].
  /// Retorna `true` quando o índice ativo mudou.
  bool select(int newIndex) {
    if (newIndex < 0 || newIndex >= _length || newIndex == _index) {
      return false;
    }
    _index = newIndex;
    notifyListeners();
    return true;
  }

  /// Atualiza [length] e limita [index] se necessário.
  void updateLength(int newLength) {
    assert(newLength >= 1, 'newLength must be >= 1.');
    if (newLength == _length) {
      return;
    }
    _length = newLength;
    if (_index >= _length) {
      _index = _length - 1;
    }
    notifyListeners();
  }
}
