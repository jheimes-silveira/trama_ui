import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/src/components/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'package:trama_ui/src/components/pagination/pagination.dart';
import 'package:trama_ui/trama_ui.dart'
    hide
        TrBottomNavigationBar,
        TrBottomNavigationBarItem,
        TrPagination;

import '../helpers/test_app.dart';

void main() {
  group('Onda 4 — Navigation (CT-013 & CT-014)', () {
    testWidgets(
      'CT-013: Navegação interativa nos 6 componentes da Onda 4',
      (tester) async {
        var bottomNavIndex = 0;
        var selectedTabIndex = 0;
        final paginationPages = <int>[];
        var breadcrumbCatalogTapped = false;
        var headerPrefixTapped = false;
        var headerSuffixTapped = false;
        final sidebarController = TrSidebarController(
          initiallyExpanded: true,
          expandedGroups: {'main'},
        );
        addTearDown(sidebarController.dispose);

        await tester.pumpWidget(
          buildTestApp(
            child: Scaffold(
              body: StatefulBuilder(
                builder: (context, setState) {
                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TrHeader.nested(
                          title: const Text('Detalhes'),
                          prefixes: [
                            TrHeaderAction.back(
                              onPress: () => headerPrefixTapped = true,
                            ),
                          ],
                          suffixes: [
                            TrHeaderAction(
                              icon: TrIcons.menu,
                              semanticsLabel: 'Configurações',
                              onPress: () => headerSuffixTapped = true,
                            ),
                          ],
                        ),
                        TrBreadcrumb(
                          children: [
                            TrBreadcrumbItem(
                              child: const Text('Home'),
                              onPress: () {},
                            ),
                            TrBreadcrumbItem(
                              child: const Text('Catálogo'),
                              onPress: () => breadcrumbCatalogTapped = true,
                            ),
                            const TrBreadcrumbItem(
                              child: Text('Formulários'),
                              current: true,
                            ),
                          ],
                        ),
                        TrTabs(
                          initialIndex: 0,
                          onChange: (index) {
                            setState(() => selectedTabIndex = index);
                          },
                          children: const [
                            TrTabEntry(
                              label: Text('Geral'),
                              child: Text('Conteúdo Geral'),
                            ),
                            TrTabEntry(
                              label: Text('Detalhes'),
                              child: Text('Conteúdo de Detalhes'),
                            ),
                            TrTabEntry(
                              label: Text('Configurações'),
                              child: Text('Conteúdo de Configurações'),
                            ),
                          ],
                        ),
                        TrPagination(
                          totalPages: 5,
                          initialPage: 1,
                          onPageChanged: paginationPages.add,
                        ),
                        SizedBox(
                          height: 200,
                          child: Row(
                            children: [
                              TrSidebar(
                                controller: sidebarController,
                                header: const Text('Menu'),
                                footer: const Text('v1.0'),
                                groups: [
                                  TrSidebarGroup(
                                    id: 'main',
                                    label: 'Principal',
                                    children: [
                                      TrSidebarItem(
                                        label: 'Dashboard',
                                        icon: TrIcons.home,
                                        selected: true,
                                        onPress: () {},
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        TrBottomNavigationBar(
                          index: bottomNavIndex,
                          onChange: (i) => setState(() => bottomNavIndex = i),
                          children: [
                            TrBottomNavigationBarItem(
                              icon: TrIcons.home,
                              label: 'Início',
                            ),
                            TrBottomNavigationBarItem(
                              icon: TrIcons.search,
                              label: 'Busca',
                            ),
                            TrBottomNavigationBarItem(
                              icon: TrIcons.user,
                              label: 'Perfil',
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        );

        // 1. Tocar no item 'Perfil' (índice 2) do TrBottomNavigationBar.
        await tester.ensureVisible(find.text('Perfil'));
        await tester.tap(find.text('Perfil'));
        await tester.pumpAndSettle();
        expect(bottomNavIndex, 2);

        // 2. Tocar na aba 'Detalhes' (índice 1) do TrTabs e verificar o painel.
        await tester.ensureVisible(find.text('Detalhes').last);
        await tester.tap(find.text('Detalhes').last);
        await tester.pumpAndSettle();
        expect(selectedTabIndex, 1);
        expect(find.text('Conteúdo de Detalhes'), findsOneWidget);

        // 3. Tocar em 'Próxima' e depois na página '4' do TrPagination.
        await tester.ensureVisible(find.text('Próxima'));
        await tester.tap(find.text('Próxima'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('4'));
        await tester.pumpAndSettle();
        expect(paginationPages, [2, 4]);

        // 4. Tocar no item intermediário 'Catálogo' do TrBreadcrumb,
        // acionar prefix/suffix de TrHeader e alternar grupo/colapso em TrSidebar.
        await tester.ensureVisible(find.text('Catálogo'));
        await tester.tap(find.text('Catálogo'));
        await tester.pumpAndSettle();
        expect(breadcrumbCatalogTapped, isTrue);

        await tester.ensureVisible(find.bySemanticsLabel('Voltar').first);
        await tester.tap(find.bySemanticsLabel('Voltar').first);
        await tester.tap(find.bySemanticsLabel('Configurações').first);
        await tester.pumpAndSettle();
        expect(headerPrefixTapped, isTrue);
        expect(headerSuffixTapped, isTrue);

        expect(sidebarController.isGroupExpanded('main'), isTrue);
        await tester.ensureVisible(find.text('Principal'));
        await tester.tap(find.text('Principal'));
        await tester.pumpAndSettle();
        expect(sidebarController.isGroupExpanded('main'), isFalse);

        sidebarController.toggle();
        await tester.pumpAndSettle();
        expect(sidebarController.expanded, isFalse);
      },
    );

    testWidgets(
      'CT-014: Limites de borda em TrPagination, TrTabs desabilitadas e re-seleção em TrBottomNavigationBar',
      (tester) async {
        final paginationController = TrPaginationController(
          totalPages: 3,
          initialPage: 1,
        );
        addTearDown(paginationController.dispose);

        final paginationCalls = <int>[];
        final tabCalls = <int>[];
        var bottomNavIndex = 0;

        await tester.pumpWidget(
          buildTestApp(
            child: Scaffold(
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TrPagination(
                    controller: paginationController,
                    onPageChanged: paginationCalls.add,
                  ),
                  TrTabs(
                    initialIndex: 0,
                    onChange: tabCalls.add,
                    children: const [
                      TrTabEntry(
                        label: Text('Geral'),
                        child: Text('Painel Geral'),
                      ),
                      TrTabEntry(
                        label: Text('Bloqueada'),
                        enabled: false,
                        child: Text('Painel Bloqueado'),
                      ),
                      TrTabEntry(
                        label: Text('Extra'),
                        child: Text('Painel Extra'),
                      ),
                    ],
                  ),
                  TrBottomNavigationBar(
                    index: bottomNavIndex,
                    onChange: (i) => bottomNavIndex = i,
                    children: [
                      TrBottomNavigationBarItem(
                        icon: TrIcons.home,
                        label: 'Início',
                      ),
                      TrBottomNavigationBarItem(
                        icon: TrIcons.search,
                        label: 'Busca',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );

        // 1. Tocar em 'Anterior' na página 1.
        await tester.tap(find.text('Anterior'));
        await tester.pumpAndSettle();
        expect(paginationCalls, isEmpty);
        expect(paginationController.page, 1);

        // 2. Posicionar na página 3 de 3 e tocar em 'Próxima'.
        paginationController.goTo(3);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Próxima'));
        await tester.pumpAndSettle();
        expect(paginationCalls, isEmpty);
        expect(paginationController.page, 3);

        // 3. Tocar na aba desabilitada índice 1 de TrTabs.
        await tester.tap(find.text('Bloqueada'));
        await tester.pumpAndSettle();
        expect(tabCalls, isEmpty);
        expect(find.text('Painel Geral'), findsOneWidget);
        expect(find.text('Painel Bloqueado'), findsNothing);

        // 4. Tocar novamente no item ativo índice 0 de TrBottomNavigationBar.
        await tester.tap(find.text('Início'));
        await tester.pumpAndSettle();
        expect(bottomNavIndex, 0);
      },
    );

    testWidgets(
      'TrTabs suporta navegação por teclado pulando abas desabilitadas',
      (tester) async {
        final controller = TrTabsController(length: 3, initialIndex: 0);
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          buildTestApp(
            child: Scaffold(
              body: TrTabs(
                controller: controller,
                children: const [
                  TrTabEntry(label: Text('Um'), child: Text('Painel 1')),
                  TrTabEntry(
                    label: Text('Dois'),
                    enabled: false,
                    child: Text('Painel 2'),
                  ),
                  TrTabEntry(label: Text('Três'), child: Text('Painel 3')),
                ],
              ),
            ),
          ),
        );

        final focusFinder = find.descendant(
          of: find.byType(TrTabs),
          matching: find.byType(Focus),
        );
        final focusWidget = tester.widget<Focus>(focusFinder.first);
        focusWidget.focusNode?.requestFocus();
        await tester.pump();

        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pumpAndSettle();
        expect(controller.index, 2);
        expect(find.text('Painel 3'), findsOneWidget);
      },
    );

    test('Estilos da Onda 4 suportam inherit, copyWith e lerp', () {
      final light = TrTheme.light().extension<TrTheme>()!;
      final dark = TrTheme.dark().extension<TrTheme>()!;

      final bnbA = TrBottomNavigationBarStyle.inherit(light);
      final bnbB = TrBottomNavigationBarStyle.inherit(dark);
      expect(bnbA.copyWith(minHeight: 72).minHeight, 72);
      expect(TrBottomNavigationBarStyle.lerp(bnbA, bnbB, 0.5), isNotNull);

      final bcA = TrBreadcrumbStyle.inherit(light);
      final bcB = TrBreadcrumbStyle.inherit(dark);
      expect(bcA.copyWith(separatorSize: 18).separatorSize, 18);
      expect(TrBreadcrumbStyle.lerp(bcA, bcB, 0.5), isNotNull);

      final hdrA = TrHeaderStyle.inherit(light);
      final hdrB = TrHeaderStyle.inherit(dark);
      expect(hdrA.copyWith(minHeight: 64).minHeight, 64);
      expect(TrHeaderStyle.lerp(hdrA, hdrB, 0.5), isNotNull);

      final pagA = TrPaginationStyle.inherit(light);
      final pagB = TrPaginationStyle.inherit(dark);
      expect(pagA.copyWith(minItemSize: 40).minItemSize, 40);
      expect(TrPaginationStyle.lerp(pagA, pagB, 0.5), isNotNull);

      final sbA = TrSidebarStyle.inherit(light);
      final sbB = TrSidebarStyle.inherit(dark);
      expect(sbA.copyWith(expandedWidth: 300).expandedWidth, 300);
      expect(TrSidebarStyle.lerp(sbA, sbB, 0.5), isNotNull);

      final tabsA = TrTabsStyle.inherit(light);
      final tabsB = TrTabsStyle.inherit(dark);
      expect(tabsA.copyWith(contentSpacing: 20).contentSpacing, 20);
      expect(TrTabsStyle.lerp(tabsA, tabsB, 0.5), isNotNull);
    });
  });
}
