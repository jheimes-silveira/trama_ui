import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/introduction/home_page.dart';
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

  group('HomePage', () {
    testWidgets(
      'CT-001: H1 exato "Bem-vindo ao Trama UI" renderiza uma única vez sem exceção',
      (tester) async {
        setDesktopViewport(tester);

        await tester.pumpWidget(
          MaterialApp(
            theme: TrTheme.light(),
            darkTheme: TrTheme.dark(),
            home: const HomePage(),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(HomePage), findsOneWidget);
        expect(find.text('Bem-vindo ao Trama UI'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-002: cenário vivo formata CPF para "529.982.247-25" e exibe toast '
      '"Salvo com sucesso" somente após tocar Salvar',
      (tester) async {
        setDesktopViewport(tester);

        await tester.pumpWidget(
          MaterialApp(
            theme: TrTheme.light(),
            darkTheme: TrTheme.dark(),
            home: const HomePage(),
          ),
        );
        await tester.pumpAndSettle();

        final editableFinder = find.byType(EditableText);
        expect(editableFinder, findsOneWidget);
        final controller = tester
            .widget<EditableText>(editableFinder)
            .controller;
        expect(controller.text, '');

        // Negative companion (baseline pré-Salvar): nenhum toast exibido.
        expect(find.byType(TrToast), findsNothing);
        expect(find.text('Salvo com sucesso'), findsNothing);

        await tester.enterText(editableFinder, '52998224725');
        await tester.pumpAndSettle();
        expect(controller.text, '529.982.247-25');

        await tester.ensureVisible(find.text('Salvar'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Salvar'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));

        expect(find.byType(TrToast), findsOneWidget);
        expect(find.text('Salvo com sucesso'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-003: sem onThemeSelected (null), nenhum atalho de preset renderiza',
      (tester) async {
        setDesktopViewport(tester);

        await tester.pumpWidget(
          MaterialApp(theme: TrTheme.light(), home: const HomePage()),
        );
        await tester.pumpAndSettle();

        // Baseline anti-falso-positivo: a página montou.
        expect(find.text('Bem-vindo ao Trama UI'), findsOneWidget);
        for (final nome in const [
          'Trama Padrão',
          'Corporativo',
          'Orgânico',
          'Editorial',
        ]) {
          expect(find.text(nome), findsNothing);
        }
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('CT-004: com onThemeSelected, os 4 presets renderizam e tocar '
        '"Editorial" chama o callback com CatalogThemeId.editorial', (
      tester,
    ) async {
      setDesktopViewport(tester);
      final selectedCalls = <CatalogThemeId>[];

      await tester.pumpWidget(
        MaterialApp(
          theme: TrTheme.light(),
          home: HomePage(
            selectedTheme: CatalogThemeId.tramaDefault,
            onThemeSelected: selectedCalls.add,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(selectedCalls, isEmpty);
      for (final preset in catalogThemePresets) {
        expect(find.text(preset.name), findsOneWidget);
      }

      await tester.ensureVisible(find.text('Editorial'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Editorial'));
      await tester.pumpAndSettle();

      expect(selectedCalls, <CatalogThemeId>[CatalogThemeId.editorial]);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'CT-005: CTAs "Começar agora" e "Entender os Tokens" navegam para '
      '/como-usar e /tokens (GoRouter mínimo local)',
      (tester) async {
        setDesktopViewport(tester);
        final router = GoRouter(
          initialLocation: '/inicio',
          routes: [
            GoRoute(
              path: '/inicio',
              builder: (context, state) => const HomePage(),
            ),
            GoRoute(
              path: '/como-usar',
              builder: (context, state) =>
                  const Scaffold(body: Text('CT-005 sentinela como-usar')),
            ),
            GoRoute(
              path: '/tokens',
              builder: (context, state) =>
                  const Scaffold(body: Text('CT-005 sentinela tokens')),
            ),
          ],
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

        String currentPath() =>
            router.routerDelegate.currentConfiguration.uri.path;

        // Baseline pré-toque: na origem e sem sentinelas.
        expect(currentPath(), '/inicio');
        expect(find.text('CT-005 sentinela como-usar'), findsNothing);
        expect(find.text('CT-005 sentinela tokens'), findsNothing);

        await tester.ensureVisible(find.text('Começar agora'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Começar agora'));
        await tester.pumpAndSettle();

        expect(currentPath(), '/como-usar');
        expect(find.text('CT-005 sentinela como-usar'), findsOneWidget);
        expect(find.text('CT-005 sentinela tokens'), findsNothing);
        expect(tester.takeException(), isNull);

        router.go('/inicio');
        await tester.pumpAndSettle();

        // Baseline repetida antes do segundo CTA.
        expect(currentPath(), '/inicio');
        expect(find.text('CT-005 sentinela como-usar'), findsNothing);
        expect(find.text('CT-005 sentinela tokens'), findsNothing);

        await tester.ensureVisible(find.text('Entender os Tokens'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Entender os Tokens'));
        await tester.pumpAndSettle();

        expect(currentPath(), '/tokens');
        expect(find.text('CT-005 sentinela tokens'), findsOneWidget);
        expect(find.text('CT-005 sentinela como-usar'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
