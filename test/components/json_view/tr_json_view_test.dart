import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  group('trParseJson — diagnósticos de delimitadores', () {
    test('parêntese não fechado reporta unclosedBracket com linha/coluna', () {
      final result = trParseJson('{"a": [1, 2}');
      expect(result.isValid, isFalse);
      expect(result.value, isNull);
      final kinds = result.diagnostics.map((d) => d.kind).toList();
      expect(kinds, contains(TrJsonDiagnosticKind.mismatchedBracket));
      expect(kinds, contains(TrJsonDiagnosticKind.unclosedBracket));
      for (final diagnostic in result.diagnostics) {
        expect(diagnostic.line, greaterThanOrEqualTo(1));
        expect(diagnostic.column, greaterThanOrEqualTo(1));
        expect(diagnostic.offset, greaterThanOrEqualTo(0));
      }
    });

    test('fechamento inesperado reporta unexpectedBracket', () {
      final result = trParseJson('[1, 2]]');
      expect(result.isValid, isFalse);
      expect(
        result.diagnostics.map((d) => d.kind),
        contains(TrJsonDiagnosticKind.unexpectedBracket),
      );
    });

    test('mismatched: chave aberta fechada com colchete', () {
      final result = trParseJson('{"a": 1]');
      expect(
        result.diagnostics.map((d) => d.kind),
        contains(TrJsonDiagnosticKind.mismatchedBracket),
      );
    });

    test('offset/linha/coluna do erro de sintaxe são coerentes', () {
      final result = trParseJson('{\n  "a": }');
      expect(result.isValid, isFalse);
      expect(result.diagnostics, isNotEmpty);
      final first = result.diagnostics.first;
      expect(first.line, 2);
      expect(first.column, greaterThanOrEqualTo(1));
    });

    test('JSON válido não tem diagnósticos e decodifica', () {
      final result = trParseJson(
        '{"nome": "trama", "tags": ["a", 1, true, null]}',
      );
      expect(result.isValid, isTrue);
      expect(result.diagnostics, isEmpty);
      expect((result.value as Map)['nome'], 'trama');
      expect((result.value as Map)['tags'], hasLength(4));
    });

    test('delimitadores dentro de string são ignorados', () {
      final result = trParseJson(r'{"s": "{[}]"}');
      expect(result.isValid, isTrue);
      expect((result.value as Map)['s'], '{[}]');
    });

    test('documento vazio é inválido sem lançar', () {
      final result = trParseJson('   ');
      expect(result.isValid, isFalse);
      expect(result.diagnostics.single.message, contains('vazio'));
    });
  });

  group('trJsonEncode / trJsonSortKeysDeep / TrJsonPath', () {
    test('encode compacto e formatado', () {
      expect(trJsonEncode({'a': 1}, indent: 0), '{"a":1}');
      expect(trJsonEncode({'a': 1}, indent: 2), '{\n  "a": 1\n}');
    });

    test('sortKeysDeep ordena recursivamente', () {
      final sorted = trJsonSortKeysDeep({
        'b': {'d': 1, 'c': 2},
        'a': [
          {'y': 1, 'x': 2},
        ],
      }) as Map;
      expect(sorted.keys.toList(), ['a', 'b']);
      expect((sorted['b'] as Map).keys.toList(), ['c', 'd']);
      expect(((sorted['a'] as List).single as Map).keys.toList(), ['x', 'y']);
    });

    test('TrJsonPath parse, toString e resolve', () {
      final path = TrJsonPath.parse('\$.user.tags[0]');
      expect(path.segments, ['user', 'tags', 0]);
      expect(path.toJsonPath(), '\$.user.tags[0]');
      expect(
        path.resolve({
          'user': {
            'tags': ['flutter'],
          },
        }),
        'flutter',
      );
      expect(TrJsonPath.root.child('a').child(1).toString(), '\$.a[1]');
      expect(TrJsonPath.parse('a.b[2]').segments, ['a', 'b', 2]);
    });
  });

  group('TrJsonViewController', () {
    test(
      'onChanged-style: value só quando válido; inválido preserva último',
      () {
        final controller = TrJsonViewController(json: '{"a": 1}');
        addTearDown(controller.dispose);
        expect(controller.isValid, isTrue);
        expect(controller.value, {'a': 1});

        controller.setText('{"a": }');
        expect(controller.isValid, isFalse);
        expect(controller.diagnostics, isNotEmpty);
        // Última versão válida continua disponível para a árvore.
        expect(controller.value, {'a': 1});

        controller.setText('{"a": 2}');
        expect(controller.isValid, isTrue);
        expect(controller.value, {'a': 2});
      },
    );

    test('format/minify/sortKeys', () {
      final controller = TrJsonViewController(json: '{"b":1,"a":2}');
      addTearDown(controller.dispose);
      controller.minify();
      expect(controller.text, contains('"b":1'));
      expect(controller.text, isNot(contains('\n')));
      controller.sortKeys();
      expect(
        controller.text.indexOf('"a"'),
        lessThan(controller.text.indexOf('"b"')),
      );
      controller.format();
      expect(controller.text, contains('\n'));
    });

    test('toggleMode e busca próxima/anterior', () {
      final controller = TrJsonViewController(
        json: '{"nome": "flutter", "outro": "Flutter"}',
      );
      addTearDown(controller.dispose);
      expect(controller.mode, TrJsonViewMode.tree);
      controller.toggleMode();
      expect(controller.mode, TrJsonViewMode.text);
      controller.openSearch();
      controller.setQuery('flutter');
      expect(controller.matchCount, 2);
      expect(controller.currentMatchIndex, 0);
      controller.nextMatch();
      expect(controller.currentMatchIndex, 1);
      controller.previousMatch();
      expect(controller.currentMatchIndex, 0);
      controller.closeSearch();
      expect(controller.isSearchOpen, isFalse);
      expect(controller.matchCount, 0);
    });

    test('undo/redo', () {
      final controller = TrJsonViewController(json: '{"a": 1}');
      addTearDown(controller.dispose);
      controller.setText('{"a": 2}');
      expect(controller.canUndo, isTrue);
      controller.undo();
      expect(controller.value, {'a': 1});
      expect(controller.canRedo, isTrue);
      controller.redo();
      expect(controller.value, {'a': 2});
    });

    test('goToDiagnostic muda para texto e seleciona', () {
      final controller = TrJsonViewController(text: '{"a": [1}');
      addTearDown(controller.dispose);
      expect(controller.isValid, isFalse);
      controller.goToDiagnostic(0);
      expect(controller.mode, TrJsonViewMode.text);
      expect(controller.selectedDiagnostic, isNotNull);
    });

    test('expansão: inicial, toggle, expandAll/collapseAll', () {
      final controller = TrJsonViewController(
        json: '{"a": {"b": {"c": 1}}}',
        initialExpandDepth: 1,
      );
      addTearDown(controller.dispose);
      expect(controller.isExpanded(TrJsonPath.root), isTrue);
      expect(controller.isExpanded(TrJsonPath.root.child('a')), isFalse);
      controller.expandAll();
      expect(
        controller.isExpanded(TrJsonPath.root.child('a').child('b')),
        isTrue,
      );
      controller.collapseAll();
      expect(controller.isExpanded(TrJsonPath.root), isFalse);
      controller.toggleExpanded(TrJsonPath.root);
      expect(controller.isExpanded(TrJsonPath.root), isTrue);
    });
  });

  group('TrJsonViewController — edições por path', () {
    TrJsonViewController fresh() {
      final controller = TrJsonViewController(
        json: '{"a": 1, "lista": [1, 2, 3]}',
      );
      addTearDown(controller.dispose);
      return controller;
    }

    test('updateValue e renameKey', () {
      final controller = fresh();
      controller.updateValue(TrJsonPath.root.child('a'), 42);
      expect((controller.value as Map)['a'], 42);
      controller.renameKey(TrJsonPath.root.child('a'), 'total');
      final value = controller.value as Map;
      expect(value.containsKey('total'), isTrue);
      expect(value.containsKey('a'), isFalse);
      expect(value.keys.toList(), ['total', 'lista']);
    });

    test('addChild em objeto e lista', () {
      final controller = fresh();
      controller.addChild(TrJsonPath.root, value: true);
      expect((controller.value as Map).containsKey('novoValor'), isTrue);
      controller.addChild(TrJsonPath.root.child('lista'), value: 4);
      expect((controller.value as Map)['lista'], [1, 2, 3, 4]);
    });

    test('removeAt e duplicate', () {
      final controller = fresh();
      controller.duplicate(TrJsonPath.root.child('lista').child(0));
      expect((controller.value as Map)['lista'], [1, 1, 2, 3]);
      controller.removeAt(TrJsonPath.root.child('a'));
      expect((controller.value as Map).containsKey('a'), isFalse);
    });

    test('moveUp/moveDown reordenam lista', () {
      final controller = fresh();
      controller.moveDown(TrJsonPath.root.child('lista').child(0));
      expect((controller.value as Map)['lista'], [2, 1, 3]);
      controller.moveUp(TrJsonPath.root.child('lista').child(2));
      expect((controller.value as Map)['lista'], [2, 3, 1]);
    });

    test('changeType substitui o nó', () {
      final controller = fresh();
      controller.changeType(TrJsonPath.root.child('a'), TrJsonNodeType.string);
      expect((controller.value as Map)['a'], '');
      controller.changeType(TrJsonPath.root.child('a'), TrJsonNodeType.boolean);
      expect((controller.value as Map)['a'], isFalse);
    });
  });

  group('Tema', () {
    test('TrTheme registra TrJsonViewTheme nas extensões (claro/escuro)', () {
      expect(TrTheme.light().extension<TrJsonViewTheme>(), isNotNull);
      expect(TrTheme.dark().extension<TrJsonViewTheme>(), isNotNull);
    });

    test('jsonViewTheme customizado é respeitado', () {
      final custom =
          TrJsonViewTheme.fromTrTheme(TrTheme.light().extension<TrTheme>()!)
              .copyWith(
                style: TrJsonViewStyle.inherit(
                  TrTheme.light().extension<TrTheme>()!,
                ).copyWith(fontSize: 15),
              );
      final themeData = TrTheme.light(jsonViewTheme: custom);
      expect(themeData.extension<TrJsonViewTheme>(), same(custom));
      expect(themeData.extension<TrJsonViewTheme>()!.style.fontSize, 15);
    });

    testWidgets('TrJsonViewTheme.of nunca é nulo sem extensão registrada', (
      tester,
    ) async {
      late TrJsonViewTheme resolved;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              resolved = TrJsonViewTheme.of(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      expect(resolved.style.fontSize, greaterThan(0));
    });
  });

  group('TrJsonView widget', () {
    testWidgets('vista em árvore renderiza chaves e valores', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          child: const SizedBox(
            height: 420,
            child: TrJsonView(json: '{"nome": "trama", "versao": 2}'),
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(TrJsonView), findsOneWidget);
      // A linha da árvore é um RichText com spans (chave + valor).
      bool richTextContains(String needle) => find
          .byWidgetPredicate(
            (widget) =>
                widget is RichText &&
                widget.text.toPlainText().contains(needle),
          )
          .evaluate()
          .isNotEmpty;
      expect(richTextContains('nome'), isTrue);
      expect(richTextContains('trama'), isTrue);
      expect(tester.takeException(), isNull);
    });

    testWidgets('vista de texto marca erro e callbacks disparam', (
      tester,
    ) async {
      Object? changedValue;
      List<TrJsonDiagnostic>? changedErrors;
      final controller = TrJsonViewController(
        json: '{"a": 1}',
        mode: TrJsonViewMode.text,
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        buildTestApp(
          child: SizedBox(
            height: 420,
            child: TrJsonView(
              controller: controller,
              onChanged: (value) => changedValue = value,
              onErrorsChanged: (errors) => changedErrors = errors,
            ),
          ),
        ),
      );
      await tester.pump();

      controller.setText('{"a": }');
      await tester.pump();
      expect(changedErrors, isNotEmpty);
      expect(find.textContaining('Inválido'), findsWidgets);
      expect(tester.takeException(), isNull);

      controller.setText('{"a": 9}');
      await tester.pump();
      expect(changedValue, {'a': 9});
      expect(changedErrors, isEmpty);
    });

    testWidgets('sem altura limitada mas com pai SizedBox não estoura', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          child: const SizedBox(
            height: 200,
            child: TrJsonView(json: '{"a": [1, 2, 3], "b": {"c": true}}'),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    });

    testWidgets('readOnly não mostra ações de edição', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          child: const SizedBox(
            height: 360,
            child: TrJsonView(json: '{"a": 1}', readOnly: true),
          ),
        ),
      );
      await tester.pump();
      expect(find.byTooltip('Remover'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });
}
