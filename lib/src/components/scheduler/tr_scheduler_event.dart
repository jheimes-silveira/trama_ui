// ignore_for_file: prefer_initializing_formals

import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:meta/meta.dart' show mustBeOverridden;

/// Configura a interação de um [TrSchedulerEvent] (mover/redimensionar).
@immutable
final class TrSchedulerEventInteraction {
  /// Cria uma [TrSchedulerEventInteraction].
  const TrSchedulerEventInteraction({
    this.canMove = true,
    this.canResize = true,
  });

  /// Fábrica sem interação (evento somente leitura).
  const TrSchedulerEventInteraction.readOnly()
    : canMove = false,
      canResize = false;

  /// Se o evento pode ser arrastado para outro horário/dia.
  final bool canMove;

  /// Se o evento pode ser redimensionado pelas bordas superior/inferior.
  final bool canResize;

  /// Retorna uma cópia com os campos fornecidos substituídos.
  TrSchedulerEventInteraction copyWith({bool? canMove, bool? canResize}) {
    return TrSchedulerEventInteraction(
      canMove: canMove ?? this.canMove,
      canResize: canResize ?? this.canResize,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrSchedulerEventInteraction &&
          other.canMove == canMove &&
          other.canResize == canResize);

  @override
  int get hashCode => Object.hash(canMove, canResize);
}

/// Evento exibido pelo [TrScheduler].
///
/// Classe base extensível (mesma ideia do modelo de eventos de calendários
/// avançados): estenda para anexar dados próprios (`title`, `color`, modelo
/// de domínio...) e sobrescreva [copyWithData] para que arrastar/redimensionar
/// preserve esses dados.
///
/// ```dart
/// class Appointment extends TrSchedulerEvent {
///   Appointment({
///     super.id,
///     required super.start,
///     required super.end,
///     required this.patient,
///     super.interaction,
///     super.isAllDay,
///     super.color,
///   });
///
///   final String patient;
///
///   @override
///   TrSchedulerEvent copyWithData({
///     required DateTime start,
///     required DateTime end,
///   }) {
///     return Appointment(start: start, end: end, patient: patient);
///   }
///
///   @override
///   bool operator ==(Object other) =>
///       super == other && other is Appointment && other.patient == patient;
///
///   @override
///   int get hashCode => Object.hash(super.hashCode, patient);
/// }
/// ```
class TrSchedulerEvent {
  /// Cria um [TrSchedulerEvent].
  ///
  /// Lança [ArgumentError] se [end] estiver antes de [start].
  TrSchedulerEvent({
    String? id,
    required DateTime start,
    required DateTime end,
    this.title = '',
    this.color,
    TrSchedulerEventInteraction? interaction,
    bool isAllDay = false,
  }) : assert(!start.isAfter(end), 'start must not be after end'),
       id = id ?? _createUniqueId(),
       start = start.toUtc(),
       end = end.toUtc(),
       _interaction = interaction ?? const TrSchedulerEventInteraction(),
       _isAllDay = isAllDay;

  /// Identificador único do evento.
  ///
  /// Mutável apenas internamente para que [carryOver] reaplique o id após
  /// [copyWithData] em arrastar/redimensionar.
  String id;

  /// Início do evento (normalizado para UTC internamente).
  final DateTime start;

  /// Fim do evento (normalizado para UTC internamente).
  final DateTime end;

  /// Título exibido no bloco do evento.
  final String title;

  /// Cor opcional do bloco. Quando nula, usa a cor do tema do scheduler.
  final Color? color;

  TrSchedulerEventInteraction _interaction;

  /// Configuração de interação (mover/redimensionar) deste evento.
  TrSchedulerEventInteraction get interaction => _interaction;

  bool _isAllDay;

  /// Se `true`, o evento ocupa dias inteiros (faixa de dia inteiro no topo da
  /// grade), independentemente da duração.
  bool get isAllDay => _isAllDay;

  static String _createUniqueId() {
    final random = Random();
    const alphabet =
        'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    return List<String>.generate(
      10,
      (_) => alphabet[random.nextInt(alphabet.length)],
    ).join();
  }

  /// Duração total do evento.
  Duration get duration => end.difference(start);

  /// Se o evento termina exatamente à meia-noite (exclusivo).
  bool get endsAtMidnight =>
      end.hour == 0 &&
      end.minute == 0 &&
      end.second == 0 &&
      end.millisecond == 0;

  /// Último dia (inclusive) ocupado pelo evento, considerando fim à meia-noite
  /// como exclusivo.
  DateTime get lastDay {
    final last = endsAtMidnight && duration > Duration.zero
        ? end.subtract(const Duration(microseconds: 1))
        : end;
    return DateTime.utc(last.year, last.month, last.day);
  }

  /// Primeiro dia (inclusive) ocupado pelo evento.
  DateTime get firstDay => DateTime.utc(start.year, start.month, start.day);

  /// Se [day] (apenas data) é um dos dias ocupados pelo evento.
  bool spansDay(DateTime day) {
    final d = DateTime.utc(day.year, day.month, day.day);
    return !d.isBefore(firstDay) && !d.isAfter(lastDay);
  }

  /// Se o evento intersecta o intervalo `[rangeStart, rangeEnd)`.
  bool overlaps(DateTime rangeStart, DateTime rangeEnd) {
    return start.isBefore(rangeEnd) && end.isAfter(rangeStart);
  }

  /// Reconstrói este evento cobrindo `[newStart, newEnd]`, preservando os
  /// dados da subclasse via [copyWithData] e reaplicando [carryOver].
  @nonVirtual
  TrSchedulerEvent withDateTimeRange(DateTime newStart, DateTime newEnd) {
    final copy = copyWithData(start: newStart, end: newEnd);
    assert(
      copy.runtimeType == runtimeType,
      '$runtimeType.copyWithData retornou ${copy.runtimeType}. '
      'Sobrescreva copyWithData para retornar o seu próprio tipo.',
    );
    return carryOver(copy);
  }

  /// Reconstrói o evento com novo intervalo, mantendo os dados da subclasse.
  ///
  /// Não encaminhe [id], [interaction] nem [isAllDay]: [withDateTimeRange]
  /// os reaplica por meio de [carryOver].
  @protected
  @mustBeOverridden
  TrSchedulerEvent copyWithData({
    required DateTime start,
    required DateTime end,
  }) {
    return TrSchedulerEvent(
      start: start,
      end: end,
      title: title,
      color: color,
      interaction: interaction,
      isAllDay: isAllDay,
    );
  }

  /// Reaplica o estado preservado ([id], [interaction], [isAllDay]) a [copy].
  @protected
  T carryOver<T extends TrSchedulerEvent>(T copy) {
    copy.id = id;
    copy._interaction = _interaction;
    copy._isAllDay = _isAllDay;
    return copy;
  }

  /// Igualdade baseada em [layoutEquals].
  @override
  bool operator ==(Object other) =>
      other is TrSchedulerEvent && layoutEquals(other);

  /// Compara as propriedades que afetam o layout/renderização.
  ///
  /// Sobrescreva em subclasses que adicionam propriedades visuais.
  bool layoutEquals(TrSchedulerEvent other) {
    return id == other.id &&
        start == other.start &&
        end == other.end &&
        title == other.title &&
        color == other.color &&
        interaction == other.interaction &&
        isAllDay == other.isAllDay;
  }

  @override
  int get hashCode =>
      Object.hash(id, start, end, title, color, interaction, isAllDay);

  @override
  String toString() =>
      'TrSchedulerEvent($id): $title\nstart: $start\nend: $end';
}
