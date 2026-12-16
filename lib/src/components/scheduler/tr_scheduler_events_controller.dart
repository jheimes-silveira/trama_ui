import 'package:flutter/foundation.dart';
import 'package:trama_ui/src/components/scheduler/tr_scheduler_event.dart';

/// Armazena e notifica os eventos exibidos pelo `TrScheduler`.
///
/// Espelha o papel do controller de eventos de um calendário avançado:
/// o widget lê [events] e reconstrói automaticamente a cada mutação.
///
/// ```dart
/// final eventsController = TrSchedulerEventsController<TrSchedulerEvent>(
///   initialEvents: [
///     TrSchedulerEvent(
///       start: DateTime(2026, 6, 15, 9),
///       end: DateTime(2026, 6, 15, 10),
///       title: 'Daily',
///     ),
///   ],
/// );
/// ```
class TrSchedulerEventsController<T extends TrSchedulerEvent>
    extends ChangeNotifier {
  /// Cria um [TrSchedulerEventsController] opcionalmente semeado.
  TrSchedulerEventsController({Iterable<T>? initialEvents})
    : _events = <String, T>{
        if (initialEvents != null)
          for (final event in initialEvents) event.id: event,
      };

  final Map<String, T> _events;

  /// Todos os eventos armazenados (visão imutável).
  List<T> get events => List<T>.unmodifiable(_events.values);

  /// Quantidade de eventos armazenados.
  int get length => _events.length;

  /// Se não há eventos armazenados.
  bool get isEmpty => _events.isEmpty;

  /// Busca um evento pelo [id], ou `null` se não existir.
  T? eventById(String id) => _events[id];

  /// Adiciona [event] (substituindo outro com o mesmo id).
  void addEvent(T event) {
    _events[event.id] = event;
    notifyListeners();
  }

  /// Adiciona vários eventos de uma só vez (uma única notificação).
  void addEvents(Iterable<T> events) {
    for (final event in events) {
      _events[event.id] = event;
    }
    notifyListeners();
  }

  /// Substitui o evento de mesmo id por [event].
  void updateEvent(T event) {
    if (!_events.containsKey(event.id)) return;
    _events[event.id] = event;
    notifyListeners();
  }

  /// Move/redimensiona o evento [id] para `[start, end]`.
  ///
  /// Usa [TrSchedulerEvent.withDateTimeRange], preservando dados de subclasse.
  /// Retorna o evento atualizado, ou `null` se o id não existir.
  T? rescheduleEvent(String id, DateTime start, DateTime end) {
    final current = _events[id];
    if (current == null) return null;
    final updated = current.withDateTimeRange(start, end) as T;
    _events[id] = updated;
    notifyListeners();
    return updated;
  }

  /// Remove o evento de [id]. Retorna `true` se algo foi removido.
  bool removeEventById(String id) {
    final removed = _events.remove(id) != null;
    if (removed) notifyListeners();
    return removed;
  }

  /// Remove [event] pelo id dele.
  void removeEvent(T event) => removeEventById(event.id);

  /// Substitui todo o conjunto de eventos.
  void replaceEvents(Iterable<T> events) {
    _events
      ..clear()
      ..addEntries(events.map((e) => MapEntry<String, T>(e.id, e)));
    notifyListeners();
  }

  /// Limpa todos os eventos.
  void clearEvents() {
    if (_events.isEmpty) return;
    _events.clear();
    notifyListeners();
  }

  /// Eventos que intersectam `[rangeStart, rangeEnd)`.
  List<T> eventsInRange(DateTime rangeStart, DateTime rangeEnd) {
    return _events.values
        .where((event) => event.overlaps(rangeStart, rangeEnd))
        .toList(growable: false);
  }

  /// Eventos que ocupam [day] (apenas a parte de data é considerada).
  List<T> eventsOnDay(DateTime day) {
    return _events.values
        .where((event) => event.spansDay(day))
        .toList(growable: false);
  }
}
