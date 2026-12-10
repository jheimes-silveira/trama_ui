import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/introduction/getting_started_page.dart';
import 'package:trama_ui_example/presentation/pages/introduction/introduction_widgets.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  void setLargeViewport(WidgetTester tester) {
    addTearDown(tester.view.reset);
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1200, 2400);
  }

  Finder pageScrollable() => find
      .descendant(
        of: find.byType(SingleChildScrollView),
        matching: find.byType(Scrollable),
      )
      .first;

  Future<void> pumpGettingStartedPage(
    WidgetTester tester, {
    bool scrollToFooter = false,
  }) async {
    setLargeViewport(tester);

    await tester.pumpWidget(
      MaterialApp(
        theme: TrTheme.light(),
        darkTheme: TrTheme.dark(),
        home: const GettingStartedPage(),
      ),
    );
    await tester.pumpAndSettle();

    if (scrollToFooter) {
      await tester.scrollUntilVisible(
        find.textContaining('Próximo passo: Tokens de Design'),
        300,
        scrollable: pageScrollable(),
      );
      await tester.pumpAndSettle();
    }
  }

  group('GettingStartedPage', () {
    testWidgets(
      'CT-001: GettingStartedPage nao exibe APIs ficticias, versao antiga nem secao Estrutura de Pastas',
      (tester) async {
        await pumpGettingStartedPage(tester, scrollToFooter: true);

        expect(find.textContaining('TrThemeProvider'), findsNothing);
        expect(find.textContaining('TrThemeData'), findsNothing);
        expect(find.textContaining('TrPrimaryButton'), findsNothing);
        expect(find.textContaining('0.1.0'), findsNothing);
        expect(find.textContaining('Estrutura de Pastas'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-002: GettingStartedPage exibe API real, comando de instalacao e versao atual',
      (tester) async {
        await pumpGettingStartedPage(tester, scrollToFooter: true);

        expect(find.textContaining('flutter pub add trama_ui'), findsWidgets);
        expect(find.textContaining('TrTheme.light()'), findsWidgets);
        expect(
          find.textContaining('TrLocalizations.supportedLocales'),
          findsWidgets,
        );
        expect(find.textContaining('^0.1.1'), findsWidgets);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-003: GettingStartedPage contem blocos IntroCodeBlock copiaveis',
      (tester) async {
        await pumpGettingStartedPage(tester, scrollToFooter: true);

        expect(find.byType(IntroCodeBlock), findsWidgets);
        expect(
          tester.widgetList(find.byType(IntroCodeBlock)).length,
          greaterThanOrEqualTo(1),
        );
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-004: previa interativa mascara o CPF digitado e exibe toast ao salvar',
      (tester) async {
        await pumpGettingStartedPage(tester);

        expect(find.text('Salvo com sucesso'), findsNothing);
        expect(find.text('529.982.247-25'), findsNothing);

        await tester.scrollUntilVisible(
          find.byType(TrTextField),
          300,
          scrollable: pageScrollable(),
        );
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TrTextField), '52998224725');
        await tester.pumpAndSettle();

        expect(find.text('529.982.247-25'), findsOneWidget);
        expect(find.text('52998224725'), findsNothing);
        expect(find.text('Salvo com sucesso'), findsNothing);

        await tester.ensureVisible(find.text('Salvar'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Salvar'));
        await tester.pumpAndSettle();

        expect(find.text('Salvo com sucesso'), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(milliseconds: 100));
      },
    );

    testWidgets('CT-005: NextStepCard Tokens de Design navega para /tokens', (
      tester,
    ) async {
      setLargeViewport(tester);

      final router = GoRouter(
        initialLocation: '/',
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const GettingStartedPage(),
          ),
          GoRoute(
            path: '/tokens',
            builder: (context, state) =>
                const Scaffold(body: Text('destino:/tokens')),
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

      expect(find.byType(GettingStartedPage), findsOneWidget);
      expect(find.text('destino:/tokens'), findsNothing);

      await tester.scrollUntilVisible(
        find.textContaining('Próximo passo: Tokens de Design'),
        300,
        scrollable: pageScrollable(),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.textContaining('Próximo passo: Tokens de Design'));
      await tester.pumpAndSettle();

      expect(find.text('destino:/tokens'), findsOneWidget);
      expect(find.byType(GettingStartedPage), findsNothing);
      expect(router.routerDelegate.currentConfiguration.uri.path, '/tokens');
      expect(tester.takeException(), isNull);
    });
  });
}
