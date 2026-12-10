import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/_internal/tr_local_date.dart';
import 'package:trama_ui/src/components/calendar/tr_calendar_controller.dart';
import 'package:trama_ui/src/components/calendar/tr_calendar_style.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/iconography/iconography.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Página ativa do seletor dentro de [TrCalendar].
enum TrCalendarViewMode {
  /// Grade mensal de dias.
  days,

  /// Grade de 12 meses para troca rápida de mês.
  months,

  /// Grade de 12 anos para troca rápida de ano.
  years,
}

/// Calendário mensal/anual interativo baseado em [TrLocalDate], [TrDateRange] e
/// [TrLocalizations], com suporte a seleção única, múltipla e por intervalo.
class TrCalendar extends StatefulWidget {
  /// Cria um [TrCalendar].
  const TrCalendar({
    this.controller,
    this.style,
    this.initialMonth,
    this.today,
    this.start,
    this.end,
    this.selectableDayPredicate,
    this.onDayPressed,
    this.initialView = TrCalendarViewMode.days,
    this.semanticsLabel,
    super.key,
  });

  /// Controlador externo opcional que gerencia valores únicos, múltiplos ou de intervalo.
  final TrCalendarController<dynamic>? controller;

  /// Sobrescrita opcional de estilização visual.
  final TrCalendarStyle? style;

  /// Âncora de mês inicial opcional quando [controller] não tem mês explícito.
  final TrLocalDate? initialMonth;

  /// Data de referência fixa opcional destacada como hoje (útil para testes determinísticos).
  final TrLocalDate? today;

  /// Data mínima selecionável inclusiva opcional.
  final TrLocalDate? start;

  /// Data máxima selecionável inclusiva opcional.
  final TrLocalDate? end;

  /// Predicado opcional em nível de widget que desabilita dias individuais.
  final TrCalendarDayPredicate? selectableDayPredicate;

  /// Callback opcional invocado quando uma célula de dia selecionável é tocada.
  final ValueChanged<TrLocalDate>? onDayPressed;

  /// Modo de visualização inicial (o padrão é [TrCalendarViewMode.days]).
  final TrCalendarViewMode initialView;

  /// Rótulo acessível opcional para o contêiner do calendário.
  final String? semanticsLabel;

  @override
  State<TrCalendar> createState() => _TrCalendarState();
}

class _TrCalendarState extends State<TrCalendar> {
  TrCalendarController<dynamic>? _internalController;
  late TrCalendarViewMode _viewMode;

