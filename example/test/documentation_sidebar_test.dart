import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/data/models/menu_model.dart';
import 'package:trama_ui_example/main.dart';
import 'package:trama_ui_example/presentation/pages/introduction/home_page.dart';
import 'package:trama_ui_example/presentation/widgets/documentation_sidebar.dart';

void main() {
  group('filterMenuSections', () {
    test(
      'CT-001 — preserva 14 seções e seus itens com query vazia ou espaços',
      () {
        final sections = getMenuSections();
        const queries = <String>['', '   ', '\t\n '];

        for (final query in queries) {
          final result = filterMenuSections(sections, query);

          expect(result.length, 14);
          expect(
            result.map((section) => section.id).toList(),
            sections.map((section) => section.id).toList(),
          );
          for (var i = 0; i < sections.length; i++) {
            expect(result[i].items.length, sections[i].items.length);
          }
        }
      },
    );

    test(
      'CT-002 — filtra case-insensitive por título, id ou seção sem retornar seções vazias',
      () {
        final sections = getMenuSections();

        final resTitulo = filterMenuSections(sections, 'ALERT');
        expect(resTitulo.every((section) => section.items.isNotEmpty), isTrue);
        final feedbackSection = resTitulo.firstWhere(
          (section) => section.id == 'feedback',
        );
        expect(
          feedbackSection.items.map((item) => item.id).toList(),
          contains('alert'),
        );

        final resId = filterMenuSections(sections, 'border-radius');
        expect(resId.length, 1);
        expect(resId.first.id, 'fundamentos');
        expect(
          resId.first.items.map((item) => item.id).toList(),
          <String>['border-radius'],
        );

        final resSecao = filterMenuSections(sections, 'overlay');
        final overlaySection = resSecao.firstWhere(
          (section) => section.id == 'overlay',
        );
        expect(
          overlaySection.items.map((item) => item.id).toList(),
          <String>[
            'dialog',
            'sheet',
            'persistent-sheet',
            'toast',
            'popover',
            'popover-menu',
            'context-menu',
            'tooltip',
          ],
        );
      },
    );

    test(
      'CT-003 — retorna lista vazia quando não há correspondência ou lista de entrada é vazia',
      () {
        final semMatch = filterMenuSections(
          getMenuSections(),
          'xyz-inexistente-999',
        );
        final entradaVazia = filterMenuSections(
          const <MenuSectionModel>[],
          'alert',
        );

        expect(semMatch.length, 0);
        expect(entradaVazia.length, 0);
      },
    );
  });

  group('DocumentationSidebar', () {
    void setDesktopViewport(WidgetTester tester) {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
    }

    Widget buildHarness({
      required List<MenuSectionModel> sections,
      required String selectedId,
      required ValueChanged<String> onItemSelected,
      TrSidebarController? controller,
    }) {
      return MaterialApp(
        theme: TrTheme.light(),
        home: Scaffold(
          body: Row(
            children: [
              DocumentationSidebar(
                sections: sections,
                selectedId: selectedId,
                onItemSelected: onItemSelected,
                controller: controller,
              ),
              const Expanded(child: SizedBox.shrink()),
            ],
          ),
        ),
      );
    }

    Finder findTrIcon(TrIconData icon) {
      return find.byWidgetPredicate(
        (widget) => widget is TrIcon && widget.data == icon,
      );
    }

    testWidgets(
      'CT-004 — renderiza TrSidebar com cabeçalho Trama UI, 14 grupos, seleção ativa e onItemSelected',
      (tester) async {
        setDesktopViewport(tester);
        final controller = TrSidebarController();
        addTearDown(controller.dispose);

        final selectedIds = <String>[];

        await tester.pumpWidget(
          buildHarness(
            sections: getMenuSections(),
            selectedId: 'home',
            onItemSelected: selectedIds.add,
            controller: controller,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(TrSidebar), findsOneWidget);
        expect(find.text('Trama UI'), findsOneWidget);

        final sidebar = tester.widget<TrSidebar>(find.byType(TrSidebar));
        expect(sidebar.groups.length, 14);

        final selectedItems = sidebar.groups
            .expand((group) => group.children)
            .where((item) => item.selected)
            .toList();
        expect(selectedItems.length, 1);
        expect(selectedItems.first.label, 'Bem-vindo');

        await tester.tap(
          find.descendant(
            of: find.byType(TrSidebar),
            matching: find.text('Como usar'),
          ),
        );
        await tester.pumpAndSettle();

        expect(selectedIds, <String>['getting-started']);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-005 — selectedId inexistente renderiza 14 grupos sem nenhum item selecionado e sem exceção',
      (tester) async {
        setDesktopViewport(tester);

        await tester.pumpWidget(
          buildHarness(
            sections: getMenuSections(),
            selectedId: 'id-inexistente-404',
            onItemSelected: (_) {},
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);

        final sidebar = tester.widget<TrSidebar>(find.byType(TrSidebar));
        expect(sidebar.groups.length, 14);

        final selectedCount = sidebar.groups
            .expand((group) => group.children)
            .where((item) => item.selected)
            .length;
        expect(selectedCount, 0);
      },
    );

    testWidgets(
      'CT-006 — campo de busca exibe placeholder, Ctrl+K, limpar e filtra/restaura grupos em tempo real',
      (tester) async {
        setDesktopViewport(tester);

        await tester.pumpWidget(
          buildHarness(
            sections: getMenuSections(),
            selectedId: 'home',
            onItemSelected: (_) {},
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Buscar...'), findsOneWidget);
        expect(find.text('Ctrl+K'), findsOneWidget);
        expect(findTrIcon(TrIcons.search), findsOneWidget);
        expect(findTrIcon(TrIcons.close), findsNothing);

        await tester.enterText(find.byType(TextField), 'alert');
        await tester.pumpAndSettle();

        expect(find.text('Ctrl+K'), findsNothing);
        expect(findTrIcon(TrIcons.close), findsOneWidget);
        expect(find.text('Alert'), findsOneWidget);
        expect(find.text('Nenhum item encontrado'), findsNothing);

        final filteredSidebar = tester.widget<TrSidebar>(
          find.byType(TrSidebar),
        );
        expect(filteredSidebar.groups.length, lessThan(13));

        await tester.tap(findTrIcon(TrIcons.close));
        await tester.pumpAndSettle();

        expect(find.text('Ctrl+K'), findsOneWidget);
        expect(findTrIcon(TrIcons.close), findsNothing);

        final restoredSidebar = tester.widget<TrSidebar>(
          find.byType(TrSidebar),
        );
        expect(restoredSidebar.groups.length, 14);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-007 — campo de busca exibe estado vazio Nenhum item encontrado e recupera ao limpar',
      (tester) async {
        setDesktopViewport(tester);

        await tester.pumpWidget(
          buildHarness(
            sections: getMenuSections(),
            selectedId: 'home',
            onItemSelected: (_) {},
          ),
        );
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextField), 'zzzz-sem-match');
        await tester.pumpAndSettle();

        expect(find.text('Nenhum item encontrado'), findsOneWidget);
        expect(find.text('Bem-vindo'), findsNothing);
        expect(find.text('Ctrl+K'), findsNothing);
        expect(findTrIcon(TrIcons.close), findsOneWidget);

        final emptySidebar = tester.widget<TrSidebar>(find.byType(TrSidebar));
        expect(emptySidebar.groups.length, 0);

        await tester.tap(findTrIcon(TrIcons.close));
        await tester.pumpAndSettle();

        expect(find.text('Nenhum item encontrado'), findsNothing);

        final restoredSidebar = tester.widget<TrSidebar>(
          find.byType(TrSidebar),
        );
        expect(restoredSidebar.groups.length, 14);
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('DocumentationShellPage', () {
    void setViewport(WidgetTester tester, Size size) {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
    }

    Finder findTrIcon(TrIconData icon) {
      return find.byWidgetPredicate(
        (widget) => widget is TrIcon && widget.data == icon,
      );
    }

    testWidgets(
      'CT-001 — Desktop (1280x800): renderiza TrSidebar sem TrExpandableSideMenu e alterna visibilidade total',
      (tester) async {
        setViewport(tester, const Size(1280, 800));

        await tester.pumpWidget(const TramaUIExampleApp());
        await tester.pumpAndSettle();

        expect(find.byType(TrSidebar), findsOneWidget);
        // ignore: deprecated_member_use
        expect(find.byType(TrExpandableSideMenu), findsNothing);
        expect(find.byTooltip('Ocultar menu'), findsOneWidget);

        await tester.tap(find.byTooltip('Ocultar menu'));
        await tester.pumpAndSettle();

        expect(find.byType(TrSidebar), findsNothing);
        expect(find.byTooltip('Mostrar menu'), findsOneWidget);
        expect(tester.getSize(find.byType(HomePage)).width, 1280.0);

        await tester.tap(find.byTooltip('Mostrar menu'));
        await tester.pumpAndSettle();

        expect(find.byType(TrSidebar), findsOneWidget);
        expect(find.byTooltip('Ocultar menu'), findsOneWidget);
        expect(tester.getSize(find.byType(HomePage)).width, lessThan(1280.0));
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-002 — Desktop (1280x800): barra superior minimalista mantém botões de menu e tema lado a lado à esquerda e alterna tema',
      (tester) async {
        setViewport(tester, const Size(1280, 800));

        await tester.pumpWidget(const TramaUIExampleApp());
        await tester.pumpAndSettle();

        final menuRectAntes = tester.getRect(find.byTooltip('Ocultar menu'));
        final themeRectAntes = tester.getRect(
          find.byTooltip('Tema claro - Clique para escuro'),
        );

        expect(themeRectAntes.left, greaterThanOrEqualTo(menuRectAntes.right));
        expect(
          (themeRectAntes.center.dy - menuRectAntes.center.dy).abs(),
          lessThanOrEqualTo(4.0),
        );
        expect(themeRectAntes.right, lessThan(640.0));

        await tester.tap(find.byTooltip('Ocultar menu'));
        await tester.pumpAndSettle();

        final menuRectDepois = tester.getRect(find.byTooltip('Mostrar menu'));
        final themeRectDepois = tester.getRect(
          find.byTooltip('Tema claro - Clique para escuro'),
        );

        expect(menuRectDepois.top, menuRectAntes.top);
        expect(themeRectDepois.top, themeRectAntes.top);
        expect(
          themeRectDepois.left - menuRectDepois.right,
          themeRectAntes.left - menuRectAntes.right,
        );

        await tester.tap(find.byTooltip('Tema claro - Clique para escuro'));
        await tester.pumpAndSettle();
        expect(
          Theme.of(tester.element(find.byType(HomePage))).brightness,
          Brightness.dark,
        );

        await tester.tap(find.byTooltip('Tema escuro - Clique para claro'));
        await tester.pumpAndSettle();
        expect(
          Theme.of(tester.element(find.byType(HomePage))).brightness,
          Brightness.light,
        );
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-003 — Desktop (1280x800): atalho Ctrl+K reabre sidebar oculta automaticamente e foca o campo de busca',
      (tester) async {
        setViewport(tester, const Size(1280, 800));

        await tester.pumpWidget(const TramaUIExampleApp());
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Ocultar menu'));
        await tester.pumpAndSettle();
        expect(find.byType(TrSidebar), findsNothing);

        await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
        try {
          await tester.sendKeyDownEvent(LogicalKeyboardKey.keyK);
          try {
            await tester.pump();
          } finally {
            await tester.sendKeyUpEvent(LogicalKeyboardKey.keyK);
          }
        } finally {
          await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
        }
        await tester.pumpAndSettle();

        expect(find.byType(TrSidebar), findsOneWidget);
        expect(find.byTooltip('Ocultar menu'), findsOneWidget);

        final editableText = tester.widget<EditableText>(
          find.descendant(
            of: find.byType(TrSidebar),
            matching: find.byType(EditableText),
          ),
        );
        expect(editableText.focusNode.hasFocus, isTrue);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-004 — Desktop (1280x800): busca expande grupos recolhidos com match, tolera termo sem resultado e restaura expansão ao limpar',
      (tester) async {
        setViewport(tester, const Size(1280, 800));

        await tester.pumpWidget(const TramaUIExampleApp());
        await tester.pumpAndSettle();

        final sidebarController = tester
            .widget<TrSidebar>(find.byType(TrSidebar))
            .controller!;
        expect(sidebarController.isGroupExpanded('intro'), isTrue);

        await tester.tap(
          find.descendant(
            of: find.byType(TrSidebar),
            matching: find.text('Introdução'),
          ),
        );
        await tester.pumpAndSettle();
        expect(sidebarController.isGroupExpanded('intro'), isFalse);

        final searchField = find.descendant(
          of: find.byType(TrSidebar),
          matching: find.byType(TextField),
        );

        await tester.enterText(searchField, 'Bem-vindo');
        await tester.pumpAndSettle();

        expect(sidebarController.isGroupExpanded('intro'), isTrue);
        expect(
          find.descendant(
            of: find.descendant(
              of: find.byType(TrSidebar),
              matching: find.byType(ListView),
            ),
            matching: find.text('Bem-vindo'),
          ),
          findsOneWidget,
        );

        await tester.enterText(searchField, 'zzzz-sem-match');
        await tester.pumpAndSettle();

        expect(find.text('Nenhum item encontrado'), findsOneWidget);

        await tester.tap(findTrIcon(TrIcons.close));
        await tester.pumpAndSettle();

        final restoredSidebar = tester.widget<TrSidebar>(
          find.byType(TrSidebar),
        );
        expect(restoredSidebar.groups.length, 14);
        expect(sidebarController.isGroupExpanded('intro'), isFalse);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-005 — Compacto (360x640): Abrir menu exibe Drawer com TrSidebar e busca; selecionar item navega e fecha sem overflow',
      (tester) async {
        setViewport(tester, const Size(360, 640));

        await tester.pumpWidget(const TramaUIExampleApp());
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Abrir menu'));
        await tester.pumpAndSettle();

        expect(find.byType(Drawer), findsOneWidget);
        expect(
          find.descendant(
            of: find.byType(Drawer),
            matching: find.byType(TrSidebar),
          ),
          findsOneWidget,
        );

        final drawerSearchField = find.descendant(
          of: find.byType(Drawer),
          matching: find.byType(TextField),
        );
        await tester.enterText(drawerSearchField, 'alert');
        await tester.pumpAndSettle();

        await tester.tap(
          find.descendant(
            of: find.byType(Drawer),
            matching: find.text('Alert'),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(Drawer), findsNothing);
        expect(find.text('Visão Geral'), findsWidgets);
        expect(find.byType(TrAlert), findsAtLeastNWidgets(1));
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-006 — Compacto (360x640): sidebar não renderiza inline, tooltips desktop não aparecem e busca sem match no Drawer não causa overflow',
      (tester) async {
        setViewport(tester, const Size(360, 640));

        await tester.pumpWidget(const TramaUIExampleApp());
        await tester.pumpAndSettle();

        expect(find.byType(TrSidebar), findsNothing);
        expect(find.byTooltip('Ocultar menu'), findsNothing);
        expect(find.byTooltip('Mostrar menu'), findsNothing);
        expect(find.byTooltip('Abrir menu'), findsOneWidget);

        await tester.tap(find.byTooltip('Abrir menu'));
        await tester.pumpAndSettle();

        final drawerSearchField = find.descendant(
          of: find.byType(Drawer),
          matching: find.byType(TextField),
        );
        await tester.enterText(drawerSearchField, 'nao-existe-xyz');
        await tester.pumpAndSettle();

        expect(find.byType(Drawer), findsOneWidget);
        expect(find.text('Nenhum item encontrado'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
