import 'package:flutter/foundation.dart';
import 'package:trama_ui/src/components/_internal/tr_date_range.dart';
import 'package:trama_ui/src/components/_internal/tr_local_date.dart';

/// Predicado que determina se uma [date] do calendário pode ser selecionada.
typedef TrCalendarDayPredicate = bool Function(TrLocalDate date);

/// Controlador base para [TrCalendar] que gerencia o mês visível e a seleção de
/// datas nos modos único, múltiplo e de intervalo.
sealed class TrCalendarController<T> extends ChangeNotifier
    implements ValueListenable<T> {
  TrCalendarController._({
    TrLocalDate? initialMonth,
    this.start,
    this.end,
    this.selectableDayPredicate,
  }) : _hasExplicitInitialMonth = initialMonth != null,
       _displayedMonth = (initialMonth ?? TrLocalDate.today()).firstDayOfMonth {
    if (start != null && end != null && start! > end!) {
      throw ArgumentError(
        'TrCalendarController start ($start) must not be after end ($end).',
      );
    }
  }

  /// Cria um [TrCalendarController] de data única.
  static TrSingleCalendarController date({
    TrLocalDate? initialDate,
    TrLocalDate? initialMonth,
    TrLocalDate? start,
    TrLocalDate? end,
    TrCalendarDayPredicate? selectableDayPredicate,
    bool toggleable = true,
  }) {
    return TrSingleCalendarController(
      initialDate: initialDate,
      initialMonth: initialMonth ?? initialDate,
      start: start,
      end: end,
      selectableDayPredicate: selectableDayPredicate,
      toggleable: toggleable,
    );
  }

  /// Cria um [TrCalendarController] de múltiplas datas.
  static TrMultipleCalendarController dates({
    Set<TrLocalDate> initialDates = const <TrLocalDate>{},
    TrLocalDate? initialMonth,
    TrLocalDate? start,
    TrLocalDate? end,
    TrCalendarDayPredicate? selectableDayPredicate,
  }) {
    return TrMultipleCalendarController(
      initialDates: initialDates,
      initialMonth:
          initialMonth ??
          (initialDates.isNotEmpty ? initialDates.first : null),
      start: start,
      end: end,
      selectableDayPredicate: selectableDayPredicate,
    );
  }

  /// Cria um [TrCalendarController] de intervalo de datas.
  static TrRangeCalendarController range({
    TrDateRange? initialRange,
    TrLocalDate? initialMonth,
    TrLocalDate? start,
    TrLocalDate? end,
    TrCalendarDayPredicate? selectableDayPredicate,
    bool toggleable = true,
  }) {
    return TrRangeCalendarController(
      initialRange: initialRange,
      initialMonth: initialMonth ?? initialRange?.start,
      start: start,
      end: end,
      selectableDayPredicate: selectableDayPredicate,
      toggleable: toggleable,
    );
  }

  /// Data mínima selecionável inclusiva opcional.
  final TrLocalDate? start;

  /// Data máxima selecionável inclusiva opcional.
  final TrLocalDate? end;

  /// Predicado personalizado opcional que desabilita datas individuais ao retornar `false`.
  final TrCalendarDayPredicate? selectableDayPredicate;

  final bool _hasExplicitInitialMonth;
  TrLocalDate _displayedMonth;

  /// Primeiro dia do mês atualmente exibido pelo calendário.
  TrLocalDate get displayedMonth => _displayedMonth;

  /// Aplica [month] como o mês inicial exibido apenas quando nenhum
  /// `initialMonth` ou seleção inicial explícita foi passada ao controlador.
  void syncInitialMonthIfUnset(TrLocalDate month) {
    if (_hasExplicitInitialMonth) return;
    _displayedMonth = month.firstDayOfMonth;
  }

  /// Retorna `true` quando [date] está dentro de [start]..[end] e satisfaz
  /// [selectableDayPredicate].
  bool isSelectable(TrLocalDate date) {
    if (start != null && date < start!) {
      return false;
    }
    if (end != null && date > end!) {
      return false;
    }
    if (selectableDayPredicate != null && !selectableDayPredicate!(date)) {
      return false;
    }
    return true;
  }

  /// Retorna `true` se [date] estiver ativamente selecionada (ou for uma extremidade de intervalo).
  bool isSelected(TrLocalDate date);

  /// Retorna `true` se [date] estiver estritamente dentro de uma seleção de intervalo ativa.
  bool isInRange(TrLocalDate date) => false;

  /// Retorna `true` se [date] for o início de uma seleção de intervalo ativa.
  bool isRangeStart(TrLocalDate date) => false;

  /// Retorna `true` se [date] for o fim de uma seleção de intervalo ativa.
  bool isRangeEnd(TrLocalDate date) => false;

  /// Processa uma seleção de [date] feita pelo usuário, ignorando datas não selecionáveis.
  void select(TrLocalDate date);

  /// Limpa todas as datas selecionadas.
  void clear();

  /// Atualiza [displayedMonth] para o mês que contém [month].
  void setDisplayedMonth(TrLocalDate month) {
    final normalized = month.firstDayOfMonth;
    if (normalized == _displayedMonth) {
      return;
    }
    _displayedMonth = normalized;
    notifyListeners();
  }

  /// Avança [displayedMonth] em um mês dentro dos limites válidos (`1..9999`).
  void nextMonth() {
    if (_displayedMonth.year == 9999 && _displayedMonth.month == 12) {
      return;
    }
    setDisplayedMonth(_displayedMonth.plusMonths(1));
  }

  /// Retrocede [displayedMonth] em um mês dentro dos limites válidos (`1..9999`).
  void previousMonth() {
    if (_displayedMonth.year == 1 && _displayedMonth.month == 1) {
      return;
    }
    setDisplayedMonth(_displayedMonth.minusMonths(1));
  }

  /// Avança [displayedMonth] em um ano dentro dos limites válidos (`1..9999`).
  void nextYear() {
    if (_displayedMonth.year >= 9999) {
      return;
    }
    setDisplayedMonth(_displayedMonth.plusYears(1));
  }

  /// Retrocede [displayedMonth] em um ano dentro dos limites válidos (`1..9999`).
  void previousYear() {
    if (_displayedMonth.year <= 1) {
      return;
    }
    setDisplayedMonth(_displayedMonth.minusYears(1));
  }
}

