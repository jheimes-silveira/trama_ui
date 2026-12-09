import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/app_router.dart';
import 'package:trama_ui_example/data/models/menu_model.dart';
import 'package:trama_ui_example/main.dart';
import 'package:trama_ui_example/presentation/pages/introduction/home_page.dart';
import 'package:trama_ui_example/presentation/widgets/component_doc_tabs_scaffold.dart';
import 'package:trama_ui_example/shell_page.dart';

const List<String> _requiredCategories = <String>[
  'Foundation',
  'Layout',
  'Navigation',
  'Form',
  'Data Presentation',
  'Overlay',
  'Feedback',
  'Tile',
  'Especializados',
];

const List<String> _forbiddenLegacyGroups = <String>[
  'botoes',
  'inputs',
  'listas',
];

const List<String> _wave1Routes = <String>[
  '/components/foundation/collapsible',
  '/components/foundation/focused-outline',
  '/components/foundation/portal',
  '/components/foundation/tappable',
  '/components/layout/divider',
  '/components/layout/resizable',
  '/components/layout/scaffold',
  '/components/feedback/alert',
  '/components/feedback/progress',
];

void main() {
  group(
    'CT-033 — Estrutura do menu lateral Onda 1 e abertura das 9 páginas com abas obrigatórias',
    () {
      testWidgets(
        'MenuModel/ShellPage expõe as 8 categorias canônicas + Especializados, remove grupos legados, usa slug paginacao e abre as 9 rotas da Onda 1',
        (tester) async {
          tester.view.physicalSize = const Size(1440, 900);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          await tester.pumpWidget(const TramaUIExampleApp());
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.byType(DocumentationShellPage), findsOneWidget);
          expect(find.byType(TrSidebar), findsOneWidget);

          // Valida wiring de TrLocalizations no MaterialApp.router de example/.
          final shellContext = tester.element(
            find.byType(DocumentationShellPage),
          );
          expect(
            TrLocalizations.of(shellContext).locale,
            equals(const Locale('pt', 'BR')),
          );

          // Inspeciona as seções declaradas no MenuModel e renderizadas no menu lateral.
          final sidebarWidget = tester.widget<TrSidebar>(
            find.byType(TrSidebar),
          );
          final modelSections = getMenuSections();

          final renderedSectionTitles = sidebarWidget.groups
              .map((group) => group.label)
              .toSet();
          final renderedSectionIds = sidebarWidget.groups
              .map((group) => group.id)
              .toSet();
          final modelSectionTitles = modelSections
              .map((section) => section.title)
              .toSet();
          final modelSectionIds = modelSections
              .map((section) => section.id)
              .toSet();

          for (final category in _requiredCategories) {
            expect(
              modelSectionTitles,
              contains(category),
              reason: 'MenuModel deve declarar categoria "$category"',
            );
            expect(
              renderedSectionTitles,
              contains(category),
              reason: 'ShellPage deve exibir categoria "$category" no menu lateral',
            );
          }

          for (final forbidden in _forbiddenLegacyGroups) {
            expect(
              modelSectionIds,
              isNot(contains(forbidden)),
              reason: 'MenuModel não deve conter grupo legado "$forbidden"',
            );
            expect(
              renderedSectionIds,
              isNot(contains(forbidden)),
              reason: 'ShellPage não deve exibir grupo legado "$forbidden"',
            );
            expect(
              renderedSectionTitles.map((t) => t.toLowerCase()),
              isNot(contains(forbidden)),
              reason:
                  'Títulos do menu lateral não devem conter grupo legado "$forbidden"',
            );
          }

          // Verifica slug de paginação sem acento e ausência de 'paginação'.
          expect(
            AppRoutes.pagination,
            equals('components/navigation/pagination'),
          );
          expect(
            RouteMapping.getPath('pagination'),
            equals('components/navigation/pagination'),
          );
          expect(
            RouteMapping.getId('/components/navigation/pagination'),
            equals('pagination'),
          );
          expect(
            RouteMapping.pathToId.keys,
            isNot(contains('paginação')),
            reason: 'Slug acentuado "paginação" deve ser removido',
          );
          expect(
            RouteMapping.idToPath.values,
            isNot(contains('paginação')),
            reason: 'Slug acentuado "paginação" deve ser removido',
          );

          // Verifica alocação de componentes exclusivos existentes nos grupos corretos.
          final itemsBySectionId = <String, Set<String>>{
            for (final section in modelSections)
              section.id: section.items.map((item) => item.id).toSet(),
          };
          expect(
            itemsBySectionId['feedback'],
            containsAll(<String>['alert', 'progress', 'skeleton', 'empty-state']),
          );
          expect(
            itemsBySectionId['data-presentation'],
            containsAll(<String>['carousel', 'category-chip']),
          );
          expect(
            itemsBySectionId['layout'],
            containsAll(<String>[
              'divider',
              'resizable',
              'scaffold',
            ]),
          );
          expect(
            itemsBySectionId['containers'],
            containsAll(<String>[
              'card',
              'grid-view',
              'layout-grid',
            ]),
          );
          expect(
            itemsBySectionId['form'],
            contains('search-field'),
          );
          expect(
            itemsBySectionId['navigation'],
            containsAll(<String>['step-indicator', 'pagination']),
          );
          expect(
            itemsBySectionId['especializados'],
            containsAll(<String>['data-table', 'timeline', 'pdf-viewer', 'side-menu']),
          );

          // Verifica integridade bidirecional do RouteMapping para todos os itens de menu.
          for (final section in modelSections) {
            for (final item in section.items) {
              final path = RouteMapping.getPath(item.id);
              expect(
                path,
                isNotNull,
                reason: 'Item de menu "${item.id}" deve possuir rota em RouteMapping',
              );
              expect(
                RouteMapping.getId('/$path'),
                equals(item.id),
                reason:
                    'RouteMapping deve ser bidirecional para "${item.id}" <-> "$path"',
              );
            }
          }

          // Itera pelas 9 rotas canônicas da Onda 1 via GoRouter real.
          final appRouter = GoRouter.of(shellContext);
          for (final route in _wave1Routes) {
            appRouter.go(route);
            // Usa frames limitados em vez de `pumpAndSettle`: páginas com
            // animações contínuas intencionais (ex.: TrProgress indeterminado
            // na Onda 1) nunca "settlam" e estourariam o timeout.
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 300));

            expect(
              tester.takeException(),
              isNull,
              reason: 'Rota "$route" deve renderizar sem exceção',
            );
            expect(
              find.text('Visão Geral'),
              findsOneWidget,
              reason: 'Rota "$route" deve exibir aba Visão Geral',
            );
            expect(
              find.text('Código'),
              findsOneWidget,
              reason: 'Rota "$route" deve exibir aba Código',
            );
            expect(
              find.text('Acessibilidade'),
              findsOneWidget,
              reason: 'Rota "$route" deve exibir aba Acessibilidade',
            );
          }
        },
      );

      testWidgets(
        'ShellPage disponibiliza Drawer funcional em viewport compacto (< 900px)',
        (tester) async {
          tester.view.physicalSize = const Size(600, 900);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          await tester.pumpWidget(const TramaUIExampleApp());
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.byTooltip('Abrir menu'), findsOneWidget);

          await tester.tap(find.byTooltip('Abrir menu'));
          await tester.pumpAndSettle();

          expect(find.byType(Drawer), findsOneWidget);
          expect(find.byType(TrSidebar), findsOneWidget);
        },
      );
    },
  );

  group(
    'CT-034 — Redirecionamento de rota inexistente para HomePage e fallback da query ?tab=invalida na página Alert',
    () {
      testWidgets(
        'GoRouter redireciona rotas desconhecidas para HomePage e ?tab=invalida cai na aba 0 (Visão Geral) de TrAlert',
        (tester) async {
          tester.view.physicalSize = const Size(1440, 900);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          await tester.pumpWidget(const TramaUIExampleApp());
          await tester.pumpAndSettle();

          final appRouter = GoRouter.of(
            tester.element(find.byType(DocumentationShellPage)),
          );

          // Rota desconhecida 1: '/rota-inexistente-404' -> HomePage
          appRouter.go('/rota-inexistente-404');
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.byType(HomePage), findsOneWidget);
          expect(find.text('Bem-vindo ao Trama UI'), findsOneWidget);

          // Rota desconhecida 2: '/components/categoria-falsa/widget-falso' -> HomePage
          appRouter.go('/components/categoria-falsa/widget-falso');
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.byType(HomePage), findsOneWidget);
          expect(find.text('Bem-vindo ao Trama UI'), findsOneWidget);

          // Query ?tab=invalida na página Alert -> aba 0 ('Visão Geral') com TrAlert vivo
          appRouter.go('/components/feedback/alert?tab=invalida');
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.byType(TrAlert), findsAtLeastNWidgets(1));
          expect(find.text('Playground Interativo'), findsOneWidget);
          expect(find.text('TrAlert — Código'), findsNothing);
          expect(find.text('TrAlert — Acessibilidade'), findsNothing);
        },
      );

      testWidgets(
        'Rotas de Especializados renderizam a página padronizada de 5 abas sem exceção',
        (tester) async {
          tester.view.physicalSize = const Size(1440, 900);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          await tester.pumpWidget(const TramaUIExampleApp());
          await tester.pumpAndSettle();

          final appRouter = GoRouter.of(
            tester.element(find.byType(DocumentationShellPage)),
          );

          const specializedRoutes = <String>[
            '/${AppRoutes.dataTable}',
            '/${AppRoutes.timeline}',
            '/${AppRoutes.sideMenu}',
            '/${AppRoutes.pdfViewer}',
            '/${AppRoutes.documentViewer}',
            '/${AppRoutes.enterpriseStatus}',
            '/${AppRoutes.fadingNetworkProductImage}',
            '/${AppRoutes.htmlText}',
            '/${AppRoutes.pagedGridView}',
            '/${AppRoutes.productDescriptionWebview}',
            '/${AppRoutes.productImageEmpty}',
          ];

          for (final route in specializedRoutes) {
            appRouter.go(route);
            // Frames limitados: algumas páginas especializadas têm animações
            // contínuas e não "settlam" com pumpAndSettle.
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 300));

            expect(
              tester.takeException(),
              isNull,
              reason: 'Rota "$route" deve renderizar sem exceção',
            );
            expect(
              find.byType(ComponentDocTabsScaffold),
              findsOneWidget,
              reason:
                  'Rota "$route" deve exibir a página padronizada de 5 abas',
            );
          }
        },
      );
    },
  );
}
