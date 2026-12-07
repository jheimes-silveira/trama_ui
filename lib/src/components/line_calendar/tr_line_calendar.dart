import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/_internal/tr_local_date.dart';
import 'package:trama_ui/src/components/line_calendar/tr_line_calendar_controller.dart';
import 'package:trama_ui/src/components/line_calendar/tr_line_calendar_style.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Faixa de calendário horizontal com carregamento sob demanda sobre
/// [TrLocalDate] construída com [ListView.builder], com suporte à seleção de
/// datas, `selectableDayPredicate` e rótulos localizados de dias da semana via
/// [TrLocalizations].
class TrLineCalendar extends StatefulWidget {
  /// Cria um [TrLineCalendar].
  const TrLineCalendar({
    this.controller,
    this.style,
    this.start,
    this.end,
    this.initialScroll,
    this.today,
    this.selectableDayPredicate,
    this.onDayPressed,
    this.scrollController,
    this.semanticsLabel,
    super.key,
  });

  /// Controlador externo opcional que gerencia o [TrLocalDate] selecionado.
  final TrLineCalendarController? controller;

  /// Sobrescrita opcional de estilo visual.
  final TrLineCalendarStyle? style;

  /// Limite inferior inclusivo opcional de data (padrão: 1 ano antes da âncora).
  final TrLocalDate? start;

  /// Limite superior inclusivo opcional de data (padrão: 1 ano após a âncora).
  final TrLocalDate? end;

  /// Data opcional alinhada inicialmente próxima ao início da faixa horizontal.
  final TrLocalDate? initialScroll;

  /// Data de referência fixa opcional destacada como hoje (para testes determinísticos).
  final TrLocalDate? today;

  /// Predicado opcional em nível de widget que desabilita datas individuais.
  final TrLineCalendarDayPredicate? selectableDayPredicate;

  /// Callback opcional invocado quando um item de data selecionável é tocado.
  final ValueChanged<TrLocalDate>? onDayPressed;

  /// [ScrollController] externo opcional para rolagem horizontal.
  final ScrollController? scrollController;

  /// Rótulo de acessibilidade opcional que descreve a faixa horizontal do calendário.
  final String? semanticsLabel;

  @override
  State<TrLineCalendar> createState() => _TrLineCalendarState();
}

class _TrLineCalendarState extends State<TrLineCalendar> {
  TrLineCalendarController? _internalController;
  ScrollController? _internalScrollController;

  late TrLocalDate _effectiveStart;
  late TrLocalDate _effectiveEnd;
  late int _totalDays;

  TrLineCalendarController get _effectiveController =>
      widget.controller ?? _internalController!;

