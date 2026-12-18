import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/containers/card_page.dart';
import 'package:trama_ui_example/presentation/pages/containers/grid_view_page.dart';
import 'package:trama_ui_example/presentation/pages/containers/layout_grid_page.dart';
import 'package:trama_ui_example/presentation/pages/feedback/alert/alert_page.dart';
import 'package:trama_ui_example/presentation/pages/feedback/empty_state/empty_state_page.dart';
import 'package:trama_ui_example/presentation/pages/feedback/progress/progress_page.dart';
import 'package:trama_ui_example/presentation/pages/feedback/skeleton/skeleton_page.dart';
import 'package:trama_ui_example/presentation/pages/feedback/top_snackbar/top_snackbar_page.dart';
import 'package:trama_ui_example/presentation/pages/layout/divider/divider_page.dart';
import 'package:trama_ui_example/presentation/pages/layout/resizable/resizable_page.dart';
import 'package:trama_ui_example/presentation/pages/layout/scaffold/scaffold_page.dart';
import 'package:trama_ui_example/presentation/widgets/component_doc_tabs_scaffold.dart';

/// Estados de construção das páginas documentais da Onda 1.
typedef _Wave1Page = ({
  String name,
  Widget Function(String? initialTabId) build,
});

const List<String> _expectedTabIds = <String>[
  'overview',
  'variants',
  'code',
  'accessibility',
  'storybook',
];

const List<String> _expectedTabLabels = <String>[
  'Visão Geral',
  'Variantes',
  'Código',
  'Acessibilidade',
  'Storybook',
];

List<_Wave1Page> _buildWave1Pages() {
  return <_Wave1Page>[
    (name: 'CardPage', build: (id) => CardPage(initialTabId: id)),
    (name: 'GridViewPage', build: (id) => GridViewPage(initialTabId: id)),
    (name: 'LayoutGridPage', build: (id) => LayoutGridPage(initialTabId: id)),
    (name: 'DividerPage', build: (id) => DividerPage(initialTabId: id)),
    (name: 'ResizablePage', build: (id) => ResizablePage(initialTabId: id)),
    (name: 'ScaffoldPage', build: (id) => ScaffoldPage(initialTabId: id)),
    (name: 'AlertPage', build: (id) => AlertPage(initialTabId: id)),
    (name: 'ProgressPage', build: (id) => ProgressPage(initialTabId: id)),
    (name: 'TopSnackbarPage', build: (id) => TopSnackbarPage(initialTabId: id)),
    (name: 'EmptyStatePage', build: (id) => EmptyStatePage(initialTabId: id)),
    (name: 'SkeletonPage', build: (id) => SkeletonPage(initialTabId: id)),
  ];
}

Widget _wrap(Widget page, Brightness brightness) {
  return MaterialApp(
    theme: TrTheme.light(),
    darkTheme: TrTheme.dark(),
    themeMode: brightness == Brightness.dark ? ThemeMode.dark : ThemeMode.light,
    home: page,
  );
}

/// Avança frames até a UI parar de agendar novos frames ou até um teto seguro.
///
/// Evita travar em animações contínuas (ex.: shimmer de `TrSkeleton` ou
/// `TrProgress` indeterminado) que fariam `pumpAndSettle` estourar o timeout.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 24; i++) {
    await tester.pump(const Duration(milliseconds: 40));
    if (!tester.binding.hasScheduledFrame) {
      return;
    }
  }
}

Finder _tabLabel(String label) {
  return find.descendant(of: find.byType(TabBar), matching: find.text(label));
}

void main() {
  group(
    'T1-CT-001 — Onda 1 renderiza as 5 abas padrão em tema claro e escuro',
    () {
      testWidgets('wave1_pages_render_5_tabs_light_dark', (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final pages = _buildWave1Pages();
        final brightnesses = <Brightness>[Brightness.light, Brightness.dark];

        for (final page in pages) {
          for (final brightness in brightnesses) {
            await tester.pumpWidget(_wrap(page.build(null), brightness));
            await _settle(tester);

            expect(
              tester.takeException(),
              isNull,
              reason: '${page.name} lançou exceção ao montar em $brightness',
            );

            expect(
              find.byType(ComponentDocTabsScaffold),
              findsOneWidget,
              reason:
                  '${page.name} deve ter exatamente 1 '
                  'ComponentDocTabsScaffold em $brightness',
            );

            final scaffold = tester.widget<ComponentDocTabsScaffold>(
              find.byType(ComponentDocTabsScaffold),
            );
            expect(
              scaffold.tabs.map((tab) => tab.id).toList(),
              equals(_expectedTabIds),
              reason:
                  'IDs das abas de ${page.name} divergem do padrão '
                  'em $brightness',
            );

            final scaffoldContext = tester.element(
              find.byType(ComponentDocTabsScaffold),
            );
            expect(
              Theme.of(scaffoldContext).brightness,
              equals(brightness),
              reason: '${page.name} deve aplicar Brightness.$brightness',
            );

            for (final label in _expectedTabLabels) {
              await tester.tap(_tabLabel(label));
              await _settle(tester);

              expect(
                tester.takeException(),
                isNull,
                reason:
                    '${page.name} lançou exceção ao abrir a aba '
                    '"$label" em $brightness',
              );
            }
          }
        }
      });
    },
  );

  group(
    'T1-CT-002 — Fallback determinístico para índice 0 com ?tab= inválido',
    () {
      testWidgets('wave1_invalid_tab_query_falls_back_to_index_0', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final invalidTabIds = <String>['aba_inexistente', ''];

        final pages = <_Wave1Page>[
          (
            name: 'EmptyStatePage',
            build: (id) => EmptyStatePage(initialTabId: id),
          ),
          (name: 'SkeletonPage', build: (id) => SkeletonPage(initialTabId: id)),
        ];

        for (final page in pages) {
          for (final invalidTabId in invalidTabIds) {
            await tester.pumpWidget(
              _wrap(page.build(invalidTabId), Brightness.light),
            );
            await _settle(tester);

            expect(
              tester.takeException(),
              isNull,
              reason:
                  '${page.name} lançou exceção com '
                  'initialTabId="$invalidTabId"',
            );

            final tabBar = tester.widget<TabBar>(find.byType(TabBar).first);
            expect(
              tabBar.controller?.index,
              equals(0),
              reason:
                  '${page.name} com initialTabId="$invalidTabId" deve '
                  'cair na aba 0 (Visão Geral)',
            );
          }
        }
      });
    },
  );
}
