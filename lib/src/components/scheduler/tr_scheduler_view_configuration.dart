/// Tipo de visualização suportado pelo `TrScheduler`.
enum TrSchedulerViewType {
  /// Um único dia, com grade horária vertical.
  day,

  /// Vários dias lado a lado (semana), com grade horária vertical.
  multiDay,

  /// Grade mensal com mini-blocos de eventos.
  month,

  /// Lista contínua de eventos agrupada por dia.
  schedule,
}

/// Configuração imutável de uma visualização do `TrScheduler`.
///
/// Trocar [TrSchedulerController.viewConfiguration] alterna a visualização
/// mantendo a data âncora. Cada subtipo define [visibleRange] (intervalo
/// visível a partir da âncora) e [pageStep] (avanço de página).
sealed class TrSchedulerViewConfiguration {
  /// Cria uma configuração base.
  const TrSchedulerViewConfiguration({
    this.name = '',
    this.firstDayOfWeek = DateTime.monday,
  });

  /// Nome lógico da configuração (útil ao alternar entre vistas nomeadas).
  final String name;

  /// Primeiro dia da semana (`DateTime.monday` .. `DateTime.sunday`).
  final int firstDayOfWeek;

  /// Tipo desta visualização.
  TrSchedulerViewType get viewType;

  /// Intervalo visível `[start, end)` para a data [anchor] (meia-noite UTC).
  ({DateTime start, DateTime end}) visibleRange(DateTime anchor);

  /// Passo aplicado ao avançar/retroceder uma página a partir de [anchor].
  DateTime pageStep(DateTime anchor, int direction);

  /// Início (meia-noite UTC) da semana de [date] segundo [firstDayOfWeek].
  static DateTime startOfWeek(DateTime date, int firstDayOfWeek) {
    final day = DateTime.utc(date.year, date.month, date.day);
    final offset = (day.weekday - firstDayOfWeek + 7) % 7;
    return day.subtract(Duration(days: offset));
  }

  /// Início (meia-noite UTC) da semana que contém [date].
  DateTime weekStart(DateTime date) => startOfWeek(date, firstDayOfWeek);

  /// Dia da semana de [date] normalizado para segunda..domingo UTC.
  static DateTime startOfDay(DateTime date) =>
      DateTime.utc(date.year, date.month, date.day);
}

/// Configuração da vista de um único dia.
final class TrSchedulerDayViewConfiguration
    extends TrSchedulerViewConfiguration {
  /// Cria a configuração de dia único.
  const TrSchedulerDayViewConfiguration({
    super.name = 'Day',
    super.firstDayOfWeek = DateTime.monday,
    this.hourHeight = 56.0,
    this.startHour = 0,
    this.endHour = 24,
  }) : assert(hourHeight > 0, 'hourHeight must be strictly positive'),
       assert(startHour >= 0 && startHour < 24, 'startHour must be in 0..23'),
       assert(
         endHour > startHour && endHour <= 24,
         'endHour must be after startHour and at most 24',
       );

  /// Altura em pixels lógicos de cada hora na grade vertical.
  final double hourHeight;

  /// Primeira hora exibida na grade (0..23).
  final int startHour;

  /// Última hora exibida (exclusiva, 1..24).
  final int endHour;

  @override
  TrSchedulerViewType get viewType => TrSchedulerViewType.day;

  @override
  ({DateTime start, DateTime end}) visibleRange(DateTime anchor) {
    final start = TrSchedulerViewConfiguration.startOfDay(anchor);
    return (start: start, end: start.add(const Duration(days: 1)));
  }

  @override
  DateTime pageStep(DateTime anchor, int direction) {
    return TrSchedulerViewConfiguration.startOfDay(anchor)
        .add(Duration(days: direction));
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrSchedulerDayViewConfiguration &&
          other.name == name &&
          other.firstDayOfWeek == firstDayOfWeek &&
          other.hourHeight == hourHeight &&
          other.startHour == startHour &&
          other.endHour == endHour);

  @override
  int get hashCode =>
      Object.hash(name, firstDayOfWeek, hourHeight, startHour, endHour);
}

