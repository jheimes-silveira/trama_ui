import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/theme/catalog_theme_preset.dart';
import 'package:trama_ui_example/presentation/pages/introduction/tokens_page.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('TokensPage', () {
    testWidgets(
      'CT-001: rótulos "Valor fixo (hardcoded)" e "Token semântico" aparecem exatamente uma vez cada no comparativo',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: TrTheme.light(),
            darkTheme: TrTheme.dark(),
            home: const TokensPage(),
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Valor fixo (hardcoded)'));
        await tester.pumpAndSettle();
        expect(find.text('Valor fixo (hardcoded)'), findsOneWidget);

        await tester.ensureVisible(find.text('Token semântico'));
        await tester.pumpAndSettle();
        expect(find.text('Token semântico'), findsOneWidget);

        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-002: ao trocar light para dark, fundo hardcoded permanece Color(0xFFFFFFFF) e fundo com tokens muda para o surface dark',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        var themeMode = ThemeMode.light;
        late StateSetter rebuildApp;

        await tester.pumpWidget(
          StatefulBuilder(
            builder: (context, setState) {
              rebuildApp = setState;
              return MaterialApp(
                theme: TrTheme.light(),
                darkTheme: TrTheme.dark(),
                themeMode: themeMode,
                home: const TokensPage(),
              );
            },
          ),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Valor fixo (hardcoded)'));
        await tester.pumpAndSettle();

        final pageContext = tester.element(find.byType(TokensPage));
        final surfaceLight = TrTheme.of(pageContext).colors.surface;

        // Captura cor do bloco esquerdo (hardcoded) e direito (semântico)
        // usando localização no ecrã 1280x800: esquerdo = dx < 640, direito = dx >= 640
        Color captureBlockColor(String label) {
          final labelFinder = find.text(label);
          final blockColumn = find
              .ancestor(
                of: labelFinder,
                matching: find.byType(Column),
              )
              .first;
          final containerFinder = find.descendant(
            of: blockColumn,
            matching: find.byType(Container),
          ).first;
          return (tester.widget<Container>(containerFinder).decoration as BoxDecoration)
              .color!;
        }

        final hardcodedLight = captureBlockColor('Valor fixo (hardcoded)');
        final tokenLight = captureBlockColor('Token semântico');

        expect(hardcodedLight, const Color(0xFFFFFFFF));
        expect(tokenLight, surfaceLight);

        rebuildApp(() => themeMode = ThemeMode.dark);
        await tester.pumpAndSettle();

        final hardcodedDark = captureBlockColor('Valor fixo (hardcoded)');
        final tokenDark = captureBlockColor('Token semântico');
        final surfaceDark = TrTheme.of(pageContext).colors.surface;

        expect(hardcodedDark, const Color(0xFFFFFFFF));
        expect(hardcodedDark, hardcodedLight);
        expect(tokenDark, surfaceDark);
        expect(tokenDark, isNot(tokenLight));

        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-003: exibe os 5 cards de Fundamentos com títulos exatos',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: TrTheme.light(),
            darkTheme: TrTheme.dark(),
            home: const TokensPage(),
          ),
        );
        await tester.pumpAndSettle();

        final titulos = <String>[
          'Cores',
          'Tipografia',
          'Espaçamento',
          'Bordas',
          'Sombras',
        ];

        for (final titulo in titulos) {
          await tester.ensureVisible(find.text(titulo));
          await tester.pumpAndSettle();
          expect(find.text(titulo), findsOneWidget);
        }

        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-004: tocar o card "Cores" navega para /cores via GoRouter mínimo',
      (tester) async {
        final router = GoRouter(
          initialLocation: '/tokens',
          routes: [
            GoRoute(
              path: '/tokens',
              builder: (context, state) => const TokensPage(),
            ),
            GoRoute(
              path: '/cores',
              builder: (context, state) =>
                  const Scaffold(body: Text('DestinoCores')),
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

        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          '/tokens',
        );
        expect(find.text('DestinoCores'), findsNothing);

        await tester.ensureVisible(find.text('Cores'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Cores').first);
        await tester.pumpAndSettle();

        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          '/cores',
        );
        expect(find.text('DestinoCores'), findsOneWidget);
        expect(find.byType(TokensPage), findsNothing);

        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-005: com onThemeSelected não-nulo, tocar o preset Editorial invoca o callback exatamente uma vez',
      (tester) async {
        final selectedCalls = <CatalogThemeId>[];

        await tester.pumpWidget(
          MaterialApp(
            theme: TrTheme.light(),
            darkTheme: TrTheme.dark(),
            home: Scaffold(
              body: TokensPage(
                selectedTheme: CatalogThemeId.tramaDefault,
                onThemeSelected: selectedCalls.add,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(selectedCalls, isEmpty);
        expect(
          find.text('alterne o tema e observe o bloco da esquerda quebrar'),
          findsOneWidget,
        );
        for (final preset in catalogThemePresets) {
          expect(find.text(preset.name), findsOneWidget);
        }

        final editorialName =
            catalogThemePresetById(CatalogThemeId.editorial).name;
        await tester.ensureVisible(find.text(editorialName));
        await tester.pumpAndSettle();

        await tester.tap(find.text(editorialName));
        await tester.pumpAndSettle();

        expect(selectedCalls, <CatalogThemeId>[CatalogThemeId.editorial]);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-006: sem onThemeSelected (null), a seção de atalhos é omitida integralmente',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: TrTheme.light(),
            home: const TokensPage(),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          find.text('Valor fixo (hardcoded)'),
          findsOneWidget,
        );

        expect(
          find.text('alterne o tema e observe o bloco da esquerda quebrar'),
          findsNothing,
        );
        for (final preset in catalogThemePresets) {
          expect(find.text(preset.name), findsNothing);
        }

        expect(tester.takeException(), isNull);
      },
    );
  });
}
