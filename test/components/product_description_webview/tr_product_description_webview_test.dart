import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  group('TrProductDescriptionWebView — suporte a plataformas', () {
    testWidgets('Windows/Linux: usa fallback TrHtmlText em vez de WebView sem '
        'implementação', (tester) async {
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      for (final platform in [TargetPlatform.windows, TargetPlatform.linux]) {
        debugDefaultTargetPlatformOverride = platform;

        await tester.pumpWidget(
          buildTestApp(
            child: const TrProductDescriptionWebView(
              description: '<p>Descrição do produto</p>',
            ),
          ),
        );
        await tester.pump();

        expect(find.byType(WebViewWidget), findsNothing);
        expect(find.byType(TrHtmlText), findsOneWidget);
        expect(find.text('Descrição do produto'), findsOneWidget);
      }
    });

    testWidgets('Descrição vazia exibe estado vazio sem montar WebView', (
      tester,
    ) async {
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;

      await tester.pumpWidget(
        buildTestApp(
          child: const TrProductDescriptionWebView(description: '  '),
        ),
      );
      await tester.pump();

      expect(find.byType(WebViewWidget), findsNothing);
      expect(find.text('Sem descrição'), findsOneWidget);
    });
  });
}