/// Controlador para seleção de data única em [TrCalendar].
final class TrSingleCalendarController
    extends TrCalendarController<TrLocalDate?> {
  /// Cria um [TrSingleCalendarController].
  TrSingleCalendarController({
    TrLocalDate? initialDate,
    super.initialMonth,
    super.start,
    super.end,
    super.selectableDayPredicate,
    this.toggleable = true,
  }) : _value = initialDate,
       super._();

  /// Se tocar na data atualmente selecionada limpa a seleção.
  final bool toggleable;

  TrLocalDate? _value;

  @override
  TrLocalDate? get value => _value;

  @override
  bool isSelected(TrLocalDate date) => _value == date;

  @override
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

  @override
  void clear() {
    if (_value == null) {
      return;
    }
    _value = null;
    notifyListeners();
  }
}

/// Controlador para seleção de múltiplas datas em [TrCalendar].
final class TrMultipleCalendarController
    extends TrCalendarController<Set<TrLocalDate>> {
  /// Cria um [TrMultipleCalendarController].
  TrMultipleCalendarController({
    Set<TrLocalDate> initialDates = const <TrLocalDate>{},
    super.initialMonth,
    super.start,
    super.end,
    super.selectableDayPredicate,
  }) : _dates = Set<TrLocalDate>.from(initialDates),
       super._();

  final Set<TrLocalDate> _dates;

  @override
  Set<TrLocalDate> get value => Set<TrLocalDate>.unmodifiable(_dates);

  @override
  bool isSelected(TrLocalDate date) => _dates.contains(date);

  @override
  void select(TrLocalDate date) {
    if (!isSelectable(date)) {
      return;
    }
    if (!_dates.remove(date)) {
      _dates.add(date);
    }
    notifyListeners();
  }

  @override
  void clear() {
    if (_dates.isEmpty) {
      return;
    }
    _dates.clear();
    notifyListeners();
  }
}

/// Controlador para seleção de [TrDateRange] inclusivo em [TrCalendar].
final class TrRangeCalendarController
    extends TrCalendarController<TrDateRange?> {
  /// Cria um [TrRangeCalendarController].
  TrRangeCalendarController({
    TrDateRange? initialRange,
    super.initialMonth,
    super.start,
    super.end,
    super.selectableDayPredicate,
    this.toggleable = true,
  }) : _value = initialRange,
       super._();

  /// Se tocar em um intervalo de um único dia limpa para `null`.
  final bool toggleable;

  TrDateRange? _value;

  @override
  TrDateRange? get value => _value;

  @override
  bool isSelected(TrLocalDate date) {
    final range = _value;
    if (range == null) return false;
    return date == range.start || date == range.end;
  }

  @override
  bool isInRange(TrLocalDate date) {
    final range = _value;
    if (range == null) return false;
    return date > range.start && date < range.end;
  }

  @override
  bool isRangeStart(TrLocalDate date) => _value?.start == date;

  @override
  bool isRangeEnd(TrLocalDate date) => _value?.end == date;

  @override
  void select(TrLocalDate date) {
    if (!isSelectable(date)) {
      return;
    }
    final current = _value;
    if (current == null) {
      _value = TrDateRange(date, date);
      notifyListeners();
      return;
    }

    if (current.start == current.end) {
      if (date == current.start) {
        if (!toggleable) {
          return;
        }
        _value = null;
      } else if (date < current.start) {
        _value = TrDateRange(date, current.start);
      } else {
        _value = TrDateRange(current.start, date);
      }
      notifyListeners();
      return;
    }

    // Inicia uma nova seleção a partir de um intervalo já com vários dias.
    _value = TrDateRange(date, date);
    notifyListeners();
  }

  @override
  void clear() {
    if (_value == null) {
      return;
    }
    _value = null;
    notifyListeners();
  }
}
