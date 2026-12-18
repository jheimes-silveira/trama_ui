import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/overlay/context_menu/context_menu_page.dart';
import 'package:trama_ui_example/presentation/pages/overlay/dialog/dialog_page.dart';
import 'package:trama_ui_example/presentation/pages/overlay/persistent_sheet/persistent_sheet_page.dart';
import 'package:trama_ui_example/presentation/pages/overlay/popover_menu/popover_menu_page.dart';
import 'package:trama_ui_example/presentation/pages/overlay/popover/popover_page.dart';
import 'package:trama_ui_example/presentation/pages/overlay/sheet/sheet_page.dart';
import 'package:trama_ui_example/presentation/pages/overlay/toast/toast_page.dart';
import 'package:trama_ui_example/presentation/pages/overlay/tooltip/tooltip_page.dart';
import 'package:trama_ui_example/presentation/pages/tile/select_menu_tile/select_menu_tile_page.dart';
import 'package:trama_ui_example/presentation/pages/tile/select_tile_group/select_tile_group_page.dart';
import 'package:trama_ui_example/presentation/pages/tile/tile_group/tile_group_page.dart';
import 'package:trama_ui_example/presentation/pages/tile/tile/tile_page.dart';
import 'package:trama_ui_example/presentation/widgets/component_doc_tabs_scaffold.dart';

/// Estados de construção das páginas documentais da Onda 3 (overlay/tile).
typedef _Wave3Page = ({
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

List<_Wave3Page> _buildWave3Pages() {
  return <_Wave3Page>[
    (name: 'ContextMenuPage', build: (id) => ContextMenuPage(initialTabId: id)),
    (name: 'DialogPage', build: (id) => DialogPage(initialTabId: id)),
    (
      name: 'PersistentSheetPage',
      build: (id) => PersistentSheetPage(initialTabId: id),
    ),
    (name: 'PopoverPage', build: (id) => PopoverPage(initialTabId: id)),
    (name: 'PopoverMenuPage', build: (id) => PopoverMenuPage(initialTabId: id)),
    (name: 'SheetPage', build: (id) => SheetPage(initialTabId: id)),
    (name: 'ToastPage', build: (id) => ToastPage(initialTabId: id)),
    (name: 'TooltipPage', build: (id) => TooltipPage(initialTabId: id)),
    (
      name: 'SelectMenuTilePage',
      build: (id) => SelectMenuTilePage(initialTabId: id),
    ),
    (
      name: 'SelectTileGroupPage',
      build: (id) => SelectTileGroupPage(initialTabId: id),
    ),
    (name: 'TilePage', build: (id) => TilePage(initialTabId: id)),
    (name: 'TileGroupPage', build: (id) => TileGroupPage(initialTabId: id)),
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
/// Evita travar em animações contínuas que fariam `pumpAndSettle` estourar o
/// timeout em componentes com overlays ou animações de destaque.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 30; i++) {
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
    'T3-CT-001 — Onda 3 renderiza as 5 abas padrão em tema claro e escuro',
    () {
      testWidgets('wave3_overlay_tile_render_5_tabs_light_dark', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final pages = _buildWave3Pages();
        expect(pages, hasLength(12));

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
    'T3-CT-002 — Desmontagem segura de overlay/tile sem vazamento de Ticker',
    () {
      testWidgets('wave3_overlay_tile_dispose_without_ticker_leak', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final pages = _buildWave3Pages();

        for (final page in pages) {
          final errors = <FlutterErrorDetails>[];
          final originalOnError = FlutterError.onError;
          FlutterError.onError = errors.add;
          addTearDown(() => FlutterError.onError = originalOnError);

          // Monta a página já na aba Storybook para exercitar overlays/controllers.
          await tester.pumpWidget(
            _wrap(page.build('storybook'), Brightness.light),
          );
          await _settle(tester);

          expect(
            tester.takeException(),
            isNull,
            reason: '${page.name} lançou exceção ao montar na aba Storybook',
          );

          // Substitui a raiz por um widget vazio para desmontar a página.
          await tester.pumpWidget(const SizedBox.shrink());
          await _settle(tester);

          expect(
            tester.takeException(),
            isNull,
            reason: '${page.name} lançou exceção ao desmontar',
          );

          final tickerErrors = errors.where(
            (details) =>
                details.exceptionAsString().contains('A Ticker was active') ||
                details.exceptionAsString().contains(
                  'setState() called after dispose()',
                ),
          );
          expect(
            tickerErrors,
            isEmpty,
            reason: '${page.name} vazou Ticker ou chamou setState após dispose',
          );
        }
      });
    },
  );
}
