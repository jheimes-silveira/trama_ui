import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/app_router.dart';
import 'package:trama_ui_example/presentation/pages/introduction/getting_started_page.dart';
import 'package:trama_ui_example/presentation/pages/introduction/home_page.dart';
import 'package:trama_ui_example/presentation/pages/introduction/principles_page.dart';
import 'package:trama_ui_example/presentation/pages/introduction/tokens_page.dart';
import 'package:trama_ui_example/theme/catalog_theme_preset.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  void setDesktopViewport(WidgetTester tester) {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  GoRouter buildRouter({
    ValueChanged<CatalogThemeId>? onThemeSelected,
  }) {
    var themeMode = ThemeMode.light;
    return createAppRouter(
      themeModeBuilder: () => themeMode,
      onThemeModeChanged: () {
        themeMode = themeMode == ThemeMode.light
            ? ThemeMode.dark
            : ThemeMode.light;
      },
      themeIdBuilder: () => CatalogThemeId.tramaDefault,
      onThemeSelected: onThemeSelected,
    );
  }

  Widget buildHarness(GoRouter router) {
    return MaterialApp.router(
      theme: TrTheme.light(),
      darkTheme: TrTheme.dark(),
      themeMode: ThemeMode.light,
      routerConfig: router,
    );
  }

  testWidgets(
    'CT-001 — /inicio monta a HomePage nova com o H1 preservado no '
    'app real',
    (tester) async {
      setDesktopViewport(tester);
      final router = buildRouter();
      addTearDown(router.dispose);

      await tester.pumpWidget(buildHarness(router));
      await tester.pumpAndSettle();

      // Baseline pré-navegação: fora de /inicio, HomePage e H1 ausentes.
      router.go('/${AppRoutes.principles}');
      await tester.pumpAndSettle();
      expect(router.routerDelegate.currentConfiguration.uri.path,
          '/${AppRoutes.principles}');
      expect(find.byType(HomePage), findsNothing);
      expect(find.text('Bem-vindo ao Trama UI'), findsNothing);

      router.go('/${AppRoutes.home}');
      await tester.pumpAndSettle();

      expect(router.routerDelegate.currentConfiguration.uri.path,
          '/${AppRoutes.home}');
      expect(tester.takeException(), isNull);
      expect(find.byType(HomePage), findsOneWidget);
      expect(find.text('Bem-vindo ao Trama UI'), findsOneWidget);
    },
  );

  testWidgets(
    'CT-002 — As quatro rotas da Introdução montam as quatro '
    'páginas novas (table-driven)',
    (tester) async {
      setDesktopViewport(tester);
      final router = buildRouter();
      addTearDown(router.dispose);

      await tester.pumpWidget(buildHarness(router));
      await tester.pumpAndSettle();

      // Origem distinta de todos os destinos da tabela.
      router.go('/${AppRoutes.principles}');
      await tester.pumpAndSettle();

      const table = <(String, Type)>[
        ('/${AppRoutes.home}', HomePage),
        ('/${AppRoutes.gettingStarted}', GettingStartedPage),
        ('/${AppRoutes.tokens}', TokensPage),
        ('/${AppRoutes.principles}', PrinciplesPage),
      ];

      for (final entry in table) {
        final route = entry.$1;
        final expectedType = entry.$2;

        // Baseline pré-navegação: origem ≠ destino e destino ausente.
        final baselinePath =
            router.routerDelegate.currentConfiguration.uri.path;
        expect(baselinePath, isNot(route),
            reason: 'Baseline deve ser diferente do destino $route');
        expect(find.byType(expectedType), findsNothing,
            reason: 'Destino $expectedType deve estar ausente antes de $route');

        router.go(route);
        await tester.pumpAndSettle();

        final uriPath = router.routerDelegate.currentConfiguration.uri.path;
        expect(uriPath, route);
        expect(tester.takeException(), isNull);
        expect(find.byType(expectedType), findsOneWidget,
            reason: 'Rota $route deve montar $expectedType');
      }
    },
  );

  testWidgets(
    'CT-003 — Router repassa onThemeSelected para HomePage e '
    'TokensPage',
    (tester) async {
      setDesktopViewport(tester);
      final selectedCalls = <CatalogThemeId>[];
      final router = buildRouter(onThemeSelected: selectedCalls.add);
      addTearDown(router.dispose);

      final preset = catalogThemePresets.firstWhere(
        (p) => p.id == CatalogThemeId.editorial,
      );
      expect(preset.name, 'Editorial');

      await tester.pumpWidget(buildHarness(router));
      await tester.pumpAndSettle();

      // Rota /inicio.
      router.go('/${AppRoutes.home}');
      await tester.pumpAndSettle();
      expect(find.byType(HomePage), findsOneWidget);
      expect(selectedCalls, isEmpty,
          reason: 'Baseline: nenhuma chamada antes do toque');

      final homePresetFinder = find.descendant(
        of: find.byType(HomePage),
        matching: find.text(preset.name),
      );
      expect(homePresetFinder, findsOneWidget);
      await tester.ensureVisible(homePresetFinder);
      await tester.pumpAndSettle();
      await tester.tap(homePresetFinder);
      await tester.pumpAndSettle();

      expect(selectedCalls, <CatalogThemeId>[CatalogThemeId.editorial]);
      expect(tester.takeException(), isNull);

      // Rota /tokens: limpa a lista e reafirma baseline vazia.
      selectedCalls.clear();
      router.go('/${AppRoutes.tokens}');
      await tester.pumpAndSettle();
      expect(find.byType(TokensPage), findsOneWidget);
      expect(selectedCalls, isEmpty,
          reason: 'Baseline /tokens: nenhuma chamada antes do toque');

      final tokensPresetFinder = find.descendant(
        of: find.byType(TokensPage),
        matching: find.text(preset.name),
      );
      expect(tokensPresetFinder, findsOneWidget);
      await tester.ensureVisible(tokensPresetFinder);
      await tester.pumpAndSettle();
      await tester.tap(tokensPresetFinder);
      await tester.pumpAndSettle();

      expect(selectedCalls, <CatalogThemeId>[CatalogThemeId.editorial]);
      expect(tester.takeException(), isNull);
    },
  );
}
