import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/scheduler/tr_scheduler_controller.dart';
import 'package:trama_ui/src/components/scheduler/tr_scheduler_event.dart';
import 'package:trama_ui/src/components/scheduler/tr_scheduler_events_controller.dart';
import 'package:trama_ui/src/components/scheduler/tr_scheduler_style.dart';
import 'package:trama_ui/src/components/scheduler/tr_scheduler_theme.dart';
import 'package:trama_ui/src/components/scheduler/tr_scheduler_view_configuration.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';

/// Construtor de bloco de evento personalizado para o [TrScheduler].
typedef TrSchedulerEventWidgetBuilder = Widget Function(
  BuildContext context,
  TrSchedulerEvent event,
  bool isSelected,
);

/// Callback de toque em um horário/dia vazio da grade.
typedef TrSchedulerSlotTapCallback = void Function(DateTime dateTime);

/// Callback disparado ao tocar/mover/redimensionar um evento.
typedef TrSchedulerEventCallback = void Function(TrSchedulerEvent event);

/// Calendário avançado com vistas de Dia, Semana (multi-dia), Mês e Agenda.
///
/// O [TrScheduler] replica o modelo de uso de calendários avançados
/// (controllers separados de eventos e de navegação + configurações de
/// visualização trocáveis), sem depender de pacotes externos — todo o visual
/// deriva de [TrSchedulerTheme]/[TrSchedulerStyle], registrados no tema
/// principal (`TrTheme.light()`/`dark()`).
///
/// Horários são interpretados pelos campos de [DateTime] em UTC: crie eventos
/// e âncoras com `DateTime.utc(...)` para comportamento determinístico.
///
/// ```dart
/// final eventsController = TrSchedulerEventsController(
///   initialEvents: [
///     TrSchedulerEvent(
///       start: DateTime.utc(2026, 6, 15, 9),
///       end: DateTime.utc(2026, 6, 15, 10),
///       title: 'Daily',
///     ),
///   ],
/// );
/// final controller = TrSchedulerController(
///   viewConfiguration: const TrSchedulerWeekViewConfiguration(),
///   initialDate: DateTime.utc(2026, 6, 15),
/// );
///
/// TrScheduler(
///   controller: controller,
///   eventsController: eventsController,
///   onEventTapped: (event) => controller.selectEvent(event),
/// )
/// ```
class TrScheduler extends StatefulWidget {
  /// Cria um [TrScheduler].
  const TrScheduler({
    required this.controller,
    required this.eventsController,
    this.style,
    this.theme,
    this.eventBuilder,
    this.onEventTapped,
    this.onEventRescheduled,
    this.onEventResized,
    this.onSlotTapped,
    this.allowReorder = true,
    this.scrollController,
    this.semanticsLabel,
    super.key,
  });

  /// Controlador de navegação/visualização/seleção.
  final TrSchedulerController controller;

  /// Controlador de eventos exibidos.
  final TrSchedulerEventsController<TrSchedulerEvent> eventsController;

  /// Sobrescrita pontual de estilo (prioridade sobre [theme]).
  final TrSchedulerStyle? style;

  /// Sobrescrita do tema do scheduler (prioridade sobre a extensão do tema).
  final TrSchedulerTheme? theme;

  /// Construtor opcional de bloco de evento (grade horária e agenda).
  /// Na vista mensal, mini-blocos padrão são sempre usados.
  final TrSchedulerEventWidgetBuilder? eventBuilder;

  /// Chamado ao tocar em um evento.
  final TrSchedulerEventCallback? onEventTapped;

  /// Chamado após arrastar (mover) um evento para outro horário/dia.
  final TrSchedulerEventCallback? onEventRescheduled;

  /// Chamado após redimensionar um evento pelas bordas.
  final TrSchedulerEventCallback? onEventResized;

  /// Chamado ao tocar em um horário/dia vazio (ex.: criar novo evento).
  final TrSchedulerSlotTapCallback? onSlotTapped;

  /// Se `false`, desabilita arrastar e redimensionar.
  final bool allowReorder;

  /// [ScrollController] externo opcional da grade horária/agenda.
  final ScrollController? scrollController;

