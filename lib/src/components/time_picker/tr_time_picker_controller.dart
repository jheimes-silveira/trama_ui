import 'package:flutter/foundation.dart';
import 'package:trama_ui/src/components/_internal/tr_local_time.dart';

/// Controlador que gerencia o [TrLocalTime] selecionado de um [TrTimePicker].
class TrTimePickerController extends ValueNotifier<TrLocalTime> {
  /// Cria um [TrTimePickerController] inicializado com [initialTime]
  /// (o padrão é `00:00`).
  TrTimePickerController({TrLocalTime? initialTime})
    : super(initialTime ?? TrLocalTime(0, 0));

  /// Atualiza o [time] selecionado.
  void setTime(TrLocalTime time) {
    if (value != time) {
      value = time;
    }
  }
}
