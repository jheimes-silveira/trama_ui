import 'package:flutter/foundation.dart';
import 'package:trama_ui/src/components/_internal/tr_local_date.dart';

/// Predicado que determina se uma data de [TrLineCalendar] pode ser selecionada.
typedef TrLineCalendarDayPredicate = bool Function(TrLocalDate date);

/// Controlador que gerencia o [TrLocalDate] selecionado para [TrLineCalendar].
class TrLineCalendarController extends ChangeNotifier
    implements ValueListenable<TrLocalDate?> {
  /// Cria um [TrLineCalendarController].
  TrLineCalendarController({
    TrLocalDate? initialDate,
    this.selectableDayPredicate,
    this.toggleable = true,
  }) : _value = initialDate;

  /// Predicado opcional que desabilita datas individuais ao retornar `false`.
  final TrLineCalendarDayPredicate? selectableDayPredicate;

  /// Indica se tocar na data ativa limpa a seleção de volta para `null`.
  final bool toggleable;

  TrLocalDate? _value;

  @override
  TrLocalDate? get value => _value;

  /// Retorna `true` se [date] estiver selecionada no momento.
  bool isSelected(TrLocalDate date) => _value == date;

  /// Retorna `true` se [date] passar por [selectableDayPredicate].
  bool isSelectable(TrLocalDate date) =>
      selectableDayPredicate?.call(date) ?? true;

  /// Seleciona [date] se for selecionável, ignorando datas desabilitadas.
  void select(TrLocalDate date) {
    if (!isSelectable(date)) {
      return;
    }
    if (_value == date) {
      if (!toggleable) {
        return;
      }
      _value = null;
      notifyListeners();
      return;
    }
    _value = date;
    notifyListeners();
  }

  /// Limpa a seleção ativa para `null`.
  void clear() {
    if (_value == null) {
      return;
    }
    _value = null;
    notifyListeners();
  }
}
