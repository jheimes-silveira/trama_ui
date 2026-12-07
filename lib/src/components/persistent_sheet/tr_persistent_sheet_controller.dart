import 'package:flutter/foundation.dart';

/// Controlador que gerencia a visibilidade aberto/fechado de um
/// [TrPersistentSheet] com semântica idempotente de [open] e [close].
final class TrPersistentSheetController extends ChangeNotifier {
  /// Cria um [TrPersistentSheetController].
  TrPersistentSheetController({bool initialOpen = false})
    : _isOpen = initialOpen;

  bool _isOpen;
  bool _disposed = false;
  VoidCallback? _externalCloseCallback;

  /// Indica se a folha persistente está aberta no momento.
  bool get isOpen => _isOpen;

  /// Indica se este controlador já foi descartado.
  bool get isDisposed => _disposed;

  /// Anexa um callback externo de fechamento (usado por hosts imperativos de
  /// overlay/scaffold). Destinado à coordenação interna com [TrPersistentSheet].
  void attachCloseHook(VoidCallback? callback) {
    if (_disposed) {
      return;
    }
    _externalCloseCallback = callback;
  }

  /// Abre a folha persistente. Não faz nada se já estiver aberta ou descartada.
  void open() {
    if (_disposed || _isOpen) {
      return;
    }
    _isOpen = true;
    notifyListeners();
  }

  /// Atalho para [open].
  void show() => open();

  /// Fecha a folha persistente de forma idempotente.
  ///
  /// Chamar [close] quando já estiver fechada ou após o descarte é uma operação
  /// segura sem efeito e nunca lança [StateError] ou [FlutterError].
  void close() {
    if (_disposed || !_isOpen) {
      return;
    }
    _isOpen = false;
    final externalClose = _externalCloseCallback;
    _externalCloseCallback = null;
    externalClose?.call();
    notifyListeners();
  }

  /// Atalho para [close].
  void hide() => close();

  /// Alterna o estado aberto/fechado da folha persistente.
  void toggle() {
    if (_isOpen) {
      close();
    } else {
      open();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _externalCloseCallback = null;
    super.dispose();
  }
}
