import 'package:flutter/material.dart';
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
    testWidgets('provides TrTheme.of(context) and renders TrCard and TrButton',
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
    });
  });
}
