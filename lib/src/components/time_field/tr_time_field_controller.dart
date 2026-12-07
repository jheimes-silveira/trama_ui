import 'package:flutter/foundation.dart';
import 'package:trama_ui/src/components/_internal/tr_local_time.dart';

/// Controlador que gerencia o [TrLocalTime] selecionado de um [TrTimeField].
class TrTimeFieldController extends ValueNotifier<TrLocalTime?> {
  /// Cria um [TrTimeFieldController] com um [initialTime] opcional.
  TrTimeFieldController({TrLocalTime? initialTime}) : super(initialTime);

  /// Atualiza o [time] selecionado.
  void select(TrLocalTime? time) {
    if (value != time) {
      value = time;
    }
  }

  /// Limpa o horário selecionado.
  void clear() => select(null);
}
