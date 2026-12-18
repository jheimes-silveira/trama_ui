import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/src/components/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'package:trama_ui/src/components/pagination/pagination.dart';
import 'package:trama_ui/trama_ui.dart'
    hide TrBottomNavigationBar, TrBottomNavigationBarItem, TrPagination;

import '../helpers/test_app.dart';

void main() {
  group('Onda 4 — Navigation (CT-013 & CT-014)', () {
    testWidgets('CT-013: Navegação interativa nos 6 componentes da Onda 4', (
      tester,
    ) async {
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
                              // Harness legado de 200px: sem o campo de busca
                              // (spec T3) para manter o viewport da lista.
                              searchEnabled: false,
                              header: const Text('Menu'),
                              footer: const Text('v1.0'),
                              groups: [
                                TrSidebarGroup(
                                  id: 'main',
                                  label: 'Principal',
                                  children: [
                                    TrSidebarItem(
                                      id: 'dashboard',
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
    });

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

  group('TrSidebar desktop T3 (CT-006..CT-009, CT-017, CT-018, CT-032)', () {
    testWidgets('CT-006: grupo_expansivel_alterna_sem_navegar', (tester) async {
      final selecoes = <String>[];
      final controller = TrSidebarController(
        initiallyExpanded: true,
        expandedGroups: <String>{},
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        buildTestApp(
          child: Scaffold(
            body: Row(
              children: [
                TrSidebar(
                  controller: controller,
                  onDestinationSelected: selecoes.add,
                  groups: const [
                    TrSidebarGroup(
                      id: 'atendimento',
                      label: 'Atendimento',
                      mode: TrSidebarGroupMode.expandable,
                      initiallyExpanded: false,
                      children: [
                        TrSidebarItem(
                          id: 'fila',
                          label: 'Fila',
                          icon: TrIcons.home,
                        ),
                        TrSidebarItem(
                          id: 'conversas',
                          label: 'Conversas',
                          icon: TrIcons.chat,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Grupo inicia recolhido: folhas não visíveis.
      // (TrCollapsible recolhido mantém os filhos na árvore clipados,
      //  excluindo-os da semântica — verificamos a flag `excluding` do
      //  ExcludeSemantics, pois bySemanticsLabel casa o widget Semantics
      //  independentemente da exclusão.)
      bool leafExcluded(String label) {
        final finder = find.ancestor(
          of: find.text(label),
          matching: find.byType(ExcludeSemantics),
        );
        return tester.widget<ExcludeSemantics>(finder.first).excluding;
      }

      expect(controller.isGroupExpanded('atendimento'), isFalse);
      expect(leafExcluded('Fila'), isTrue);
      expect(leafExcluded('Conversas'), isTrue);

      // 1º tap: expande, sem navegar
      await tester.tap(find.text('Atendimento'));
      await tester.pumpAndSettle();

      expect(controller.isGroupExpanded('atendimento'), isTrue);
      expect(find.text('Fila'), findsOneWidget);
      expect(find.text('Conversas'), findsOneWidget);
      expect(leafExcluded('Fila'), isFalse);
      expect(selecoes, isEmpty);

      // 2º tap: recolhe, sem navegar
      await tester.tap(find.text('Atendimento'));
      await tester.pumpAndSettle();

      expect(controller.isGroupExpanded('atendimento'), isFalse);
      expect(leafExcluded('Fila'), isTrue);
      expect(leafExcluded('Conversas'), isTrue);
      expect(selecoes, isEmpty);
    });

    testWidgets('CT-007: grupo_navegavel_navega_sem_expandir', (tester) async {
      final selecoes = <String>[];
      final controller = TrSidebarController(
        initiallyExpanded: true,
        expandedGroups: <String>{},
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        buildTestApp(
          child: Scaffold(
            body: Row(
              children: [
                TrSidebar(
                  controller: controller,
                  onDestinationSelected: selecoes.add,
                  groups: const [
                    TrSidebarGroup(
                      id: 'navegavel',
                      label: 'Navegável',
                      mode: TrSidebarGroupMode.navigable,
                      destinationId: 'destino-navegavel',
                      initiallyExpanded: false,
                      children: [
                        TrSidebarItem(
                          id: 'item1',
                          label: 'Item 1',
                          icon: TrIcons.home,
                        ),
                      ],
                    ),
                    TrSidebarGroup(
                      id: 'semDestino',
                      label: 'Sem Destino',
                      mode: TrSidebarGroupMode.navigable,
                      initiallyExpanded: false,
                      children: [
                        TrSidebarItem(
                          id: 'item2',
                          label: 'Item 2',
                          icon: TrIcons.home,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Tap no grupo navegável com destinationId
      await tester.tap(find.text('Navegável'));
      await tester.pumpAndSettle();

      expect(selecoes, ['destino-navegavel']);
      expect(controller.isGroupExpanded('navegavel'), isFalse);

      // Tap no grupo navegável sem destinationId (inerte)
      await tester.tap(find.text('Sem Destino'));
      await tester.pumpAndSettle();

      // Nenhuma nova seleção emitida
      expect(selecoes, ['destino-navegavel']);
      expect(controller.isGroupExpanded('semDestino'), isFalse);
    });

    testWidgets('CT-008: destino_corrente_destacado_e_migra', (tester) async {
      final selecoes = <String>[];
      var currentDestinationId = 'fila';

      await tester.pumpWidget(
        buildTestApp(
          child: StatefulBuilder(
            builder: (context, setState) {
              return Scaffold(
                body: Row(
                  children: [
                    TrSidebar(
                      currentDestinationId: currentDestinationId,
                      onDestinationSelected: (id) {
                        selecoes.add(id);
                        // Harness confirma o novo destino
                        setState(() => currentDestinationId = id);
                      },
                      groups: const [
                        TrSidebarGroup(
                          id: 'main',
                          label: 'Principal',
                          children: [
                            TrSidebarItem(
                              id: 'fila',
                              label: 'Fila',
                              icon: TrIcons.home,
                            ),
                            TrSidebarItem(
                              id: 'conversas',
                              label: 'Conversas',
                              icon: TrIcons.chat,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Nó de semântica do tile (o Semantics com o label), não o do Text.
      nodeFor(String label) {
        final finder = find.ancestor(
          of: find.text(label),
          matching: find.byWidgetPredicate(
            (w) => w is Semantics && w.properties.label == label,
          ),
        );
        return tester.getSemantics(finder.first);
      }

      // Verificar selected inicial: fila
      expect(
        nodeFor('Fila').flagsCollection.isSelected.toString(),
        contains('isTrue'),
      );
      expect(
        nodeFor('Conversas').flagsCollection.isSelected.toString(),
        contains('isFalse'),
      );

      // Tap em conversas
      await tester.tap(find.text('Conversas'));
      await tester.pumpAndSettle();

      expect(selecoes, ['conversas']);

      // Verificar migração do destaque: conversas selected, fila não
      expect(
        nodeFor('Fila').flagsCollection.isSelected.toString(),
        contains('isFalse'),
      );
      expect(
        nodeFor('Conversas').flagsCollection.isSelected.toString(),
        contains('isTrue'),
      );
    });

    testWidgets('CT-009: recolhido_tooltip_expandido_sem', (tester) async {
      final controller = TrSidebarController(initiallyExpanded: true);
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        buildTestApp(
          child: Scaffold(
            body: Row(
              children: [
                TrSidebar(
                  controller: controller,
                  groups: const [
                    TrSidebarGroup(
                      id: 'main',
                      label: 'Principal',
                      children: [
                        TrSidebarItem(
                          id: 'dashboard',
                          label: 'Dashboard',
                          icon: TrIcons.home,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Expandido: rótulo visível, sem Tooltip
      expect(find.text('Dashboard'), findsOneWidget);
      expect(find.byType(Tooltip), findsNothing);

      // Recolher
      controller.collapse();
      await tester.pumpAndSettle();

      // Recolhido: rótulo oculto, Tooltip do item deve existir
      expect(find.text('Dashboard'), findsNothing);
      expect(find.byTooltip('Dashboard'), findsOneWidget);

      // Expandir novamente: rótulo restaurado, sem Tooltip do item
      controller.expand();
      await tester.pumpAndSettle();

      expect(find.text('Dashboard'), findsOneWidget);
      expect(find.byTooltip('Dashboard'), findsNothing);
    });

    testWidgets('CT-017: utilitario_oculto_some_no_recolhido', (tester) async {
      final callbacks = <String>[];
      final controller = TrSidebarController(initiallyExpanded: true);
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        buildTestApp(
          child: Scaffold(
            body: Row(
              children: [
                TrSidebar(
                  controller: controller,
                  onUtilityPressed: callbacks.add,
                  utilities: const [
                    TrSidebarUtility(
                      id: 'notificacoes',
                      icon: TrIcons.bell,
                      label: 'Notificações',
                    ),
                    TrSidebarUtility(
                      id: 'telefone',
                      icon: TrIcons.chat,
                      label: 'Telefone',
                      visibleWhenCollapsed: false,
                    ),
                  ],
                  groups: const [
                    TrSidebarGroup(
                      id: 'main',
                      label: 'Principal',
                      children: [
                        TrSidebarItem(
                          id: 'dashboard',
                          label: 'Dashboard',
                          icon: TrIcons.home,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Ambos visíveis no expandido
      expect(find.text('Notificações'), findsOneWidget);
      expect(find.text('Telefone'), findsOneWidget);

      // Tap nos dois
      await tester.tap(find.text('Notificações'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Telefone'));
      await tester.pumpAndSettle();

      expect(callbacks, ['notificacoes', 'telefone']);
      expect(callbacks.length, 2);

      // Recolher
      controller.collapse();
      await tester.pumpAndSettle();

      // No recolhido: notificações visível (ícone), telefone oculto
      // Rótulos não aparecem no recolhido, mas ícones sim
      expect(find.text('Notificações'), findsNothing);
      expect(find.text('Telefone'), findsNothing);

      // Verificar via Semantics: notificações existe, telefone não
      final notificacoesFinder = find.bySemanticsLabel('Notificações');
      final telefoneFinder = find.bySemanticsLabel('Telefone');
      expect(notificacoesFinder, findsOneWidget);
      expect(telefoneFinder, findsNothing);
    });

    testWidgets('CT-018: pausa_reflete_estado_no_rotulo', (tester) async {
      final callbacks = <String>[];

      // Montar com pausa ATIVA
      await tester.pumpWidget(
        buildTestApp(
          child: Scaffold(
            body: Row(
              children: [
                TrSidebar(
                  onUtilityPressed: callbacks.add,
                  utilities: const [
                    TrSidebarUtility(
                      id: 'pausa',
                      icon: TrIcons.hourglass,
                      label: 'Pausar',
                      activeLabel: 'Pausa ativa',
                      active: true,
                    ),
                  ],
                  groups: const [
                    TrSidebarGroup(
                      id: 'main',
                      label: 'Principal',
                      children: [
                        TrSidebarItem(
                          id: 'dashboard',
                          label: 'Dashboard',
                          icon: TrIcons.home,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Ativo: rótulo "Pausa ativa" e selected=true
      expect(find.text('Pausa ativa'), findsOneWidget);
      expect(find.text('Pausar'), findsNothing);

      // Nó do Semantics do tile (label == rótulo exibido).
      String selectedOf(String label) {
        final finder = find.ancestor(
          of: find.text(label),
          matching: find.byWidgetPredicate(
            (w) => w is Semantics && w.properties.label == label,
          ),
        );
        return tester
            .getSemantics(finder.first)
            .flagsCollection
            .isSelected
            .toString();
      }

      expect(selectedOf('Pausa ativa'), contains('isTrue'));

      // Tap emite pausa 1x
      await tester.tap(find.text('Pausa ativa'));
      await tester.pumpAndSettle();
      expect(callbacks, ['pausa']);

      // Montar com pausa INATIVA
      await tester.pumpWidget(
        buildTestApp(
          child: Scaffold(
            body: Row(
              children: [
                TrSidebar(
                  onUtilityPressed: callbacks.add,
                  utilities: const [
                    TrSidebarUtility(
                      id: 'pausa',
                      icon: TrIcons.hourglass,
                      label: 'Pausar',
                      activeLabel: 'Pausa ativa',
                      active: false,
                    ),
                  ],
                  groups: const [
                    TrSidebarGroup(
                      id: 'main',
                      label: 'Principal',
                      children: [
                        TrSidebarItem(
                          id: 'dashboard',
                          label: 'Dashboard',
                          icon: TrIcons.home,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Inativo: rótulo normal, selected=false
      expect(find.text('Pausar'), findsOneWidget);
      expect(find.text('Pausa ativa'), findsNothing);

      expect(selectedOf('Pausar'), contains('isFalse'));
    });

    testWidgets('CT-032: apresenta_exatamente_a_lista', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          child: const Scaffold(
            body: Row(
              children: [
                TrSidebar(
                  groups: [
                    TrSidebarGroup(
                      id: 'main',
                      label: 'Principal',
                      children: [
                        TrSidebarItem(
                          id: 'fila',
                          label: 'Fila',
                          icon: TrIcons.home,
                        ),
                        TrSidebarItem(
                          id: 'conversas',
                          label: 'Conversas',
                          icon: TrIcons.chat,
                          badgeText: '3',
                        ),
                        TrSidebarItem(
                          id: 'relatorios',
                          label: 'Relatórios',
                          icon: TrIcons.fileText,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Células == 3 na ordem
      expect(find.text('Fila'), findsOneWidget);
      expect(find.text('Conversas'), findsOneWidget);
      expect(find.text('Relatórios'), findsOneWidget);

      // Badge "3" só onde fornecido
      expect(find.text('3'), findsOneWidget);
      expect(find.text('Novo'), findsNothing);

      // Nenhum outro selo/contador inventado
      expect(find.text('0'), findsNothing);
      expect(find.text('99'), findsNothing);
    });
  });
}
