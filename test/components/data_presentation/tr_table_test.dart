import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
// ignore: implementation_imports
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  group('TrTable — construtores e asserts', () {
    test('TrTableColumn rejeita width <= 0', () {
      expect(
        () => TrTableColumn<String>(
          label: 'A',
          cellBuilder: (context, row) => Text(row),
          width: 0,
        ),
        throwsAssertionError,
      );
    });

    test('TrTableColumn rejeita flex <= 0', () {
      expect(
        () => TrTableColumn<String>(
          label: 'A',
          cellBuilder: (context, row) => Text(row),
          flex: 0,
        ),
        throwsAssertionError,
      );
    });

    test('TrTableColumn rejeita minWidth <= 0', () {
      expect(
        () => TrTableColumn<String>(
          label: 'A',
          cellBuilder: (context, row) => Text(row),
          minWidth: 0,
        ),
        throwsAssertionError,
      );
    });

    test('TrTable rejeita colunas vazias', () {
      expect(
        () => TrTable<String>(
          columns: const <TrTableColumn<String>>[],
          rows: const <String>[],
        ),
        throwsAssertionError,
      );
    });

    test('TrTable rejeita mais de uma coluna primary', () {
      expect(
        () => TrTable<String>(
          columns: [
            TrTableColumn<String>(
              label: 'A',
              cellBuilder: (context, row) => Text(row),
              primary: true,
            ),
            TrTableColumn<String>(
              label: 'B',
              cellBuilder: (context, row) => Text(row),
              primary: true,
            ),
          ],
          rows: const <String>[],
        ),
        throwsAssertionError,
      );
    });

    test('TrTable rejeita footer com tamanho diferente de columns', () {
      expect(
        () => TrTable<String>(
          columns: [
            TrTableColumn<String>(
              label: 'A',
              cellBuilder: (context, row) => Text(row),
            ),
          ],
          rows: const <String>[],
          footer: const [Text('x'), Text('y')],
        ),
        throwsAssertionError,
      );
    });
  });

  group('TrTable — renderização', () {
    final columns = <TrTableColumn<String>>[
      TrTableColumn(label: 'Nome', cellBuilder: (context, row) => Text(row)),
      TrTableColumn(
        label: 'Valor',
        width: 100,
        alignment: TrTableColumnAlignment.end,
        cellBuilder: (context, row) => Text('valor-$row'),
      ),
    ];

    testWidgets('Renderiza header e linhas em modo scroll', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          child: SizedBox(
            width: 800,
            child: TrTable<String>(
              responsive: TrTableResponsive.scroll,
              columns: columns,
              rows: const ['a', 'b'],
            ),
          ),
        ),
      );

      expect(find.text('Nome'), findsOneWidget);
      expect(find.text('Valor'), findsOneWidget);
      expect(find.text('a'), findsOneWidget);
      expect(find.text('b'), findsOneWidget);
      expect(find.text('valor-a'), findsOneWidget);
      expect(find.text('valor-b'), findsOneWidget);
    });

    testWidgets('Renderiza cards por linha em modo cards', (tester) async {
      await tester.pumpWidget(
        buildTestApp(
          child: SizedBox(
            width: 400,
            child: TrTable<String>(
              responsive: TrTableResponsive.cards,
              columns: columns,
              rows: const ['a', 'b'],
            ),
          ),
        ),
      );

      expect(find.byType(Card), findsNWidgets(2));
    });

    testWidgets('Estado vazio usa emptyBuilder quando informado', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          child: TrTable<String>(
            columns: columns,
            rows: const <String>[],
            emptyBuilder: (context, ds) => const Text('Sem dados'),
          ),
        ),
      );

      expect(find.text('Sem dados'), findsOneWidget);
    });

    testWidgets('Estado vazio padrão quando não há emptyBuilder', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestApp(
          child: TrTable<String>(columns: columns, rows: const <String>[]),
        ),
      );

      expect(find.text('Nenhum dado encontrado'), findsOneWidget);
    });
  });
}
