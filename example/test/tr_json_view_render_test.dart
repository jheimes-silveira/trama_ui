import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/layout/divider/divider_page.dart';
import 'package:trama_ui_example/presentation/pages/layout/divider/tabs/divider_code.dart';

void main() {
  group('TrJsonView & DividerCodePage rendering', () {
    testWidgets(
      'TrJsonView (tree & text modes) renders inside material_ui without No Material widget found',
      (WidgetTester tester) async {
        const sampleJson = '{"nome": "trama_ui", "versao": 1, "ativo": true}';

        await tester.pumpWidget(
          MaterialApp(
            theme: TrTheme.light(),
            home: Scaffold(
              body: Column(
                children: const <Widget>[
                  SizedBox(
                    height: 240,
                    child: TrJsonView(
                      json: sampleJson,
                      mode: TrJsonViewMode.tree,
                    ),
                  ),
                  SizedBox(
                    height: 240,
                    child: TrJsonView(
                      json: sampleJson,
                      mode: TrJsonViewMode.text,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.byType(TrJsonView), findsNWidgets(2));
        expect(find.textContaining('nome'), findsWidgets);
      },
    );

    testWidgets(
      'DividerCodePage renders all TrJsonView.code blocks and API tables without error (light & dark)',
      (WidgetTester tester) async {
        for (final theme in <ThemeData>[TrTheme.light(), TrTheme.dark()]) {
          await tester.pumpWidget(
            MaterialApp(
              theme: theme,
              home: const Scaffold(
                body: DividerCode(info: dividerDocumentationInfo),
              ),
            ),
          );
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.text('TrDivider — Código'), findsOneWidget);
          expect(find.text('Importação e uso básico'), findsOneWidget);
          expect(find.text('TrDivider.horizontal()'), findsOneWidget);
          expect(
            find.text('TrDivider.vertical() com IntrinsicHeight'),
            findsOneWidget,
          );
          expect(find.text('Resumo do Pedido (Checkout)'), findsOneWidget);
          expect(find.text('TrDividerStyle e semanticsLabel'), findsOneWidget);
          expect(find.text('Construtores de TrDivider'), findsOneWidget);
          expect(find.text('Parâmetros de TrDivider'), findsOneWidget);
          expect(find.text('Propriedades de TrDividerStyle'), findsOneWidget);
        }
      },
    );
  });
}