  TrCalendarController<dynamic> get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    _viewMode = widget.initialView;
    if (widget.controller == null) {
      _internalController = TrCalendarController.date(
        initialMonth: widget.initialMonth ?? widget.today,
        start: widget.start,
        end: widget.end,
        selectableDayPredicate: widget.selectableDayPredicate,
      );
    } else {
      final anchor = widget.initialMonth ?? widget.today;
      if (anchor != null) {
        widget.controller!.syncInitialMonthIfUnset(anchor);
      }
    }
    _effectiveController.addListener(_handleControllerChanged);
  }

  @override
  void didUpdateWidget(covariant TrCalendar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_handleControllerChanged);

      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
        final anchor = widget.initialMonth ?? widget.today;
        if (anchor != null) {
          widget.controller!.syncInitialMonthIfUnset(anchor);
        }
      } else {
        _internalController ??= TrCalendarController.date(
          initialMonth: widget.initialMonth ?? widget.today,
          start: widget.start,
          end: widget.end,
          selectableDayPredicate: widget.selectableDayPredicate,
        );
      }

      _effectiveController.addListener(_handleControllerChanged);
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_handleControllerChanged);
    _internalController?.dispose();
    _internalController = null;
    super.dispose();
  }

  void _handleControllerChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  bool _isDaySelectable(TrLocalDate date) {
    if (!_effectiveController.isSelectable(date)) {
      return false;
    }
    if (widget.start != null && date < widget.start!) {
      return false;
    }
    if (widget.end != null && date > widget.end!) {
      return false;
    }
    if (widget.selectableDayPredicate != null &&
        !widget.selectableDayPredicate!(date)) {
      return false;
    }
    return true;
  }

  void _handleDayTap(TrLocalDate date) {
    if (!_isDaySelectable(date)) {
      return;
    }
    _effectiveController.select(date);
    widget.onDayPressed?.call(date);
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final l10n = TrLocalizations.of(context);
    final effectiveStyle = widget.style ?? TrCalendarStyle.inherit(theme);
    final displayedMonth = _effectiveController.displayedMonth;
    final effectiveToday = widget.today ?? TrLocalDate.today();

    final content = DecoratedBox(
      decoration: BoxDecoration(
        color: effectiveStyle.backgroundColor,
        borderRadius: effectiveStyle.borderRadius,
        border: effectiveStyle.borderWidth > 0
            ? Border.all(
                color: effectiveStyle.borderColor,
                width: effectiveStyle.borderWidth,
              )
            : null,
      ),
      child: Padding(
        padding: effectiveStyle.padding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            _buildHeader(
              displayedMonth: displayedMonth,
              style: effectiveStyle,
              l10n: l10n,
            ),
            SizedBox(height: effectiveStyle.headerSpacing),
            switch (_viewMode) {
              TrCalendarViewMode.days => _buildDaysGrid(
                displayedMonth: displayedMonth,
                today: effectiveToday,
                style: effectiveStyle,
                l10n: l10n,
              ),
              TrCalendarViewMode.months => _buildMonthsGrid(
                displayedMonth: displayedMonth,
                style: effectiveStyle,
                l10n: l10n,
              ),
              TrCalendarViewMode.years => _buildYearsGrid(
                displayedMonth: displayedMonth,
                style: effectiveStyle,
              ),
            },
          ],
        ),
      ),
    );

    if (widget.semanticsLabel != null) {
      return Semantics(
        container: true,
        label: widget.semanticsLabel,
        child: content,
      );
    }

    return content;
  }

  Widget _buildHeader({
    required TrLocalDate displayedMonth,
    required TrCalendarStyle style,
    required TrLocalizations l10n,
  }) {
    final String titleText;
    final VoidCallback onPrevious;
    final VoidCallback onNext;
    final VoidCallback onTitleTap;
    final String previousLabel;
    final String nextLabel;

    switch (_viewMode) {
      case TrCalendarViewMode.days:
        titleText = l10n.formatMonthYear(
          displayedMonth.year,
          displayedMonth.month,
        );
        onPrevious = _effectiveController.previousMonth;
        onNext = _effectiveController.nextMonth;
        onTitleTap = () =>
            setState(() => _viewMode = TrCalendarViewMode.months);
        previousLabel = l10n.previousMonthLabel;
        nextLabel = l10n.nextMonthLabel;
      case TrCalendarViewMode.months:
        titleText = '${displayedMonth.year}';
        onPrevious = _effectiveController.previousYear;
        onNext = _effectiveController.nextYear;
        onTitleTap = () => setState(() => _viewMode = TrCalendarViewMode.years);
        previousLabel = '${displayedMonth.year - 1}';
        nextLabel = '${displayedMonth.year + 1}';
      case TrCalendarViewMode.years:
        final baseYear = ((displayedMonth.year - 1) ~/ 12) * 12 + 1;
        final endYear = (baseYear + 11).clamp(1, 9999);
        titleText = '$baseYear – $endYear';
        onPrevious = () {
          final target = (displayedMonth.year - 12).clamp(1, 9999);
          _effectiveController.setDisplayedMonth(
            TrLocalDate(target, displayedMonth.month, 1),
          );
        };
        onNext = () {
          final target = (displayedMonth.year + 12).clamp(1, 9999);
          _effectiveController.setDisplayedMonth(
            TrLocalDate(target, displayedMonth.month, 1),
          );
        };
        onTitleTap = () => setState(() => _viewMode = TrCalendarViewMode.days);
        previousLabel = '${(baseYear - 12).clamp(1, 9999)}';
        nextLabel = '${(baseYear + 12).clamp(1, 9999)}';
    }

    return Row(
      children: <Widget>[
        _HeaderNavButton(
          icon: TrIcons.chevronLeft,
          semanticsLabel: previousLabel,
          onPress: onPrevious,
          style: style,
        ),
        Expanded(
          child: Center(
            child: TrTappable(
              onPress: onTitleTap,
              style: style.tappableStyle,
              borderRadius: style.dayBorderRadius,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Flexible(
                      child: Text(
                        titleText,
                        style: style.headerTextStyle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 4),
                    TrIcon(
                      TrIcons.chevronDown,
                      size: 14,
                      color: style.headerIconColor,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        _HeaderNavButton(
          icon: TrIcons.chevronRight,
          semanticsLabel: nextLabel,
          onPress: onNext,
          style: style,
        ),
      ],
    );
  }

  Widget _buildDaysGrid({
    required TrLocalDate displayedMonth,
    required TrLocalDate today,
    required TrCalendarStyle style,
    required TrLocalizations l10n,
  }) {
    final firstWeekday = l10n.firstDayOfWeek; // 1 (Seg) .. 7 (Dom)
    final orderedWeekdays = List<int>.generate(
      7,
      (i) => ((firstWeekday - 1 + i) % 7) + 1,
    );

    final firstOfMonth = displayedMonth.firstDayOfMonth;
    final leadingEmpty = (firstOfMonth.weekday - firstWeekday + 7) % 7;
    final daysInMonth = firstOfMonth.daysInCurrentMonth;
    final totalCells = ((leadingEmpty + daysInMonth + 6) ~/ 7) * 7;
    final rowCount = totalCells ~/ 7;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Row(
          children: <Widget>[
            for (final weekday in orderedWeekdays)
              Expanded(
                child: SizedBox(
                  height: 28,
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        l10n.shortWeekdayName(weekday),
                        style: style.weekdayTextStyle,
                        maxLines: 1,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: style.gridSpacing),
        for (var row = 0; row < rowCount; row++) ...<Widget>[
          Row(
            children: <Widget>[
              for (var col = 0; col < 7; col++)
                Expanded(
                  child: _buildDayCell(
                    cellIndex: row * 7 + col,
                    leadingEmpty: leadingEmpty,
                    daysInMonth: daysInMonth,
                    firstOfMonth: firstOfMonth,
                    today: today,
                    style: style,
                  ),
                ),
            ],
          ),
          if (row < rowCount - 1) SizedBox(height: style.gridSpacing),
        ],
      ],
    );
  }

  Widget _buildDayCell({
    required int cellIndex,
    required int leadingEmpty,
    required int daysInMonth,
    required TrLocalDate firstOfMonth,
    required TrLocalDate today,
    required TrCalendarStyle style,
  }) {
    final dayNumber = cellIndex - leadingEmpty + 1;
    if (dayNumber < 1 || dayNumber > daysInMonth) {
      return SizedBox(height: style.dayExtent);
    }

    final date = TrLocalDate(firstOfMonth.year, firstOfMonth.month, dayNumber);
    final selectable = _isDaySelectable(date);
    final selected = _effectiveController.isSelected(date);
    final inRange = _effectiveController.isInRange(date);
    final isToday = date == today;

    final Color? fillColor = selected
        ? style.selectedDayBackgroundColor
        : (inRange ? style.rangeDayBackgroundColor : null);
    final TextStyle textStyle = !selectable
        ? style.disabledDayTextStyle
        : (selected
              ? style.selectedDayTextStyle
              : (inRange ? style.rangeDayTextStyle : style.dayTextStyle));

    return TrTappable(
      enabled: selectable,
      selected: selected,
      onPress: selectable ? () => _handleDayTap(date) : null,
      style: style.tappableStyle,
      borderRadius: style.dayBorderRadius,
      child: Container(
        height: style.dayExtent,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: style.dayBorderRadius,
          border: isToday && !selected
              ? Border.all(color: style.todayBorderColor, width: 1.5)
              : null,
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text('$dayNumber', style: textStyle, maxLines: 1),
        ),
      ),
    );
  }

  Widget _buildMonthsGrid({
    required TrLocalDate displayedMonth,
    required TrCalendarStyle style,
    required TrLocalizations l10n,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (var row = 0; row < 4; row++) ...<Widget>[
          Row(
            children: <Widget>[
              for (var col = 0; col < 3; col++)
                Expanded(
                  child: _buildMonthCell(
                    month: row * 3 + col + 1,
                    year: displayedMonth.year,
                    isCurrentMonth: displayedMonth.month == row * 3 + col + 1,
                    style: style,
                    l10n: l10n,
                  ),
                ),
            ],
          ),
          if (row < 3) SizedBox(height: style.gridSpacing),
        ],
      ],
    );
  }

  Widget _buildMonthCell({
    required int month,
    required int year,
    required bool isCurrentMonth,
    required TrCalendarStyle style,
    required TrLocalizations l10n,
  }) {
    return TrTappable(
      selected: isCurrentMonth,
      style: style.tappableStyle,
      borderRadius: style.dayBorderRadius,
      onPress: () {
        _effectiveController.setDisplayedMonth(TrLocalDate(year, month, 1));
        setState(() => _viewMode = TrCalendarViewMode.days);
      },
      child: Container(
        height: style.dayExtent,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isCurrentMonth ? style.selectedDayBackgroundColor : null,
          borderRadius: style.dayBorderRadius,
        ),
        child: Text(
          l10n.shortMonthName(month),
          style: isCurrentMonth
              ? style.selectedDayTextStyle
              : style.dayTextStyle,
        ),
      ),
    );
  }

  Widget _buildYearsGrid({
    required TrLocalDate displayedMonth,
    required TrCalendarStyle style,
  }) {
    final baseYear = ((displayedMonth.year - 1) ~/ 12) * 12 + 1;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (var row = 0; row < 4; row++) ...<Widget>[
          Row(
            children: <Widget>[
              for (var col = 0; col < 3; col++)
                Expanded(
                  child: _buildYearCell(
                    year: baseYear + row * 3 + col,
                    displayedMonth: displayedMonth,
                    style: style,
                  ),
                ),
            ],
          ),
          if (row < 3) SizedBox(height: style.gridSpacing),
        ],
      ],
    );
  }

  Widget _buildYearCell({
    required int year,
    required TrLocalDate displayedMonth,
    required TrCalendarStyle style,
  }) {
    if (year < 1 || year > 9999) {
      return SizedBox(height: style.dayExtent);
    }
    final isCurrentYear = displayedMonth.year == year;
    return TrTappable(
      selected: isCurrentYear,
      style: style.tappableStyle,
      borderRadius: style.dayBorderRadius,
      onPress: () {
        _effectiveController.setDisplayedMonth(
          TrLocalDate(year, displayedMonth.month, 1),
        );
        setState(() => _viewMode = TrCalendarViewMode.months);
      },
      child: Container(
        height: style.dayExtent,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isCurrentYear ? style.selectedDayBackgroundColor : null,
          borderRadius: style.dayBorderRadius,
        ),
        child: Text(
          '$year',
          style: isCurrentYear
              ? style.selectedDayTextStyle
              : style.dayTextStyle,
        ),
      ),
    );
  }
}

class _HeaderNavButton extends StatelessWidget {
  const _HeaderNavButton({
    required this.icon,
    required this.semanticsLabel,
    required this.onPress,
    required this.style,
  });

  final TrIconData icon;
  final String semanticsLabel;
  final VoidCallback onPress;
  final TrCalendarStyle style;

  @override
  Widget build(BuildContext context) {
    return TrTappable(
      onPress: onPress,
      semanticsLabel: semanticsLabel,
      style: style.tappableStyle,
      borderRadius: style.dayBorderRadius,
      child: SizedBox(
        width: 36,
        height: 36,
        child: Center(
          child: ExcludeSemantics(
            child: TrIcon(
              icon,
              size: style.headerIconSize,
              color: style.headerIconColor,
            ),
          ),
        ),
      ),
    );
  }
}
