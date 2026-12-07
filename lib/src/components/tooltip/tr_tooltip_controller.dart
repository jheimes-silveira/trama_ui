import 'package:flutter/foundation.dart';

/// Controlador que gerencia o estado de visibilidade de um [TrTooltip].
class TrTooltipController extends ChangeNotifier {
  /// Cria um [TrTooltipController].
  TrTooltipController({bool initialShowing = false})
    : _isShowing = initialShowing;

  bool _isShowing;
  bool _disposed = false;

  /// Se o tooltip associado está atualmente visível.
  bool get isShowing => _isShowing;

  /// Exibe o tooltip associado. Sem efeito se já estiver visível ou descartado.
  void show() {
    if (_disposed || _isShowing) {
      return;
    }
    _isShowing = true;
    notifyListeners();
  }

  /// Oculta o tooltip associado. Sem efeito se já estiver oculto ou descartado.
  void hide() {
    if (_disposed || !_isShowing) {
      return;
    }
    _isShowing = false;
    notifyListeners();
  }

  /// Alterna a visibilidade do tooltip associado.
  void toggle() {
    if (_isShowing) {
      hide();
    } else {
      show();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
