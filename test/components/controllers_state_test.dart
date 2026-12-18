import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

void main() {
  group('CT-001 — toggle_notifica_1x_por_mudanca', () {
    test('cada mudança efetiva de expanded notifica exatamente 1x', () {
      final controller = TrSidebarController(initiallyExpanded: true);
      addTearDown(controller.dispose);

      var notifications = 0;
      controller.addListener(() => notifications++);

      // Sequência da spec: toggle, toggle, collapse, expand.
      controller.toggle(); // true -> false
      expect(controller.expanded, isFalse);
      expect(notifications, equals(1));

      controller.toggle(); // false -> true
      expect(controller.expanded, isTrue);
      expect(notifications, equals(2));

      controller.collapse(); // true -> false
      expect(controller.expanded, isFalse);
      expect(notifications, equals(3));

      controller.expand(); // false -> true
      expect(controller.expanded, isTrue);
      expect(notifications, equals(4));
    });
  });

  group('CT-002 — sem_mudanca_nao_notifica', () {
    test('escrita sem mudança (expanded e group) implica zero notificações', () {
      // Pré-condições do card §6.6: controller expandido e grupo 'g' recolhido.
      final controller = TrSidebarController(initiallyExpanded: true);
      addTearDown(controller.dispose);
      expect(controller.isGroupExpanded('g'), isFalse);

      var notifications = 0;
      controller.addListener(() => notifications++);

      // Escritas sem efeito (card §6.6): já expandido / já recolhido.
      controller.setExpanded(true);
      controller.setGroupExpanded('g', false);

      expect(notifications, equals(0));
      expect(controller.expanded, isTrue);
      expect(controller.isGroupExpanded('g'), isFalse);
    });
  });

  group('CT-003 — paleta_e_drawer_group_id', () {
    test('paletteOpen alterna e drawerGroupId null só na raiz', () {
      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      var notifications = 0;
      controller.addListener(() => notifications++);

      // togglePalette 2x (card §6.6): true -> false, 1 notificação cada.
      expect(controller.paletteOpen, isFalse);
      controller.togglePalette();
      expect(controller.paletteOpen, isTrue);
      expect(notifications, equals(1));
      controller.togglePalette();
      expect(controller.paletteOpen, isFalse);
      expect(notifications, equals(2));

      // openPalette/closePalette repetidos são no-op (sem notificação extra).
      controller.openPalette();
      expect(notifications, equals(3));
      controller.openPalette();
      expect(notifications, equals(3));
      controller.closePalette();
      expect(notifications, equals(4));
      controller.closePalette();
      expect(notifications, equals(4));

      // openDrawer -> drawerOpen=true, drawerGroupId=null.
      controller.openDrawer();
      expect(controller.drawerOpen, isTrue);
      expect(controller.drawerGroupId, isNull);
      expect(notifications, equals(5));

      // openDrawer repetido já na raiz é no-op.
      controller.openDrawer();
      expect(notifications, equals(5));

      // drillIntoGroup -> drawerGroupId=grupo.
      controller.drillIntoGroup('grupo1');
      expect(controller.drawerGroupId, equals('grupo1'));
      expect(notifications, equals(6));

      // drillIntoGroup com o mesmo id já aberto é no-op.
      controller.drillIntoGroup('grupo1');
      expect(notifications, equals(6));

      // openDrawer aberto num grupo reseta para a raiz (1 notificação).
      controller.openDrawer();
      expect(controller.drawerOpen, isTrue);
      expect(controller.drawerGroupId, isNull);
      expect(notifications, equals(7));

      // backToDrawerRoot já na raiz é no-op.
      controller.backToDrawerRoot();
      expect(notifications, equals(7));

      // drill + back: drawerGroupId null->grupo->null, voltar mantém aberta.
      controller.drillIntoGroup('grupo1');
      expect(notifications, equals(8));
      controller.backToDrawerRoot();
      expect(controller.drawerGroupId, isNull);
      expect(controller.drawerOpen, isTrue);
      expect(notifications, equals(9));

      // closeDrawer -> drawerOpen=false, drawerGroupId=null; repetir é no-op.
      controller.closeDrawer();
      expect(controller.drawerOpen, isFalse);
      expect(controller.drawerGroupId, isNull);
      expect(notifications, equals(10));
      controller.closeDrawer();
      expect(notifications, equals(10));

      // drillIntoGroup com a gaveta fechada abre direto no grupo.
      controller.drillIntoGroup('grupo2');
      expect(controller.drawerOpen, isTrue);
      expect(controller.drawerGroupId, equals('grupo2'));
      expect(notifications, equals(11));

      // backToDrawerRoot com a gaveta fechada é no-op (não abre).
      controller.closeDrawer();
      expect(notifications, equals(12));
      controller.backToDrawerRoot();
      expect(controller.drawerOpen, isFalse);
      expect(notifications, equals(12));
    });
  });

  group('CT-003-Ondas — Transições válidas e notificação reativa nos controllers nativos das 4 ondas', () {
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

    test(
      'TrSelectController atualiza valor e notifica uma vez por mudança',
      () {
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
      },
    );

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
      expect(controller.ratios.reduce((a, b) => a + b), closeTo(1.0, 1e-9));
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

    test(
      'TrPopoverController alterna visibilidade de forma determinística',
      () {
        final controller = TrPopoverController();
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        controller.show();
        expect(controller.isShowing, isTrue);
        controller.toggle();
        expect(controller.isShowing, isFalse);
        expect(notifications, equals(2));
      },
    );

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
  });

  group('CT-004 — Proteção contra índices fora de faixa, limites e no-ops nos controllers nativos', () {
    test(
      'TrTabsController rejeita índices fora de [0..length-1] sem notificar',
      () {
        final controller = TrTabsController(length: 3, initialIndex: 1);
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        expect(controller.select(-1), isFalse);
        expect(controller.select(3), isFalse);
        expect(controller.select(1), isFalse);
        expect(controller.index, equals(1));
        expect(notifications, equals(0));
      },
    );

    test('TrPaginationController rejeita páginas fora de [1..totalPages] sem notificar', () {
      final controller = TrPaginationController(totalPages: 5, initialPage: 2);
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
      expect(controller.ratios.reduce((a, b) => a + b), closeTo(1.0, 1e-9));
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
  });
}
