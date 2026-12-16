// ignore_for_file: prefer_initializing_formals

import 'package:flutter/foundation.dart';
import 'package:trama_ui/src/components/scheduler/tr_scheduler_event.dart';
import 'package:trama_ui/src/components/scheduler/tr_scheduler_view_configuration.dart';

/// Controla a visualização, a navegação e a seleção de um `TrScheduler`.
///
/// Trocar [viewConfiguration] alterna entre Dia/Semana/Mês/Agenda mantendo a
/// data âncora ([anchorDate]). Métodos de navegação (`jumpToDate`,
/// `animateToNextPage`...) movem a âncora e notificam ouvintes; o widget
/// reconstrói a partir de [visibleRange].
class TrSchedulerController extends ChangeNotifier {
  /// Cria um [TrSchedulerController] na [viewConfiguration] informada.
  ///
  /// [initialDate] define a data âncora inicial (padrão: hoje, horário local).
  /// Defina `today` para fixar a referência de "hoje" (útil em testes).
  TrSchedulerController({
    required TrSchedulerViewConfiguration viewConfiguration,
    DateTime? initialDate,
    DateTime? today,
  }) : _viewConfiguration = viewConfiguration,
       _today = today != null
           ? TrSchedulerViewConfiguration.startOfDay(today.toUtc())
           : null,
       _anchorDate = TrSchedulerViewConfiguration.startOfDay(
         (initialDate ?? today ?? DateTime.now()).toUtc(),
       );

  TrSchedulerViewConfiguration _viewConfiguration;

  /// Configuração da visualização atual.
  ///
  /// Definir uma configuração diferente troca a vista e notifica ouvintes.
  /// Definir uma configuração igual (`==`) é no-op.
  TrSchedulerViewConfiguration get viewConfiguration => _viewConfiguration;
  set viewConfiguration(TrSchedulerViewConfiguration value) {
    if (value == _viewConfiguration) return;
    _viewConfiguration = value;
    notifyListeners();
  }

  DateTime _anchorDate;

  /// Data âncora (meia-noite UTC) ao redor da qual a vista é construída.
  DateTime get anchorDate => _anchorDate;

  final DateTime? _today;

  /// Referência fixa de "hoje" (UTC, apenas data), ou `null` para o dia atual.
  DateTime get today =>
      _today ?? TrSchedulerViewConfiguration.startOfDay(DateTime.now().toUtc());

  /// Intervalo visível `[start, end)` derivado da configuração e da âncora.
  ({DateTime start, DateTime end}) get visibleRange =>
      _viewConfiguration.visibleRange(_anchorDate);

  /// Evento atualmente selecionado/focado, ou `null`.
  TrSchedulerEvent? selectedEvent;

  /// Dia cujo overlay "+N mais" está aberto, ou `null`.
  DateTime? openDayOverlayDate;

  /// Seleciona [event] como evento focado.
  void selectEvent(TrSchedulerEvent event) {
    selectedEvent = event;
    notifyListeners();
  }

  /// Limpa o evento selecionado.
  void deselectEvent() {
    if (selectedEvent == null) return;
    selectedEvent = null;
    notifyListeners();
  }

  /// Move a âncora para a página que contém [date] (sem animação).
  void jumpToDate(DateTime date) {
    final target = TrSchedulerViewConfiguration.startOfDay(date.toUtc());
    if (target == _anchorDate) return;
    _anchorDate = target;
    notifyListeners();
  }

  /// Avança uma página segundo a configuração atual.
  void jumpToNextPage() => _jumpByPage(1);

  /// Retrocede uma página segundo a configuração atual.
  void jumpToPreviousPage() => _jumpByPage(-1);

  /// Avança uma página com animação (equivale a [jumpToNextPage] nesta
  /// implementação; mantido para paridade de API com calendários avançados).
  Future<void> animateToNextPage() async => jumpToNextPage();

  /// Retrocede uma página com animação.
  Future<void> animateToPreviousPage() async => jumpToPreviousPage();

  /// Move a vista até [date] (com rolagem para o horário em grade horária).
  Future<void> animateToDate(DateTime date) async => jumpToDate(date);

  /// Move a vista até o evento [event].
  Future<void> animateToEvent(TrSchedulerEvent event) async =>
      jumpToDate(event.start);

  /// Abre o overlay de eventos do dia de [date].
  void showDayOverlay(DateTime date) {
    final day = TrSchedulerViewConfiguration.startOfDay(date.toUtc());
    if (openDayOverlayDate == day) return;
    openDayOverlayDate = day;
    notifyListeners();
  }

  /// Fecha o overlay de dia aberto.
  void hideDayOverlay() {
    if (openDayOverlayDate == null) return;
    openDayOverlayDate = null;
    notifyListeners();
  }

  void _jumpByPage(int direction) {
    final target = _viewConfiguration.pageStep(_anchorDate, direction);
    if (target == _anchorDate) return;
    _anchorDate = target;
    notifyListeners();
  }
}
