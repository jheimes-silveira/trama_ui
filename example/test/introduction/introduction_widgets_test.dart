import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/introduction/introduction_widgets.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('IntroCodeBlock', () {
    testWidgets(
      'CT-001: tocar copiar grava exatamente o code via Clipboard.setData e exibe "Copiado!" somente após o toque',
      (tester) async {
        const sentinelCode =
            "import 'package:trama_ui/trama_ui.dart';\n\nfinal theme = TrTheme.light();";
        final clipboardCalls = <MethodCall>[];

        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, (
              MethodCall call,
            ) async {
              if (call.method == 'Clipboard.setData') {
                clipboardCalls.add(call);
              }
              return null;
            });
        addTearDown(() {
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
              .setMockMethodCallHandler(SystemChannels.platform, null);
        });

        await tester.pumpWidget(
          MaterialApp(
            theme: TrTheme.light(),
            home: const Scaffold(
              body: IntroCodeBlock(code: sentinelCode, label: 'Dart'),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Negative companion (baseline pré-toque): nenhuma cópia emitida.
        expect(clipboardCalls, isEmpty);
        expect(find.textContaining('Copiado'), findsNothing);

        await tester.tap(find.byTooltip('Copiar código'));
        await tester.pump(const Duration(milliseconds: 100));

        expect(clipboardCalls.length, 1);
        expect(
          (clipboardCalls.single.arguments as Map<dynamic, dynamic>)['text'],
          sentinelCode,
        );
        expect(find.textContaining('Copiado'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('IntroNavCard', () {
    testWidgets(
      'CT-002: toque navega para exatamente a rota recebida do caller via GoRouter mínimo',
      (tester) async {
        final router = GoRouter(
          initialLocation: '/origem-nav-card',
          routes: [
            GoRoute(
              path: '/origem-nav-card',
              builder: (context, state) => Scaffold(
                body: IntroNavCard(
                  icon: TrIcons.palette,
                  title: 'Tokens de Design',
                  description:
                      'Dark mode, temas e tokens semânticos do Trama UI',
                  route: '/destino-nav-card',
                ),
              ),
            ),
            GoRoute(
              path: '/destino-nav-card',
              builder: (context, state) =>
                  const Scaffold(body: Text('DESTINO-NAV-CARD')),
            ),
          ],
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          MaterialApp.router(theme: TrTheme.light(), routerConfig: router),
        );
        await tester.pumpAndSettle();

        // Negative companion (baseline pré-navegação).
        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          '/origem-nav-card',
        );
        expect(find.text('DESTINO-NAV-CARD'), findsNothing);
        expect(find.text('Tokens de Design'), findsOneWidget);

        await tester.tap(find.text('Tokens de Design'));
        await tester.pumpAndSettle();

        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          '/destino-nav-card',
        );
        expect(find.text('DESTINO-NAV-CARD'), findsOneWidget);
        expect(find.text('Tokens de Design'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('BuiltWithChips', () {
    testWidgets(
      'CT-003: renderiza um chip por item com label exato e Semantics "Ver documentação: <label>"',
      (tester) async {
        final handle = tester.ensureSemantics();
        try {
          await tester.pumpWidget(
            MaterialApp(
              theme: TrTheme.light(),
              home: const Scaffold(
                body: BuiltWithChips(
                  items: [
                    ('TextField', '/components/form/text-field'),
                    ('Button', '/components/form/button'),
                  ],
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          expect(find.text('Construído com:'), findsOneWidget);
          expect(find.text('TextField'), findsOneWidget);
          expect(find.text('Button'), findsOneWidget);
          expect(
            find.bySemanticsLabel('Ver documentação: TextField'),
            findsOneWidget,
          );
          expect(
            find.bySemanticsLabel('Ver documentação: Button'),
            findsOneWidget,
          );

          // Negative companion: label não fornecido não renderiza.
          expect(find.text('Toast'), findsNothing);
          expect(
            find.bySemanticsLabel('Ver documentação: Toast'),
            findsNothing,
          );
          expect(tester.takeException(), isNull);
        } finally {
          handle.dispose();
        }
      },
    );

    testWidgets(
      'CT-004: toque no chip navega para a rota pareada àquele label via GoRouter mínimo',
      (tester) async {
        final router = GoRouter(
          initialLocation: '/origem-chips',
          routes: [
            GoRoute(
              path: '/origem-chips',
              builder: (context, state) => const Scaffold(
                body: BuiltWithChips(
                  items: [
                    ('TextField', '/components/form/text-field'),
                    ('Button', '/components/form/button'),
                  ],
                ),
              ),
            ),
            GoRoute(
              path: '/components/form/text-field',
              builder: (context, state) =>
                  const Scaffold(body: Text('DESTINO-CHIP-TEXTFIELD')),
            ),
            GoRoute(
              path: '/components/form/button',
              builder: (context, state) =>
                  const Scaffold(body: Text('DESTINO-CHIP-BUTTON')),
            ),
          ],
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          MaterialApp.router(theme: TrTheme.light(), routerConfig: router),
        );
        await tester.pumpAndSettle();

        // Negative companion (baseline pré-navegação).
        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          '/origem-chips',
        );
        expect(find.text('DESTINO-CHIP-TEXTFIELD'), findsNothing);
        expect(find.text('DESTINO-CHIP-BUTTON'), findsNothing);

        await tester.tap(find.text('Button'));
        await tester.pumpAndSettle();

        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          '/components/form/button',
        );
        expect(find.text('DESTINO-CHIP-BUTTON'), findsOneWidget);
        expect(find.text('DESTINO-CHIP-TEXTFIELD'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('NextStepCard', () {
    testWidgets(
      'CT-005: exibe "Próximo passo" com o título e o toque navega para nextRoute',
      (tester) async {
        final router = GoRouter(
          initialLocation: '/origem-next-step',
          routes: [
            GoRoute(
              path: '/origem-next-step',
              builder: (context, state) => const Scaffold(
                body: NextStepCard(
                  title: 'Princípios',
                  description: 'Os 4 pilares do Trama UI em cenários reais',
                  nextRoute: '/principios',
                ),
              ),
            ),
            GoRoute(
              path: '/principios',
              builder: (context, state) =>
                  const Scaffold(body: Text('DESTINO-NEXT-STEP')),
            ),
          ],
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          MaterialApp.router(theme: TrTheme.light(), routerConfig: router),
        );
        await tester.pumpAndSettle();

        // Negative companion (baseline pré-navegação).
        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          '/origem-next-step',
        );
        expect(find.text('DESTINO-NEXT-STEP'), findsNothing);
        expect(find.textContaining('Próximo passo'), findsOneWidget);
        expect(find.textContaining('Princípios'), findsOneWidget);

        await tester.tap(find.textContaining('Próximo passo'));
        await tester.pumpAndSettle();

        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          '/principios',
        );
        expect(find.text('DESTINO-NEXT-STEP'), findsOneWidget);
        expect(find.textContaining('Próximo passo'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
