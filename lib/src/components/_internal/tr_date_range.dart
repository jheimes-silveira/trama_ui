import 'package:flutter/foundation.dart';
import 'package:trama_ui/src/components/_internal/tr_local_date.dart';

/// Intervalo de datas inclusivo e imutável `[start, end]`.
///
/// Garante a invariante `start <= end` na construção; passar uma data [start]
/// posterior a [end] lança um [ArgumentError].
@immutable
final class TrDateRange {
  /// Cria um [TrDateRange] inclusivo de [start] até [end].
  ///
  /// Lança [ArgumentError] quando `start > end`.
  TrDateRange(this.start, this.end) {
    if (start > end) {
      throw ArgumentError(
        'TrDateRange start ($start) must not be after end ($end).',
      );
    }
  }

  /// Data inicial inclusiva do intervalo.
  final TrLocalDate start;

  /// Data final inclusiva do intervalo.
  final TrLocalDate end;

  /// Quantidade de dias corridos abrangidos (`end - start`, `0` quando `start == end`).
  int get inDays => end.differenceInDays(start);

  /// Retorna `true` se [date] estiver dentro de `[start, end]` de forma inclusiva.
  bool contains(TrLocalDate date) => date >= start && date <= end;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrDateRange && other.start == start && other.end == end);
  }

  @override
  int get hashCode => Object.hash(start, end);

  @override
  String toString() => 'TrDateRange($start..$end)';
}
