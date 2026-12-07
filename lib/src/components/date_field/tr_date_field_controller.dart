import 'package:flutter/foundation.dart';
import 'package:trama_ui/src/components/_internal/tr_local_date.dart';

/// Controlador que gerencia a [TrLocalDate] selecionada de um [TrDateField].
class TrDateFieldController extends ValueNotifier<TrLocalDate?> {
  /// Cria um [TrDateFieldController] com uma [initialDate] opcional.
  TrDateFieldController({TrLocalDate? initialDate}) : super(initialDate);

  /// Atualiza a [date] selecionada.
  void select(TrLocalDate? date) {
    if (value != date) {
      value = date;
    }
  }

  /// Limpa a data selecionada.
  void clear() => select(null);
}
