import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

class _Appointment extends TrSchedulerEvent {
  _Appointment({
    super.id,
    required super.start,
    required super.end,
    required this.patient,
  });

  final String patient;

  @override
  TrSchedulerEvent copyWithData({
    required DateTime start,
    required DateTime end,
  }) {
    return _Appointment(start: start, end: end, patient: patient);
  }

  @override
  bool operator ==(Object other) =>
      super == other && other is _Appointment && other.patient == patient;

  @override
  int get hashCode => Object.hash(super.hashCode, patient);
}

void main() {
  group('TrSchedulerEventsController', () {
    test('reschedule preserva dados da subclasse via copyWithData', () {
      final controller = TrSchedulerEventsController<_Appointment>(
        initialEvents: <_Appointment>[
          _Appointment(
            id: 'a1',
            start: DateTime.utc(2026, 6, 15, 9),
            end: DateTime.utc(2026, 6, 15, 10),
            patient: 'Maria Silva',
          ),
        ],
      );
      addTearDown(controller.dispose);

      final updated = controller.rescheduleEvent(
        'a1',
        DateTime.utc(2026, 6, 16, 9),
        DateTime.utc(2026, 6, 16, 10),
      );

      expect(updated, isA<_Appointment>());
      expect(updated!.id, 'a1');
      expect(updated.patient, 'Maria Silva');
      expect(updated.start, DateTime.utc(2026, 6, 16, 9));
    });
  });

  group('TrSchedulerViewConfiguration', () {
    test('semana começa na segunda e cobre 7 dias', () {
      const config = TrSchedulerMultiDayViewConfiguration();
      // 2026-06-15 é uma segunda-feira.
      final range = config.visibleRange(DateTime.utc(2026, 6, 17));
      expect(range.start, DateTime.utc(2026, 6, 15));
      expect(range.end, DateTime.utc(2026, 6, 22));
      expect(
        config.pageStep(DateTime.utc(2026, 6, 17), 1),
        DateTime.utc(2026, 6, 22),
      );
      expect(
        config.pageStep(DateTime.utc(2026, 6, 17), -1),
        DateTime.utc(2026, 6, 8),
      );
    });

    test('mês começa na segunda da semana do dia 1 e pagina por mês', () {
      const config = TrSchedulerMonthViewConfiguration();
      final range = config.visibleRange(DateTime.utc(2026, 6, 15));
      expect(range.start.weekday, DateTime.monday);
      // 2026-06-01 é segunda-feira: a grade começa exatamente no dia 1.
      expect(range.start, DateTime.utc(2026, 6, 1));
      expect(
        config.pageStep(DateTime.utc(2026, 6, 15), 1),
        DateTime.utc(2026, 7, 1),
      );
    });

    test('agenda paginada cobre o mês da âncora', () {
      const config = TrSchedulerScheduleViewConfiguration(
        viewTypeSchedule: TrSchedulerScheduleViewType.paged,
      );
      final range = config.visibleRange(DateTime.utc(2026, 6, 15));
      expect(range.start, DateTime.utc(2026, 6, 1));
      expect(range.end, DateTime.utc(2026, 7, 1));
    });
  });

  group('TrScheduler widget', () {
    TrSchedulerEventsController<TrSchedulerEvent>? eventsController;
    TrSchedulerController? controller;

    tearDown(() {
      eventsController?.dispose();
      eventsController = null;
      controller?.dispose();
      controller = null;
    });

    Widget host(TrSchedulerViewConfiguration config) {
      controller = TrSchedulerController(
        viewConfiguration: config,
        initialDate: DateTime.utc(2026, 6, 15),
        today: DateTime.utc(2026, 6, 15),
      );
      eventsController = TrSchedulerEventsController<TrSchedulerEvent>(
        initialEvents: <TrSchedulerEvent>[
          TrSchedulerEvent(
            start: DateTime.utc(2026, 6, 15, 9),
            end: DateTime.utc(2026, 6, 15, 10),
            title: 'Consulta — Maria Silva',
          ),
        ],
      );
      return buildTestApp(
        child: SizedBox(
          height: 560,
          child: TrScheduler(
            controller: controller!,
            eventsController: eventsController!,
            onEventTapped: (_) {},
          ),
        ),
      );
    }

    testWidgets('vista semanal renderiza o evento e o cabeçalho de dias', (
      tester,
    ) async {
      await tester.pumpWidget(
        host(const TrSchedulerMultiDayViewConfiguration(hourHeight: 48)),
      );
      await tester.pumpAndSettle();

      expect(find.text('Consulta — Maria Silva'), findsOneWidget);
      expect(find.text('Seg'), findsOneWidget);
      expect(find.text('15'), findsWidgets);
    });

    testWidgets('tocar em um evento o seleciona no controller', (tester) async {
      await tester.pumpWidget(
        host(const TrSchedulerDayViewConfiguration(hourHeight: 48)),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Consulta — Maria Silva'));
      await tester.pump();

      expect(controller!.selectedEvent?.title, 'Consulta — Maria Silva');
    });

    testWidgets('vista mensal abre overlay do dia ao tocar na célula', (
      tester,
    ) async {
      await tester.pumpWidget(host(const TrSchedulerMonthViewConfiguration()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Consulta — Maria Silva'));
      await tester.pumpAndSettle();

      expect(find.text('15/06/2026'), findsOneWidget);
    });

    testWidgets('vista agenda lista o evento agrupado pelo dia', (
      tester,
    ) async {
      await tester.pumpWidget(
        host(const TrSchedulerScheduleViewConfiguration()),
      );
      await tester.pumpAndSettle();

      expect(find.text('Consulta — Maria Silva'), findsOneWidget);
      expect(find.textContaining('Segunda-feira'), findsWidgets);
    });

    testWidgets('TrTheme registra TrSchedulerTheme nas extensões', (
      tester,
    ) async {
      ThemeData? captured;
      await tester.pumpWidget(
        buildTestApp(
          child: Builder(
            builder: (context) {
              captured = Theme.of(context);
              // Resolve via helper público (nunca nulo).
              TrSchedulerTheme.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(captured!.extension<TrSchedulerTheme>(), isNotNull);
      expect(
        captured!.extension<TrSchedulerTheme>()!.style.backgroundColor,
        isNotNull,
      );
    });
  });
}
