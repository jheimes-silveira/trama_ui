import 'package:flutter/foundation.dart';

/// Horário do dia imutável (`00:00:00`..`23:59:59`) sem data nem fuso horário.
///
/// Valida estritamente [hour] (`0..23`), [minute] (`0..59`) e o opcional
/// [second] (`0..59`) na construção, lançando [RangeError] para valores fora
/// do intervalo.
@immutable
final class TrLocalTime implements Comparable<TrLocalTime> {
  /// Cria um [TrLocalTime] validado.
  ///
  /// Lança [RangeError] se [hour] estiver fora de `0..23`, [minute] estiver
  /// fora de `0..59` ou [second] estiver fora de `0..59`.
  TrLocalTime(this.hour, this.minute, [this.second = 0]) {
    RangeError.checkValueInInterval(hour, 0, 23, 'hour');
    RangeError.checkValueInInterval(minute, 0, 59, 'minute');
    RangeError.checkValueInInterval(second, 0, 59, 'second');
  }

  /// Cria um [TrLocalTime] a partir da parte de horário de [dateTime].
  factory TrLocalTime.fromDateTime(DateTime dateTime) {
    return TrLocalTime(dateTime.hour, dateTime.minute, dateTime.second);
  }

  /// Cria um [TrLocalTime] a partir de [totalMinutes] decorridos desde a
  /// meia-noite (`0..1439`).
  factory TrLocalTime.fromMinutesSinceMidnight(int totalMinutes) {
    RangeError.checkValueInInterval(totalMinutes, 0, 1439, 'totalMinutes');
    return TrLocalTime(totalMinutes ~/ 60, totalMinutes % 60);
  }

  /// Hora no formato 24 horas (`0..23`).
  final int hour;

  /// Minuto da hora (`0..59`).
  final int minute;

  /// Segundo do minuto (`0..59`).
  final int second;

  /// Total de minutos inteiros decorridos desde `00:00` (`0..1439`).
  int get totalMinutes => (hour * 60) + minute;

  /// Total de segundos decorridos desde `00:00:00` (`0..86399`).
  int get totalSeconds => (hour * 3600) + (minute * 60) + second;

  /// Diferença com sinal em minutos inteiros entre `this` e [other]
  /// (`this.totalMinutes - other.totalMinutes`).
  int differenceInMinutes(TrLocalTime other) {
    return totalMinutes - other.totalMinutes;
  }

  /// Diferença de [Duration] com sinal entre `this` e [other].
  Duration difference(TrLocalTime other) {
    return Duration(seconds: totalSeconds - other.totalSeconds);
  }

  /// Retorna um [TrLocalTime] deslocado em [minutes], dando a volta em 24 horas.
  TrLocalTime plusMinutes(int minutes) {
    const minutesPerDay = 24 * 60;
    final wrapped =
        ((totalMinutes + minutes) % minutesPerDay + minutesPerDay) %
            minutesPerDay;
    return TrLocalTime(wrapped ~/ 60, wrapped % 60, second);
  }

  /// Formata este horário em notação 24 horas `HH:mm` ou `HH:mm:ss`.
  String format24h({bool includeSeconds = false}) {
    final h = hour.toString().padLeft(2, '0');
    final m = minute.toString().padLeft(2, '0');
    if (!includeSeconds) {
      return '$h:$m';
    }
    final s = second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  @override
  int compareTo(TrLocalTime other) {
    final hourDiff = hour.compareTo(other.hour);
    if (hourDiff != 0) return hourDiff;
    final minuteDiff = minute.compareTo(other.minute);
    if (minuteDiff != 0) return minuteDiff;
    return second.compareTo(other.second);
  }

  bool operator <(TrLocalTime other) => compareTo(other) < 0;
  bool operator <=(TrLocalTime other) => compareTo(other) <= 0;
  bool operator >(TrLocalTime other) => compareTo(other) > 0;
  bool operator >=(TrLocalTime other) => compareTo(other) >= 0;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrLocalTime &&
            other.hour == hour &&
            other.minute == minute &&
            other.second == second);
  }

  @override
  int get hashCode => Object.hash(hour, minute, second);

  @override
  String toString() => format24h(includeSeconds: second != 0);
}
