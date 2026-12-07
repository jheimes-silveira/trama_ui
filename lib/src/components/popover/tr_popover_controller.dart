import 'package:flutter/foundation.dart';

/// Controlador que gerencia o estado de visibilidade aberto/fechado de um
/// [TrPopover], [TrPopoverMenu] ou [TrContextMenu].
class TrPopoverController extends ChangeNotifier {
  /// Cria um [TrPopoverController].
  TrPopoverController({bool initialShowing = false})
    : _isShowing = initialShowing;

  bool _isShowing;
  bool _disposed = false;

  /// Indica se a sobreposição do popover associado está visível no momento.
  bool get isShowing => _isShowing;

  /// Abre a sobreposição do popover associado. Não faz nada se já estiver aberta ou descartada.
  void show() {
    if (_disposed || _isShowing) {
      return;
    }
    _isShowing = true;
    notifyListeners();
  }

  /// Fecha a sobreposição do popover associado. Não faz nada se já estiver fechada ou descartada.
  void hide() {
    if (_disposed || !_isShowing) {
      return;
    }
    _isShowing = false;
    notifyListeners();
  }

  /// Alterna a visibilidade da sobreposição do popover associado.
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
