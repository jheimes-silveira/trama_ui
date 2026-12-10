import 'package:flutter/foundation.dart';

/// Data de calendário imutável (ano, mês, dia) sem horário nem fuso horário.
///
/// Valida estritamente todos os limites de calendário na construção — datas
/// inválidas como `2026-02-29` ou mês `13` lançam um [RangeError] em vez de
/// normalizarem silenciosamente para outra data.
@immutable
final class TrLocalDate implements Comparable<TrLocalDate> {
  /// Cria um [TrLocalDate] validado.
  ///
  /// Lança [RangeError] se [year] estiver fora de `1..9999`, [month] estiver
  /// fora de `1..12` ou [day] estiver fora de `1..daysInMonth(year, month)`.
  TrLocalDate(this.year, this.month, this.day) {
    RangeError.checkValueInInterval(year, 1, 9999, 'year');
    RangeError.checkValueInInterval(month, 1, 12, 'month');
    final maxDay = daysInMonth(year, month);
    RangeError.checkValueInInterval(day, 1, maxDay, 'day');
  }

  /// Cria um [TrLocalDate] a partir da parte de data de [dateTime].
  factory TrLocalDate.fromDateTime(DateTime dateTime) {
    return TrLocalDate(dateTime.year, dateTime.month, dateTime.day);
  }

  /// Cria um [TrLocalDate] representando a data atual no calendário local.
  factory TrLocalDate.today() => TrLocalDate.fromDateTime(DateTime.now());

  /// Faz o parse de uma string de data ISO-8601 estrita no formato `YYYY-MM-DD`.
  ///
  /// Lança [FormatException] se o formato não corresponder a `YYYY-MM-DD`, ou
  /// [RangeError] se a data de calendário obtida for inválida.
  factory TrLocalDate.parse(String input) {
    final match = _isoDatePattern.firstMatch(input.trim());
    if (match == null) {
      throw FormatException(
        'Invalid ISO-8601 date format (expected YYYY-MM-DD)',
        input,
      );
    }
    final year = int.parse(match.group(1)!);
    final month = int.parse(match.group(2)!);
    final day = int.parse(match.group(3)!);
    return TrLocalDate(year, month, day);
  }

  static final RegExp _isoDatePattern = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');

  /// Ano do calendário (`1..9999`).
  final int year;

  /// Mês do calendário (`1..12`).
  final int month;

  /// Dia do mês (`1..daysInMonth(year, month)`).
  final int day;

  /// Retorna se [year] é um ano bissexto no calendário gregoriano.
  static bool isLeapYear(int year) {
    return (year % 4 == 0 && year % 100 != 0) || (year % 400 == 0);
  }

  /// Retorna o número exato de dias em [month] do ano [year].
  ///
  /// Lança [RangeError] se [month] não estiver em `1..12`.
  static int daysInMonth(int year, int month) {
    RangeError.checkValueInInterval(month, 1, 12, 'month');
    return switch (month) {
      2 => isLeapYear(year) ? 29 : 28,
      4 || 6 || 9 || 11 => 30,
      _ => 31,
    };
  }

  /// Dia da semana ISO onde `1` é segunda-feira ([DateTime.monday]) e `7` é
  /// domingo ([DateTime.sunday]).
  int get weekday => DateTime.utc(year, month, day).weekday;

  /// Quantidade de dias no mês desta data.
  int get daysInCurrentMonth => daysInMonth(year, month);

  /// Primeiro dia do mês desta data.
  TrLocalDate get firstDayOfMonth => TrLocalDate(year, month, 1);

  /// Último dia do mês desta data.
  TrLocalDate get lastDayOfMonth =>
      TrLocalDate(year, month, daysInMonth(year, month));

  /// Retorna um novo [TrLocalDate] deslocado para frente em [days] (pode ser negativo).
  TrLocalDate plusDays(int days) {
    final shifted = DateTime.utc(year, month, day + days);
    return TrLocalDate(shifted.year, shifted.month, shifted.day);
  }

  /// Retorna um novo [TrLocalDate] deslocado para trás em [days].
  TrLocalDate minusDays(int days) => plusDays(-days);

  /// Retorna um novo [TrLocalDate] deslocado em [months] (pode ser negativo).
  ///
  /// Se o mês de destino tiver menos dias que [day], o dia resultante é
  /// limitado ao último dia válido do mês de destino (por exemplo,
  /// `2024-01-31.plusMonths(1) == 2024-02-29`).
  TrLocalDate plusMonths(int months) {
    final totalMonths = (year * 12) + (month - 1) + months;
    final targetYear = totalMonths ~/ 12;
    final targetMonth = (totalMonths % 12) + 1;
    final maxDay = daysInMonth(targetYear, targetMonth);
    final clampedDay = day > maxDay ? maxDay : day;
    return TrLocalDate(targetYear, targetMonth, clampedDay);
  }

  /// Retorna um novo [TrLocalDate] deslocado para trás em [months].
  TrLocalDate minusMonths(int months) => plusMonths(-months);

  /// Retorna um novo [TrLocalDate] deslocado em [years] (pode ser negativo).
  TrLocalDate plusYears(int years) => plusMonths(years * 12);

  /// Retorna um novo [TrLocalDate] deslocado para trás em [years].
  TrLocalDate minusYears(int years) => plusMonths(-years * 12);

  /// Número com sinal de dias corridos entre `this` e [other] (`this - other`).
  int differenceInDays(TrLocalDate other) {
    return DateTime.utc(
      year,
      month,
      day,
    ).difference(DateTime.utc(other.year, other.month, other.day)).inDays;
  }

  /// Converte para um [DateTime] local à meia-noite (`00:00:00`).
  DateTime toDateTime() => DateTime(year, month, day);

  /// Converte para um [DateTime] em UTC à meia-noite (`00:00:00Z`).
  DateTime toUtcDateTime() => DateTime.utc(year, month, day);

  /// Formata esta data na forma canônica ISO-8601 `YYYY-MM-DD`.
  String toIso8601String() {
    final y = year.toString().padLeft(4, '0');
    final m = month.toString().padLeft(2, '0');
    final d = day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  @override
  int compareTo(TrLocalDate other) {
    final yearDiff = year.compareTo(other.year);
    if (yearDiff != 0) return yearDiff;
    final monthDiff = month.compareTo(other.month);
    if (monthDiff != 0) return monthDiff;
    return day.compareTo(other.day);
  }

  bool operator <(TrLocalDate other) => compareTo(other) < 0;
  bool operator <=(TrLocalDate other) => compareTo(other) <= 0;
  bool operator >(TrLocalDate other) => compareTo(other) > 0;
  bool operator >=(TrLocalDate other) => compareTo(other) >= 0;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrLocalDate &&
            other.year == year &&
            other.month == month &&
            other.day == day);
  }

  @override
  int get hashCode => Object.hash(year, month, day);

  @override
  String toString() => toIso8601String();
}
