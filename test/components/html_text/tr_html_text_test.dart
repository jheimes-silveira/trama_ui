import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

const _style = TextStyle(fontSize: 14);

void main() {
  group('helpers de HTML', () {
    test('trHtmlDecodeEntities decodifica entidades comuns', () {
      expect(
        trHtmlDecodeEntities('&lt;p&gt;Olá &amp; bem-vindo&lt;/p&gt;'),
        '<p>Olá & bem-vindo</p>',
      );
    });

    test('trHtmlLooksLikeHtml detecta marcação real e escapada', () {
      expect(trHtmlLooksLikeHtml('<p>Olá</p>'), isTrue);
      expect(trHtmlLooksLikeHtml('&lt;p&gt;Olá&lt;/p&gt;'), isTrue);
      expect(trHtmlLooksLikeHtml('Texto simples'), isFalse);
      expect(trHtmlLooksLikeHtml('   '), isFalse);
    });

    test('trHtmlStripTags remove tags e colapsa espaços', () {
      expect(trHtmlStripTags('<p>Olá <strong>mundo</strong></p>'), 'Olá mundo');
    });

    test('trHtmlResolveMarkupSource preserva HTML e decodifica entidades', () {
      expect(trHtmlResolveMarkupSource('<p>Olá</p>'), '<p>Olá</p>');
      expect(trHtmlResolveMarkupSource('&lt;p&gt;Olá&lt;/p&gt;'), '<p>Olá</p>');
    });
  });

  group('TrHtmlText', () {
    Future<void> pumpHtml(WidgetTester tester, String data) async {
      await tester.pumpWidget(
        buildTestApp(
          child: SingleChildScrollView(
            child: SizedBox(
              width: 400,
              child: TrHtmlText(data: data, style: _style),
            ),
          ),
        ),
      );
      await tester.pump();
    }

    testWidgets('texto puro usa o caminho rápido de Text', (tester) async {
      await pumpHtml(tester, '  Descrição simples  ');
      expect(find.text('Descrição simples'), findsOneWidget);
    });

    testWidgets('renderiza parágrafos com ênfase e link', (tester) async {
      await pumpHtml(
        tester,
        '<p>Camiseta <strong>Algodão Premium</strong> com '
        '<em>modelagem confortável</em> e '
        '<a href="https://exemplo.com">5 cores</a>.</p>',
      );
      expect(find.textContaining('Algodão Premium'), findsOneWidget);
      expect(find.textContaining('modelagem confortável'), findsOneWidget);
      expect(find.textContaining('5 cores'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('decodifica entidades escapadas vindas da API', (tester) async {
      await pumpHtml(
        tester,
        '&lt;p&gt;Conteúdo &lt;strong&gt;escapado&lt;/strong&gt; '
        'vindo da API.&lt;/p&gt;',
      );
      expect(find.textContaining('escapado'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renderiza listas com marcadores', (tester) async {
      await pumpHtml(
        tester,
        '<ul><li>Entrega em 3 dias úteis</li>'
        '<li>Troca em até 30 dias</li></ul>',
      );
      expect(find.textContaining('Entrega em 3 dias úteis'), findsOneWidget);
      expect(find.textContaining('Troca em até 30 dias'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('ignora conteúdo de script', (tester) async {
      await pumpHtml(tester, '<p>Olá</p><script>alert(1)</script>');
      expect(find.textContaining('Olá'), findsOneWidget);
      expect(find.textContaining('alert'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('conteúdo vazio não renderiza nada', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          child: const TrHtmlText(data: '   ', style: _style),
        ),
      );
      await tester.pump();
      expect(find.byType(TrHtmlText), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