  /// Rótulo acessível do contêiner do scheduler.
  final String? semanticsLabel;

  @override
  State<TrScheduler> createState() => _TrSchedulerState();
}

class _TrSchedulerState extends State<TrScheduler> {
  ScrollController? _internalScrollController;

  ScrollController get _scrollController =>
      widget.scrollController ?? _internalScrollController!;

  TrSchedulerController get _controller => widget.controller;
  TrSchedulerEventsController<TrSchedulerEvent> get _eventsController =>
      widget.eventsController;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_rebuild);
    _eventsController.addListener(_rebuild);
    if (widget.scrollController == null) {
      _internalScrollController = ScrollController();
    }
  }

  @override
  void didUpdateWidget(covariant TrScheduler oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_rebuild);
      widget.controller.addListener(_rebuild);
    }
    if (oldWidget.eventsController != widget.eventsController) {
      oldWidget.eventsController.removeListener(_rebuild);
      widget.eventsController.addListener(_rebuild);
    }
    if (oldWidget.scrollController != widget.scrollController) {
      if (widget.scrollController != null) {
        _internalScrollController?.dispose();
        _internalScrollController = null;
      } else {
        _internalScrollController ??= ScrollController();
      }
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_rebuild);
    _eventsController.removeListener(_rebuild);
    _internalScrollController?.dispose();
    super.dispose();
  }

  void _rebuild() {
    if (mounted) setState(() {});
  }

  TrSchedulerStyle _resolveStyle(BuildContext context) {
    if (widget.style != null) return widget.style!;
    if (widget.theme != null) return widget.theme!.style;
    return TrSchedulerTheme.of(context).style;
  }

  List<DateTime> _daysInRange(DateTime start, DateTime end) {
    final days = <DateTime>[];
    var current = TrSchedulerViewConfiguration.startOfDay(start);
    final last = TrSchedulerViewConfiguration.startOfDay(end);
    while (!current.isAfter(last)) {
      days.add(current);
      current = current.add(const Duration(days: 1));
    }
    return days;
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  String _shortWeekday(BuildContext context, DateTime day) {
    final short = TrLocalizations.of(context).shortWeekdays;
    return short[(day.weekday - 1) % 7];
  }

  String _formatHour(int hour) => '${hour.toString().padLeft(2, '0')}:00';

  String _formatTime(DateTime time) =>
      '${time.hour.toString().padLeft(2, '0')}:'
      '${time.minute.toString().padLeft(2, '0')}';

  void _handleEventTap(TrSchedulerEvent event) {
    _controller.selectEvent(event);
    widget.onEventTapped?.call(event);
  }

  void _commitReschedule(TrSchedulerEvent event, DateTime start, DateTime end) {
    final updated = _eventsController.rescheduleEvent(event.id, start, end);
    if (updated == null) return;
    widget.onEventRescheduled?.call(updated);
  }

  void _commitResize(TrSchedulerEvent event, DateTime start, DateTime end) {
    final updated = _eventsController.rescheduleEvent(event.id, start, end);
    if (updated == null) return;
    widget.onEventResized?.call(updated);
  }

  @override
  Widget build(BuildContext context) {
    final style = _resolveStyle(context);
    final config = _controller.viewConfiguration;

    final body = switch (config.viewType) {
      TrSchedulerViewType.month => _buildMonthView(context, style, config),
      TrSchedulerViewType.schedule => _buildScheduleView(
        context,
        style,
        config,
      ),
      TrSchedulerViewType.day || TrSchedulerViewType.multiDay =>
        _buildMultiDayView(context, style, config),
    };

    return Semantics(
      container: true,
      label: widget.semanticsLabel ?? 'Agenda',
      child: Container(
        color: style.backgroundColor,
        child: Column(
          children: <Widget>[
            Expanded(child: body),
            if (_controller.openDayOverlayDate != null &&
                config.viewType == TrSchedulerViewType.month)
              _buildDayOverlay(context, style),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Vista mensal
  // ---------------------------------------------------------------------------

  Widget _buildMonthView(
    BuildContext context,
    TrSchedulerStyle style,
    TrSchedulerViewConfiguration config,
  ) {
    final range = _controller.visibleRange;
    // visibleRange.end é exclusivo: último dia = end - 1 dia.
    final days = _daysInRange(
      range.start,
      range.end.subtract(const Duration(days: 1)),
    );
    final weeks = <List<DateTime>>[];
    for (var i = 0; i < days.length; i += 7) {
      weeks.add(days.sublist(i, math.min(i + 7, days.length)));
    }
    final today = _controller.today;

    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            for (var i = 0; i < 7; i++)
              Expanded(
                child: Center(
                  child: Text(
                    _shortWeekday(context, range.start.add(Duration(days: i))),
                    style: style.weekdayTextStyle,
                  ),
                ),
              ),
          ],
        ),
        Expanded(
          child: Column(
            children: <Widget>[
              for (final week in weeks)
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      for (final day in week)
                        Expanded(
                          child: _buildMonthCell(context, style, day, today),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMonthCell(
    BuildContext context,
    TrSchedulerStyle style,
    DateTime day,
    DateTime today,
  ) {
    final isToday = _isSameDay(day, today);
    final isCurrentMonth = day.month == _controller.anchorDate.month;
    final dayEvents = _eventsController.eventsOnDay(day);
    final visible = dayEvents.take(3).toList();

    return GestureDetector(
      onTap: () {
        _controller.showDayOverlay(day);
        widget.onSlotTapped?.call(day);
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            right: BorderSide(
              color: style.gridLineColor,
              width: style.borderWidth,
            ),
            bottom: BorderSide(
              color: style.gridLineColor,
              width: style.borderWidth,
            ),
          ),
        ),
        padding: const EdgeInsets.all(4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Flexible: células baixas (muitos dias em pouca altura) ou
            // textScaler maior degradam com clip/ellipsis, nunca overflow.
            Flexible(
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isToday ? style.todayIndicatorColor : null,
                ),
                child: Text(
                  '${day.day}',
                  maxLines: 1,
                  style: isToday
                      ? style.todayDayNumberTextStyle
                      : style.dayNumberTextStyle.copyWith(
                          color: isCurrentMonth
                              ? style.dayNumberTextStyle.color
                              : style.gridLineColor,
                        ),
                ),
              ),
            ),
            for (final event in visible)
              Flexible(
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 2),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: event.color ?? style.eventBackgroundColor,
                    borderRadius: style.eventBorderRadius,
                  ),
                  child: Text(
                    event.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: style.monthCellTextStyle,
                  ),
                ),
              ),
            if (dayEvents.length > 3)
              Flexible(
                child: Text(
                  '+${dayEvents.length - 3} mais',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style.monthCellTextStyle,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayOverlay(BuildContext context, TrSchedulerStyle style) {
    final day = _controller.openDayOverlayDate!;
    final dayEvents = _eventsController.eventsOnDay(day);
    return Container(
      constraints: const BoxConstraints(maxHeight: 180),
      decoration: BoxDecoration(
        color: style.headerBackgroundColor,
        border: Border(
          top: BorderSide(color: style.gridLineColor, width: style.borderWidth),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '${day.day.toString().padLeft(2, '0')}/'
                  '${day.month.toString().padLeft(2, '0')}/${day.year}',
                  style: style.dayNumberTextStyle,
                ),
              ),
              GestureDetector(
                onTap: _controller.hideDayOverlay,
                child: const Text('Fechar'),
              ),
            ],
          ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              children: <Widget>[
                for (final event in dayEvents)
                  GestureDetector(
                    onTap: () => _handleEventTap(event),
                    child: Container(
                      width: double.infinity,
                      padding: style.eventPadding,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: event.color ?? style.eventBackgroundColor,
                        borderRadius: style.eventBorderRadius,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(event.title, style: style.eventTitleTextStyle),
                          Text(
                            '${_formatTime(event.start)} – ${_formatTime(event.end)}',
                            style: style.eventTimeTextStyle,
                          ),
                        ],
                      ),
                    ),
                  ),
                if (dayEvents.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      'Sem eventos neste dia.',
                      style: style.eventTimeTextStyle,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Vista multi-dia / dia (grade horária)
  // ---------------------------------------------------------------------------

  ({double hourHeight, int startHour, int endHour}) _timelineSettings(
    TrSchedulerViewConfiguration config,
  ) {
    return switch (config) {
      TrSchedulerDayViewConfiguration c => (
        hourHeight: c.hourHeight,
        startHour: c.startHour,
        endHour: c.endHour,
      ),
      TrSchedulerMultiDayViewConfiguration c => (
        hourHeight: c.hourHeight,
        startHour: c.startHour,
        endHour: c.endHour,
      ),
      _ => (hourHeight: 56.0, startHour: 0, endHour: 24),
    };
  }

  Widget _buildMultiDayView(
    BuildContext context,
    TrSchedulerStyle style,
    TrSchedulerViewConfiguration config,
  ) {
    final range = _controller.visibleRange;
    final days = _daysInRange(
      range.start,
      range.end.subtract(const Duration(days: 1)),
    );
    final timeline = _timelineSettings(config);
    final totalHeight =
        (timeline.endHour - timeline.startHour) * timeline.hourHeight;
    final today = _controller.today;
    final hasAllDay = days.any(
      (day) => _eventsController
          .eventsOnDay(day)
          .any(
            (e) =>
                e.isAllDay ||
                e.spansDay(day) &&
                    e.duration >= const Duration(days: 1) &&
                    e.endsAtMidnight,
          ),
    );

    return Column(
      children: <Widget>[
        // Cabeçalho de dias.
        Row(
          children: <Widget>[
            SizedBox(width: style.timeGutterWidth),
            for (final day in days)
              Expanded(child: _buildDayHeader(context, style, day, today)),
          ],
        ),
        // Faixa de dia inteiro.
        if (hasAllDay)
          Container(
            color: style.allDayBackgroundColor,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(
                  width: style.timeGutterWidth,
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Text('Dia todo', style: style.allDayTextStyle),
                  ),
                ),
                for (final day in days)
                  Expanded(
                    child: Column(
                      children: <Widget>[
                        for (final event
                            in _eventsController
                                .eventsOnDay(day)
                                .where(
                                  (e) =>
                                      e.isAllDay ||
                                      (e.duration >= const Duration(days: 1) &&
                                          e.endsAtMidnight),
                                ))
                          GestureDetector(
                            onTap: () => _handleEventTap(event),
                            child: Container(
                              width: double.infinity,
                              margin: const EdgeInsets.all(2),
                              padding: style.eventPadding,
                              decoration: BoxDecoration(
                                color:
                                    event.color ?? style.eventBackgroundColor,
                                borderRadius: style.eventBorderRadius,
                              ),
                              child: Text(
                                event.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: style.allDayTextStyle,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        // Grade horária rolável.
        Expanded(
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(
                  width: style.timeGutterWidth,
                  height: totalHeight,
                  child: Stack(
                    children: <Widget>[
                      for (
                        var hour = timeline.startHour;
                        hour <= timeline.endHour;
                        hour++
                      )
                        Positioned(
                          top:
                              (hour - timeline.startHour) *
                                  timeline.hourHeight -
                              8,
                          right: 6,
                          child: Text(
                            _formatHour(hour),
                            style: style.hourTextStyle,
                          ),
                        ),
                    ],
                  ),
                ),
                for (final day in days)
                  Expanded(
                    child: _buildDayTimeline(
                      context,
                      style,
                      day,
                      timeline,
                      totalHeight,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDayHeader(
    BuildContext context,
    TrSchedulerStyle style,
    DateTime day,
    DateTime today,
  ) {
    final isToday = _isSameDay(day, today);
    return SizedBox(
      height: style.headerHeight,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          // Flexible: cabeçalho customizado baixo ou textScaler maior não
          // podem gerar overflow do RenderFlex.
          Flexible(
            child: Text(
              _shortWeekday(context, day),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style.weekdayTextStyle,
            ),
          ),
          const SizedBox(height: 2),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isToday ? style.todayIndicatorColor : null,
              ),
              child: Text(
                '${day.day}',
                maxLines: 1,
                style: isToday
                    ? style.todayDayNumberTextStyle
                    : style.dayNumberTextStyle,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDayTimeline(
    BuildContext context,
    TrSchedulerStyle style,
    DateTime day,
    ({double hourHeight, int startHour, int endHour}) timeline,
    double totalHeight,
  ) {
    final dayStart = DateTime.utc(
      day.year,
      day.month,
      day.day,
      timeline.startHour,
    );
    final dayEnd = DateTime.utc(day.year, day.month, day.day, timeline.endHour);
    final timedEvents =
        _eventsController
            .eventsOnDay(day)
            .where(
              (e) =>
                  !e.isAllDay &&
                  !(e.duration >= const Duration(days: 1) &&
                      e.endsAtMidnight) &&
                  e.overlaps(dayStart, dayEnd),
            )
            .toList()
          ..sort((a, b) => a.start.compareTo(b.start));

    final layout = _layoutDayEvents(timedEvents, dayStart, dayEnd);
    final now = DateTime.now().toUtc();
    final showNow =
        _isSameDay(day, now) && now.isAfter(dayStart) && now.isBefore(dayEnd);
    final nowTop =
        ((now.hour * 60 + now.minute) - timeline.startHour * 60) /
        60 *
        timeline.hourHeight;

    final Widget innerColumn = LayoutBuilder(
      builder: (context, constraints) {
        final columnWidth = constraints.maxWidth;
        return GestureDetector(
          onTapUp: (details) {
            final minutes =
                timeline.startHour * 60 +
                (details.localPosition.dy / timeline.hourHeight * 60).round();
            final snapped = (minutes / 15).round() * 15;
            final slot = DateTime.utc(
              day.year,
              day.month,
              day.day,
            ).add(Duration(minutes: snapped));
            widget.onSlotTapped?.call(slot);
          },
          child: Stack(
            children: <Widget>[
              // Fundo + linhas de hora.
              Positioned.fill(child: Container(color: style.backgroundColor)),
              for (
                var hour = timeline.startHour;
                hour < timeline.endHour;
                hour++
              )
                Positioned(
                  top: (hour - timeline.startHour) * timeline.hourHeight,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: style.borderWidth,
                    color: style.gridLineColor,
                  ),
                ),
              for (final entry in layout)
                _buildTimedEvent(
                  context,
                  style,
                  entry.event,
                  entry,
                  columnWidth,
                  timeline,
                ),
              if (showNow)
                Positioned(
                  top: nowTop,
                  left: 0,
                  right: 0,
                  child: Container(height: 2, color: style.timeIndicatorColor),
                ),
            ],
          ),
        );
      },
    );

    Widget dayColumn = innerColumn;
    if (widget.allowReorder) {
      dayColumn = DragTarget<TrSchedulerEvent>(
        onWillAcceptWithDetails: (details) => details.data.interaction.canMove,
        onAcceptWithDetails: (details) {
          final event = details.data;
          final deltaDays = day.difference(event.firstDay).inDays;
          final newStart = event.start.add(Duration(days: deltaDays));
          final newEnd = event.end.add(Duration(days: deltaDays));
          _commitReschedule(event, newStart, newEnd);
        },
        builder: (context, candidate, rejected) => innerColumn,
      );
    }

    return SizedBox(height: totalHeight, child: dayColumn);
  }

  /// Layout em colunas para eventos sobrepostos do mesmo dia.
  List<
    ({
      TrSchedulerEvent event,
      int column,
      int columns,
      double top,
      double height,
    })
  >
  _layoutDayEvents(
    List<TrSchedulerEvent> events,
    DateTime dayStart,
    DateTime dayEnd,
  ) {
    // Agrupa clusters de sobreposição e atribui colunas gulosa.
    final result =
        <
          ({
            TrSchedulerEvent event,
            int column,
            int columns,
            double top,
            double height,
          })
        >[];
    final hourHeight = _timelineSettings(_controller.viewConfiguration)
        .hourHeight;
    final startHour = _timelineSettings(_controller.viewConfiguration)
        .startHour;

    double topFor(DateTime start) =>
        ((start.hour * 60 + start.minute) - startHour * 60) / 60 * hourHeight;
    double heightFor(DateTime start, DateTime end) {
      final minutes = end.difference(start).inMinutes;
      return math.max(20.0, minutes / 60 * hourHeight);
    }

    var cluster = <TrSchedulerEvent>[];
    DateTime? clusterEnd;

    void flush() {
      if (cluster.isEmpty) return;
      final columnEnds = <DateTime>[];
      final assignments = <String, int>{};
      for (final event in cluster) {
        final clippedStart = event.start.isBefore(dayStart)
            ? dayStart
            : event.start;
        var placed = false;
        for (var col = 0; col < columnEnds.length; col++) {
          if (!clippedStart.isBefore(columnEnds[col])) {
            assignments[event.id] = col;
            columnEnds[col] = event.end.isAfter(dayEnd) ? dayEnd : event.end;
            placed = true;
            break;
          }
        }
        if (!placed) {
          assignments[event.id] = columnEnds.length;
          columnEnds.add(event.end.isAfter(dayEnd) ? dayEnd : event.end);
        }
      }
      final columns = columnEnds.length;
      for (final event in cluster) {
        final clippedStart = event.start.isBefore(dayStart)
            ? dayStart
            : event.start;
        final clippedEnd = event.end.isAfter(dayEnd) ? dayEnd : event.end;
        result.add((
          event: event,
          column: assignments[event.id] ?? 0,
          columns: columns,
          top: topFor(clippedStart),
          height: heightFor(clippedStart, clippedEnd),
        ));
      }
      cluster = [];
      clusterEnd = null;
    }

    for (final event in events) {
      if (clusterEnd != null && !event.start.isBefore(clusterEnd!)) {
        flush();
      }
      cluster.add(event);
      final end = event.end.isAfter(dayEnd) ? dayEnd : event.end;
      if (clusterEnd == null || end.isAfter(clusterEnd!)) clusterEnd = end;
    }
    flush();
    return result;
  }

  Widget _buildTimedEvent(
    BuildContext context,
    TrSchedulerStyle style,
    TrSchedulerEvent event,
    ({
      TrSchedulerEvent event,
      int column,
      int columns,
      double top,
      double height,
    })
    placement,
    double columnWidth,
    ({double hourHeight, int startHour, int endHour}) timeline,
  ) {
    final isSelected = _controller.selectedEvent?.id == event.id;
    final width = columnWidth / placement.columns;
    final left = width * placement.column;

    Widget tile;
    if (widget.eventBuilder != null) {
      tile = widget.eventBuilder!(context, event, isSelected);
    } else {
      tile = Semantics(
        button: true,
        label:
            '${event.title}, '
            '${_formatTime(event.start)} às ${_formatTime(event.end)}',
        child: Container(
          padding: style.eventPadding,
          decoration: BoxDecoration(
            color: event.color ?? style.eventBackgroundColor,
            borderRadius: style.eventBorderRadius,
            border: Border.all(
              color: isSelected
                  ? style.eventSelectedBorderColor
                  : style.gridLineColor,
              width: isSelected ? 2 : style.borderWidth,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              // Flexible evita overflow do RenderFlex quando o bloco é
              // baixo (ex.: evento de 1h numa grade com hourHeight 48) ou
              // quando o textScaler amplia as fontes.
              Flexible(
                child: Text(
                  event.title,
                  maxLines: placement.height >= 72 ? 2 : 1,
                  overflow: TextOverflow.ellipsis,
                  style: style.eventTitleTextStyle,
                ),
              ),
              if (placement.height >= 56)
                Flexible(
                  child: Text(
                    '${_formatTime(event.start)} – ${_formatTime(event.end)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: style.eventTimeTextStyle,
                  ),
                ),
            ],
          ),
        ),
      );
    }

    // O Positioned precisa ser ancestral direto do Stack: o arraste
    // (LongPressDraggable) envolve o conteúdo, nunca o Positioned.
    Widget content = GestureDetector(
      onTap: () => _handleEventTap(event),
      child: tile,
    );

    // Redimensionar pela borda inferior.
    if (widget.allowReorder && event.interaction.canResize) {
      content = Stack(
        children: <Widget>[
          GestureDetector(
            onTap: () => _handleEventTap(event),
            child: SizedBox.expand(child: tile),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 14,
            child: GestureDetector(
              onVerticalDragEnd: (details) {},
              onVerticalDragUpdate: (_) {},
              onPanEnd: (_) {},
              onPanUpdate: (details) {
                final snappedMinutes =
                    (details.delta.dy / timeline.hourHeight * 60 / 15).round() *
                    15;
                if (snappedMinutes == 0) return;
                final newEnd = event.end.add(Duration(minutes: snappedMinutes));
                if (newEnd.isAfter(event.start)) {
                  _commitResize(event, event.start, newEnd);
                }
              },
              child: const SizedBox.expand(),
            ),
          ),
        ],
      );
    }

    // Arrastar para mover (long-press) envolve o conteúdo; o Positioned
    // (ancestral do Stack) é aplicado por último.
    if (widget.allowReorder && event.interaction.canMove) {
      content = LongPressDraggable<TrSchedulerEvent>(
        data: event,
        feedback: SizedBox(
          width: math.max(120.0, width),
          child: Opacity(opacity: 0.85, child: tile),
        ),
        childWhenDragging: Opacity(opacity: 0.35, child: content),
        child: content,
      );
    }

    return Positioned(
      top: placement.top,
      left: left + 1,
      width: math.max(24.0, width - 2),
      height: placement.height,
      child: content,
    );
  }

  // ---------------------------------------------------------------------------
  // Vista agenda (schedule)
  // ---------------------------------------------------------------------------

  Widget _buildScheduleView(
    BuildContext context,
    TrSchedulerStyle style,
    TrSchedulerViewConfiguration config,
  ) {
    final range = _controller.visibleRange;
    final days = _daysInRange(
      range.start,
      range.end.subtract(const Duration(days: 1)),
    );
    final l10n = TrLocalizations.of(context);

    return ListView.builder(
      controller: _scrollController,
      itemCount: days.length,
      itemBuilder: (context, index) {
        final day = days[index];
        final dayEvents = _eventsController.eventsOnDay(day)
          ..sort((a, b) => a.start.compareTo(b.start));
        final weekdayName = l10n.weekdays[(day.weekday - 1) % 7];
        final monthName = l10n.shortMonths[day.month - 1];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 16, 12, 6),
              child: Text(
                '$weekdayName, ${day.day} de $monthName',
                style: style.dayNumberTextStyle,
              ),
            ),
            if (dayEvents.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                child: Text('Sem eventos', style: style.eventTimeTextStyle),
              )
            else
              for (final event in dayEvents)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 3,
                  ),
                  child: _buildScheduleTile(context, style, event),
                ),
            Container(
              height: style.borderWidth,
              margin: const EdgeInsets.symmetric(horizontal: 12),
              color: style.gridLineColor,
            ),
          ],
        );
      },
    );
  }

  Widget _buildScheduleTile(
    BuildContext context,
    TrSchedulerStyle style,
    TrSchedulerEvent event,
  ) {
    final isSelected = _controller.selectedEvent?.id == event.id;
    if (widget.eventBuilder != null) {
      return GestureDetector(
        onTap: () => _handleEventTap(event),
        child: widget.eventBuilder!(context, event, isSelected),
      );
    }
    final timeLabel = event.isAllDay
        ? 'Dia todo'
        : '${_formatTime(event.start)} – ${_formatTime(event.end)}';
    return Semantics(
      button: true,
      label: '${event.title}, $timeLabel',
      child: GestureDetector(
        onTap: () => _handleEventTap(event),
        child: Container(
          width: double.infinity,
          padding: style.eventPadding,
          decoration: BoxDecoration(
            color: event.color ?? style.eventBackgroundColor,
            borderRadius: style.eventBorderRadius,
            border: Border.all(
              color: isSelected
                  ? style.eventSelectedBorderColor
                  : style.gridLineColor,
              width: isSelected ? 2 : style.borderWidth,
            ),
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  event.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style.eventTitleTextStyle,
                ),
              ),
              Text(timeLabel, style: style.eventTimeTextStyle),
            ],
          ),
        ),
      ),
    );
  }
}
