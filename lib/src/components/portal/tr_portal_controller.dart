import 'package:flutter/foundation.dart';

/// Controlador que gerencia o estado de visibilidade de um [TrPortal].
final class TrPortalController extends ChangeNotifier {
  /// Cria um [TrPortalController].
  TrPortalController({bool initialShowing = false})
    : _isShowing = initialShowing;

  bool _isShowing;
  bool _disposed = false;

  /// Indica se o overlay do portal associado está atualmente visível.
  bool get isShowing => _isShowing;

  /// Exibe o overlay do portal associado. Não faz nada se já estiver visível ou descartado.
  void show() {
    if (_disposed || _isShowing) {
      return;
    }
    _isShowing = true;
    notifyListeners();
  }

  /// Oculta o overlay do portal associado. Não faz nada se já estiver oculto ou descartado.
  void hide() {
    if (_disposed || !_isShowing) {
      return;
    }
    _isShowing = false;
    notifyListeners();
  }

  /// Alterna a visibilidade do overlay do portal associado.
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