  ScrollController get _effectiveScrollController =>
      widget.scrollController ?? _internalScrollController!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TrLineCalendarController(
        selectableDayPredicate: widget.selectableDayPredicate,
      );
    }
    _effectiveController.addListener(_handleControllerChanged);
    _recomputeBounds();
    if (widget.scrollController == null) {
      _internalScrollController = ScrollController(
        initialScrollOffset: _computeInitialOffset(
          itemExtent: (widget.style?.itemWidth ?? 52.0) +
              (widget.style?.itemSpacing ?? 8.0),
        ),
      );
    }
  }

  @override
  void didUpdateWidget(covariant TrLineCalendar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_handleControllerChanged);

      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      } else {
        _internalController ??= TrLineCalendarController(
          selectableDayPredicate: widget.selectableDayPredicate,
        );
      }

      _effectiveController.addListener(_handleControllerChanged);
    }

    if (widget.scrollController != oldWidget.scrollController) {
      if (widget.scrollController != null) {
        _internalScrollController?.dispose();
        _internalScrollController = null;
      } else {
        _internalScrollController ??= ScrollController();
      }
    }

    if (widget.start != oldWidget.start ||
        widget.end != oldWidget.end ||
        widget.initialScroll != oldWidget.initialScroll ||
        widget.today != oldWidget.today) {
      _recomputeBounds();
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_handleControllerChanged);
    _internalController?.dispose();
    _internalController = null;
    _internalScrollController?.dispose();
    _internalScrollController = null;
    super.dispose();
  }

  void _recomputeBounds() {
    final anchor =
        widget.initialScroll ??
        widget.controller?.value ??
        widget.today ??
        TrLocalDate.today();

    final start = widget.start ?? anchor.minusDays(365);
    final end = widget.end ?? anchor.plusDays(365);

    if (start > end) {
      throw ArgumentError(
        'TrLineCalendar start ($start) must not be after end ($end).',
      );
    }

    _effectiveStart = start;
    _effectiveEnd = end;
    _totalDays = _effectiveEnd.differenceInDays(_effectiveStart) + 1;
  }

  double _computeInitialOffset({required double itemExtent}) {
    final anchor =
        widget.initialScroll ??
        widget.controller?.value ??
        widget.today ??
        TrLocalDate.today();
    final rawIndex = anchor.differenceInDays(_effectiveStart);
    final clampedIndex = math.max(0, math.min(rawIndex, _totalDays - 1));
    return clampedIndex * itemExtent;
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
    final effectiveStyle = widget.style ?? TrLineCalendarStyle.inherit(theme);
    final effectiveToday = widget.today ?? TrLocalDate.today();
    final itemExtent = effectiveStyle.itemWidth + effectiveStyle.itemSpacing;

    final listView = SizedBox(
      height: effectiveStyle.itemHeight,
      child: ListView.builder(
        controller: _effectiveScrollController,
        scrollDirection: Axis.horizontal,
        padding: effectiveStyle.padding,
        itemCount: _totalDays,
        itemExtent: itemExtent,
        itemBuilder: (context, index) {
          final date = _effectiveStart.plusDays(index);
          return _buildDateItem(
            date: date,
            today: effectiveToday,
            style: effectiveStyle,
            l10n: l10n,
          );
        },
      ),
    );

    if (widget.semanticsLabel != null) {
      return Semantics(
        container: true,
        label: widget.semanticsLabel,
        child: listView,
      );
    }

    return listView;
  }

  Widget _buildDateItem({
    required TrLocalDate date,
    required TrLocalDate today,
    required TrLineCalendarStyle style,
    required TrLocalizations l10n,
  }) {
    final selectable = _isDaySelectable(date);
    final selected = _effectiveController.isSelected(date);
    final isToday = date == today;

    final Color bgColor;
    final Color borderColor;
    final TextStyle weekdayStyle;
    final TextStyle dayStyle;

    if (!selectable) {
      bgColor = style.disabledBackgroundColor;
      borderColor = style.borderColor;
      weekdayStyle = style.disabledWeekdayTextStyle;
      dayStyle = style.disabledDayTextStyle;
    } else if (selected) {
      bgColor = style.selectedBackgroundColor;
      borderColor = style.selectedBorderColor;
      weekdayStyle = style.selectedWeekdayTextStyle;
      dayStyle = style.selectedDayTextStyle;
    } else {
      bgColor = style.itemBackgroundColor;
      borderColor = isToday ? style.todayIndicatorColor : style.borderColor;
      weekdayStyle = style.weekdayTextStyle;
      dayStyle = style.dayTextStyle;
    }

    return Padding(
      padding: EdgeInsetsDirectional.only(end: style.itemSpacing),
      child: TrTappable(
        enabled: selectable,
        selected: selected,
        onPress: selectable ? () => _handleDayTap(date) : null,
        style: style.tappableStyle,
        borderRadius: style.borderRadius,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: style.borderRadius,
            border: style.borderWidth > 0
                ? Border.all(color: borderColor, width: style.borderWidth)
                : null,
          ),
          child: Padding(
            padding: style.itemPadding,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l10n.shortWeekdayName(date.weekday),
                      style: weekdayStyle,
                      maxLines: 1,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '${date.day}',
                      style: dayStyle,
                      maxLines: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
