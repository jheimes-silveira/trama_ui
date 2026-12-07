import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

void main() {
  group(
    'CT-003 — Transições válidas e notificação reativa nos controllers nativos das 4 ondas',
    () {
      test('TrAccordionController(max: 1) fecha índice 0 ao abrir índice 1', () {
        final controller = TrAccordionController(max: 1);
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        expect(controller.toggle(0), isTrue);
        expect(controller.expandedIndices, equals(<int>{0}));
        expect(notifications, equals(1));

        expect(controller.toggle(1), isTrue);
        expect(controller.isExpanded(0), isFalse);
        expect(controller.isExpanded(1), isTrue);
        expect(controller.expandedIndices, equals(<int>{1}));
        expect(notifications, equals(2));
      });

      test('TrSelectController atualiza valor e notifica uma vez por mudança', () {
        final controller = TrSelectController<String>(value: 'A');
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        controller.select('B');
        expect(controller.value, equals('B'));
        expect(controller.contains('B'), isTrue);
        expect(notifications, equals(1));

        controller.clear();
        expect(controller.value, isNull);
        expect(notifications, equals(2));
      });

      test('TrMultiSelectController alterna itens com contagem exata de notificações', () {
        final controller = TrMultiSelectController<String>();
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        controller.toggle('A');
        controller.toggle('B');
        controller.toggle('A');

        expect(controller.value, equals(<String>{'B'}));
        expect(notifications, equals(3));
      });

      test('TrCalendarController seleciona data válida e notifica listener', () {
        final controller = TrCalendarController.date();
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        final target = TrLocalDate(2026, 6, 15);
        controller.select(target);

        expect(controller.value, equals(target));
        expect(notifications, equals(1));
      });

      test('TrTabsController transiciona índice e notifica listener', () {
        final controller = TrTabsController(length: 3);
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        expect(controller.select(2), isTrue);
        expect(controller.index, equals(2));
        expect(notifications, equals(1));
      });

      test('TrResizableController mantém soma == 1.0 após resize', () {
        final controller = TrResizableController(
          initialRatios: const <double>[0.5, 0.5],
        );
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        controller.resize(0, 0.1);

        expect(controller.ratios[0], closeTo(0.6, 1e-6));
        expect(controller.ratios[1], closeTo(0.4, 1e-6));
        expect(
          controller.ratios.reduce((a, b) => a + b),
          closeTo(1.0, 1e-9),
        );
        expect(notifications, equals(1));
      });

      test('TrPaginationController navega para página válida e notifica', () {
        final controller = TrPaginationController(totalPages: 5);
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        expect(controller.goTo(2), isTrue);
        expect(controller.page, equals(2));
        expect(notifications, equals(1));
      });

      test('TrPopoverController alterna visibilidade de forma determinística', () {
        final controller = TrPopoverController();
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        controller.show();
        expect(controller.isShowing, isTrue);
        controller.toggle();
        expect(controller.isShowing, isFalse);
        expect(notifications, equals(2));
      });

      test('TrSidebarController alterna expansão global e de grupos', () {
        final controller = TrSidebarController();
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        controller.collapse();
        expect(controller.expanded, isFalse);
        controller.toggleGroup('navigation');
        expect(controller.isGroupExpanded('navigation'), isTrue);
        expect(notifications, equals(2));
      });
    },
  );

  group(
    'CT-004 — Proteção contra índices fora de faixa, limites e no-ops nos controllers nativos',
    () {
      test('TrTabsController rejeita índices fora de [0..length-1] sem notificar', () {
        final controller = TrTabsController(length: 3, initialIndex: 1);
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        expect(controller.select(-1), isFalse);
        expect(controller.select(3), isFalse);
        expect(controller.select(1), isFalse);
        expect(controller.index, equals(1));
        expect(notifications, equals(0));
      });

      test('TrPaginationController rejeita páginas fora de [1..totalPages] sem notificar', () {
        final controller = TrPaginationController(
          totalPages: 5,
          initialPage: 2,
        );
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        expect(controller.goTo(0), isFalse);
        expect(controller.goTo(6), isFalse);
        expect(controller.goTo(2), isFalse);
        expect(controller.page, equals(2));
        expect(notifications, equals(0));
      });

      test('TrResizableController respeita minRatio e soma == 1.0 sob overflow delta', () {
        final controller = TrResizableController(
          initialRatios: const <double>[0.5, 0.5],
          minRatio: 0.2,
        );
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        controller.resize(0, 0.95);

        expect(controller.ratios[0], closeTo(0.8, 1e-6));
        expect(controller.ratios[1], greaterThanOrEqualTo(0.2 - 1e-9));
        expect(
          controller.ratios.reduce((a, b) => a + b),
          closeTo(1.0, 1e-9),
        );
        expect(notifications, equals(1));

        // Segundo delta além do limite é no-op.
        controller.resize(0, 0.5);
        expect(notifications, equals(1));
      });

      test('Operações idempotentes (no-op) não notificam listeners', () {
        final selectController = TrSelectController<String>(value: 'A');
        final accordionController = TrAccordionController(max: 1);
        final popoverController = TrPopoverController();
        final sidebarController = TrSidebarController(initiallyExpanded: true);
        addTearDown(() {
          selectController.dispose();
          accordionController.dispose();
          popoverController.dispose();
          sidebarController.dispose();
        });

        var notifications = 0;
        selectController.addListener(() => notifications++);
        accordionController.addListener(() => notifications++);
        popoverController.addListener(() => notifications++);
        sidebarController.addListener(() => notifications++);

        selectController.select('A');
        expect(accordionController.collapse(0), isFalse);
        popoverController.hide();
        sidebarController.expand();

        expect(notifications, equals(0));
      });
    },
  );
}
