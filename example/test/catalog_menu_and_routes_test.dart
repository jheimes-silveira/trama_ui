import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/app_router.dart';
import 'package:trama_ui_example/data/models/menu_model.dart';
import 'package:trama_ui_example/presentation/pages/introduction/home_page.dart';

void main() {
  group(
    'CT-019 — Taxonomia do menu lateral do catálogo example/: 8 categorias, 49 componentes e exclusivos',
    () {
      test(
        'getMenuSections() expõe as 8 categorias temáticas + 5 seções complementares com os 49 componentes e exclusivos',
        () {
          final sections = getMenuSections();
          final byId = <String, MenuSectionModel>{
            for (final section in sections) section.id: section,
          };

          // 5 seções complementares
          expect(
            byId.keys,
            containsAll(<String>[
              'intro',
              'fundamentos',
              'iconografia',
              'especializados',
              'exemplos',
            ]),
          );

          // 8 categorias temáticas canônicas
          expect(
            byId.keys,
            containsAll(<String>[
              'foundation',
              'layout',
              'feedback',
              'overlay',
              'tile',
              'data-presentation',
              'form',
              'navigation',
            ]),
          );

          // 49 componentes novos nas categorias (1, 3, 2, 8, 4, 1, 7, 17, 6).
          // Utilitários internos (focused-outline, portal, tappable) são
          // excluídos do menu por não serem componentes de consumidor final.
          const expectedNewByCategory = <String, List<String>>{
            'foundation': [
              'collapsible',
            ],
            'layout': ['divider', 'resizable', 'scaffold'],
            'feedback': ['alert', 'progress'],
            'overlay': [
              'dialog',
              'sheet',
              'persistent-sheet',
              'toast',
              'popover',
              'popover-menu',
              'context-menu',
              'tooltip',
            ],
            'tile': [
              'tile',
              'tile-group',
              'select-tile-group',
              'select-menu-tile',
            ],
            'containers': [
              'card',
            ],
            'data-presentation': [
              'accordion',
              'avatar',
              'badge',
              'calendar',
              'item',
              'item-group',
              'line-calendar',
            ],
            'form': [
              'autocomplete',
              'button',
              'checkbox',
              'date-field',
              'label',
              'multi-select',
              'otp-field',
              'picker',
              'radio',
              'select',
              'select-group',
              'slider',
              'switch',
              'text-field',
              'text-form-field',
              'time-field',
              'time-picker',
            ],
            'navigation': [
              'bottom-navigation-bar',
              'breadcrumb',
              'header',
              'pagination',
              'sidebar',
              'tabs',
            ],
          };

          var totalNew = 0;
          for (final entry in expectedNewByCategory.entries) {
            final section = byId[entry.key]!;
            final itemIds = section.items.map((item) => item.id).toSet();
            for (final expectedId in entry.value) {
              expect(
                itemIds,
                contains(expectedId),
                reason:
                    'Componente "$expectedId" ausente na categoria "${entry.key}".',
              );
              totalNew++;
            }
          }
          expect(totalNew, equals(49));

          // Alocação de exclusivos pré-existentes
          expect(
            byId['feedback']!.items.map((i) => i.id),
            containsAll(<String>['skeleton', 'empty-state']),
          );
          expect(
            byId['data-presentation']!.items.map((i) => i.id),
            contains('carousel'),
          );
          expect(
            byId['especializados']!.items.map((i) => i.id),
            containsAll(<String>['data-table', 'timeline', 'pdf-viewer']),
          );
        },
      );
    },
  );

  group(
    'CT-020 — Integridade de rotas do catálogo, ausência de grupos legados e fallback de rota desconhecida',
    () {
      test(
        'Zero IDs duplicados, ausência de grupos legados proibidos e mapeamento bidirecional íntegro em RouteMapping',
        () {
          final sections = getMenuSections();
          final sectionIds = sections.map((s) => s.id).toList();

          expect(sectionIds.toSet().length, equals(sectionIds.length));
          for (final forbidden in const <String>[
            'botoes',
            'inputs',
            'listas',
          ]) {
            expect(sectionIds, isNot(contains(forbidden)));
          }

          final seenItemIds = <String>{};
          for (final section in sections) {
            for (final item in section.items) {
              expect(
                seenItemIds.add(item.id),
                isTrue,
                reason: 'ID de item duplicado: ${item.id}',
              );

              final path = RouteMapping.getPath(item.id);
              expect(
                path,
                isNotNull,
                reason: 'Item "${item.id}" sem rota em RouteMapping.',
              );
              expect(
                RouteMapping.getId('/$path'),
                equals(item.id),
                reason:
                    'Mapeamento bidirecional quebrado para "${item.id}" -> "/$path".',
              );
            }
          }
        },
      );

      testWidgets(
        'Navegar para rota desconhecida redireciona com segurança para HomePage sem exceção',
        (tester) async {
          tester.view.physicalSize = const Size(1280, 800);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          final router = createAppRouter(
            themeModeBuilder: () => ThemeMode.light,
            onThemeModeChanged: () {},
          );
          addTearDown(router.dispose);

          await tester.pumpWidget(
            MaterialApp.router(
              theme: TrTheme.light(),
              darkTheme: TrTheme.dark(),
              routerConfig: router,
            ),
          );
          await tester.pumpAndSettle();

          router.go('/componente-que-nao-existe');
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.byType(HomePage), findsOneWidget);
        },
      );
    },
  );
}