/// Configuração da vista multi-dia (semana) com grade horária vertical.
final class TrSchedulerMultiDayViewConfiguration
    extends TrSchedulerViewConfiguration {
  /// Cria a configuração multi-dia.
  const TrSchedulerMultiDayViewConfiguration({
    super.name = 'Week',
    super.firstDayOfWeek = DateTime.monday,
    this.numberOfDays = 7,
    this.hourHeight = 56.0,
    this.startHour = 0,
    this.endHour = 24,
  }) : assert(numberOfDays >= 1, 'numberOfDays must be at least 1'),
       assert(hourHeight > 0, 'hourHeight must be strictly positive'),
       assert(startHour >= 0 && startHour < 24, 'startHour must be in 0..23'),
       assert(
         endHour > startHour && endHour <= 24,
         'endHour must be after startHour and at most 24',
       );

  /// Quantidade de dias lado a lado (padrão: 7, semana completa).
  final int numberOfDays;

  /// Altura em pixels lógicos de cada hora na grade vertical.
  final double hourHeight;

  /// Primeira hora exibida na grade (0..23).
  final int startHour;

  /// Última hora exibida (exclusiva, 1..24).
  final int endHour;

  @override
  TrSchedulerViewType get viewType => TrSchedulerViewType.multiDay;

  @override
  ({DateTime start, DateTime end}) visibleRange(DateTime anchor) {
    final start = TrSchedulerViewConfiguration.startOfWeek(
      anchor,
      firstDayOfWeek,
    );
    return (start: start, end: start.add(Duration(days: numberOfDays)));
  }

  @override
  DateTime pageStep(DateTime anchor, int direction) {
    return TrSchedulerViewConfiguration.startOfWeek(
      anchor,
      firstDayOfWeek,
    ).add(Duration(days: numberOfDays * direction));
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrSchedulerMultiDayViewConfiguration &&
          other.name == name &&
          other.firstDayOfWeek == firstDayOfWeek &&
          other.numberOfDays == numberOfDays &&
          other.hourHeight == hourHeight &&
          other.startHour == startHour &&
          other.endHour == endHour);

  @override
  int get hashCode => Object.hash(
    name,
    firstDayOfWeek,
    numberOfDays,
    hourHeight,
    startHour,
    endHour,
  );
}

/// Configuração da vista mensal (grade de semanas x 7 dias).
final class TrSchedulerMonthViewConfiguration
    extends TrSchedulerViewConfiguration {
  /// Cria a configuração mensal.
  const TrSchedulerMonthViewConfiguration({
    super.name = 'Month',
    super.firstDayOfWeek = DateTime.monday,
  });

  @override
  TrSchedulerViewType get viewType => TrSchedulerViewType.month;

  /// Início da grade mensal: segunda-feira da semana que contém o dia 1.
  DateTime gridStart(DateTime anchor) {
    final firstOfMonth = DateTime.utc(anchor.year, anchor.month, 1);
    return TrSchedulerViewConfiguration.startOfWeek(
      firstOfMonth,
      firstDayOfWeek,
    );
  }

  @override
  ({DateTime start, DateTime end}) visibleRange(DateTime anchor) {
    final start = gridStart(anchor);
    final lastOfMonth = DateTime.utc(anchor.year, anchor.month + 1, 0);
    final endExclusive = TrSchedulerViewConfiguration.startOfWeek(
      lastOfMonth,
      firstDayOfWeek,
    ).add(const Duration(days: 7));
    return (start: start, end: endExclusive);
  }

  @override
  DateTime pageStep(DateTime anchor, int direction) {
    return DateTime.utc(anchor.year, anchor.month + direction, 1);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrSchedulerMonthViewConfiguration &&
          other.name == name &&
          other.firstDayOfWeek == firstDayOfWeek);

  @override
  int get hashCode => Object.hash(name, firstDayOfWeek);
}

/// Como a vista de agenda (schedule) pagina/rola.
enum TrSchedulerScheduleViewType {
  /// Lista contínua rolando sem fim pelos dias.
  continuous,

  /// Um mês por página (navegação por página).
  paged,
}

/// Configuração da vista de agenda (lista agrupada por dia).
final class TrSchedulerScheduleViewConfiguration
    extends TrSchedulerViewConfiguration {
  /// Cria a configuração de agenda.
  const TrSchedulerScheduleViewConfiguration({
    super.name = 'Schedule',
    super.firstDayOfWeek = DateTime.monday,
    this.viewTypeSchedule = TrSchedulerScheduleViewType.continuous,
    this.numberOfDays = 31,
  }) : assert(numberOfDays >= 1, 'numberOfDays must be at least 1');

  /// Modo da agenda (contínua ou paginada por mês).
  final TrSchedulerScheduleViewType viewTypeSchedule;

  /// Janela inicial de dias exibidos na agenda contínua.
  final int numberOfDays;

  @override
  TrSchedulerViewType get viewType => TrSchedulerViewType.schedule;

  @override
  ({DateTime start, DateTime end}) visibleRange(DateTime anchor) {
    final start = TrSchedulerViewConfiguration.startOfDay(anchor);
    if (viewTypeSchedule == TrSchedulerScheduleViewType.paged) {
      final firstOfMonth = DateTime.utc(start.year, start.month, 1);
      final nextMonth = DateTime.utc(start.year, start.month + 1, 1);
      return (start: firstOfMonth, end: nextMonth);
    }
    return (start: start, end: start.add(Duration(days: numberOfDays)));
  }

  @override
  DateTime pageStep(DateTime anchor, int direction) {
    if (viewTypeSchedule == TrSchedulerScheduleViewType.paged) {
      return DateTime.utc(anchor.year, anchor.month + direction, 1);
    }
    return TrSchedulerViewConfiguration.startOfDay(anchor)
        .add(Duration(days: numberOfDays * direction));
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrSchedulerScheduleViewConfiguration &&
          other.name == name &&
          other.firstDayOfWeek == firstDayOfWeek &&
          other.viewTypeSchedule == viewTypeSchedule &&
          other.numberOfDays == numberOfDays);

  @override
  int get hashCode =>
      Object.hash(name, firstDayOfWeek, viewTypeSchedule, numberOfDays);
}
