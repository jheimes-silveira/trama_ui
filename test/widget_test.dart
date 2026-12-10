import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

void main() {
  group('TrTokens', () {
    test('exposes predictable static color, space, radius and text tokens', () {
      expect(TrTokens.colorPrimary, const Color(0xFF6366F1));
      expect(TrTokens.spaceMd, 16);
      expect(TrTokens.radiusMd, const BorderRadius.all(Radius.circular(12)));
      expect(TrTokens.textBodyMedium.fontSize, 14);
      expect(TrTokens.breakpointMobile, 600);
    });
  });

  group('TrTheme & Core Components', () {
    testWidgets(
      'provides TrTheme.of(context) and renders TrCard and TrButton',
      (tester) async {
        var pressed = false;
        late TrTheme capturedTheme;

        await tester.pumpWidget(
          MaterialApp(
            theme: TrTheme.light(),
            home: Scaffold(
              body: Builder(
                builder: (context) {
                  capturedTheme = TrTheme.of(context);
                  return TrCard(
                    child: TrButton(
                      label: 'Continuar',
                      onPressed: () => pressed = true,
                    ),
                  );
                },
              ),
            ),
          ),
        );

        expect(capturedTheme.colors.primary, TrTokens.colorPrimary);
        expect(capturedTheme.spacing.md, TrTokens.spaceMd);
        expect(find.text('Continuar'), findsOneWidget);

        await tester.tap(find.text('Continuar'));
        await tester.pump();
        expect(pressed, isTrue);
      },
    );

    testWidgets(
      'CT-006: TrTheme.of(context) e Tr<Comp>Style.inherit fazem fallback determinístico sem extensão TrTheme em light e dark',
      (tester) async {
        late TrTheme lightResolvedTheme;
        late ThemeExtension<TrTheme>? lightRegisteredExtension;
        late TrAlertStyle lightAlertStyle;
        late TrScaffoldStyle lightScaffoldStyle;

        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData.light(),
            home: Builder(
              builder: (context) {
                lightRegisteredExtension = Theme.of(context)
                    .extension<TrTheme>();
                lightResolvedTheme = TrTheme.of(context);
                lightAlertStyle = TrAlertStyle.inherit(lightResolvedTheme);
                lightScaffoldStyle = TrScaffoldStyle.inherit(
                  lightResolvedTheme,
                );

                return TrScaffold(
                  body: SingleChildScrollView(
                    child: Column(
                      children: <Widget>[
                        const TrAlert(
                          title: Text('Alerta Light'),
                          subtitle: Text('Sem extensão TrTheme'),
                        ),
                        TrCard(
                          child: TrButton(
                            label: 'Ação Light',
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(lightRegisteredExtension, isNull);
        expect(lightResolvedTheme.colors.surface, TrColors.light().surface);
        expect(lightAlertStyle.backgroundColor, TrColors.light().surface);
        expect(lightScaffoldStyle.backgroundColor, TrColors.light().background);
        expect(find.byType(TrScaffold), findsOneWidget);
        expect(find.byType(TrAlert), findsOneWidget);
        expect(find.byType(TrCard), findsOneWidget);
        expect(find.byType(TrButton), findsOneWidget);

        late TrTheme darkResolvedTheme;
        late ThemeExtension<TrTheme>? darkRegisteredExtension;
        late TrAlertStyle darkAlertStyle;
        late TrScaffoldStyle darkScaffoldStyle;

        await tester.pumpWidget(
          MaterialApp(
            theme: ThemeData.dark(),
            home: Builder(
              builder: (context) {
                darkRegisteredExtension = Theme.of(context)
                    .extension<TrTheme>();
                darkResolvedTheme = TrTheme.of(context);
                darkAlertStyle = TrAlertStyle.inherit(darkResolvedTheme);
                darkScaffoldStyle = TrScaffoldStyle.inherit(darkResolvedTheme);

                return TrScaffold(
                  body: SingleChildScrollView(
                    child: Column(
                      children: <Widget>[
                        const TrAlert.destructive(
                          title: Text('Alerta Dark'),
                          subtitle: Text('Sem extensão TrTheme'),
                        ),
                        TrCard(
                          child: TrButton(label: 'Ação Dark', onPressed: () {}),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(darkRegisteredExtension, isNull);
        expect(darkResolvedTheme.colors.surface, TrColors.dark().surface);
        expect(darkScaffoldStyle.backgroundColor, TrColors.dark().background);
        expect(
          darkAlertStyle.backgroundColor,
          isNot(equals(lightAlertStyle.backgroundColor)),
        );
        expect(find.byType(TrScaffold), findsOneWidget);
        expect(find.byType(TrAlert), findsOneWidget);
        expect(find.byType(TrCard), findsOneWidget);
        expect(find.byType(TrButton), findsOneWidget);
      },
    );
  });
}
