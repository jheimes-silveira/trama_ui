import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/data_table/tr_data_table.dart';
import 'package:trama_ui/src/components/layout/tr_overlay_notification_manager.dart';
import 'package:trama_ui/src/components/lists/tr_list_page_skeleton.dart';
import 'package:trama_ui/src/components/paged_grid_view/tr_paged_grid_view.dart';
import 'package:trama_ui/src/components/paged_grid_view/tr_sliver_paged_grid_view.dart';
import 'package:trama_ui/src/components/scaffold/tr_scaffold.dart';
import 'package:trama_ui/src/components/top_snackbar/tr_top_snackbar.dart';
import 'package:trama_ui/src/components/tr_app_bar.dart';
import 'package:trama_ui/src/components/tr_carousel_slider.dart';
import 'package:trama_ui/src/components/tr_layout_grid.dart';
import 'package:trama_ui/src/components/tr_refresh_indicator.dart';
import 'package:trama_ui/src/components/tr_skeleton.dart';
import 'package:trama_ui/src/helps/masks/tr_brazil_document_masks.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: TrTheme.light(),
    home: Scaffold(body: child),
  );
}

class _RowData {
  const _RowData(this.name, this.age);

  final String name;
  final int age;

  Object? operator [](String field) {
    return switch (field) {
      'name' => name,
      'age' => age,
      _ => '',
    };
  }
}

void main() {
  group('TrDataTable (native)', () {
    const rows = [
      _RowData('Carlos', 30),
      _RowData('Ana', 22),
      _RowData('Bruno', 40),
    ];

    testWidgets('renders rows, sorts, selects, and triggers actions', (
      tester,
    ) async {
      List<_RowData> selected = [];
      String? lastAction;
      TrDataTableSortConfig? lastSort;

      await tester.pumpWidget(
        _wrap(
          SizedBox(
            height: 400,
            width: 800,
            child: TrDataTable<_RowData>(
              columns: const [
                TrDataTableColumn(field: 'name', title: 'Nome', flex: 2),
                TrDataTableColumn(field: 'age', title: 'Idade', width: 100),
              ],
              rows: rows,
              selectionMode: TrDataTableSelectionMode.multiple,
              onSelectionChanged: (s) => selected = s,
              onSortChanged: (cfg) => lastSort = cfg,
              actionsColumn: TrDataTableActionColumn<_RowData>(
                actions: const [
                  TrDataTableAction(
                    key: 'delete',
                    icon: Icons.delete_outline,
                    tooltip: 'Excluir',
                    isDestructive: true,
                  ),
                ],
                onActionTap: (key, row) => lastAction = '$key:${row.name}',
              ),
            ),
          ),
        ),
      );

      expect(find.text('Carlos'), findsOneWidget);
      expect(find.text('Ana'), findsOneWidget);

      // Sort by Nome ascending
      await tester.tap(find.text('Nome'));
      await tester.pump();
      expect(lastSort?.field, 'name');
      expect(lastSort?.state, TrDataTableSortState.ascending);

      // Select first row (Ana after ascending sort)
      await tester.tap(find.text('Ana'));
      await tester.pump();
      expect(selected.length, 1);
      expect(selected.first.name, 'Ana');

      // Trigger action button
      await tester.tap(find.byIcon(Icons.delete_outline).first);
      await tester.pump();
      expect(lastAction, 'delete:Ana');
    });

    testWidgets('renders loading and empty states', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const TrDataTable<_RowData>(
            columns: [TrDataTableColumn(field: 'name', title: 'Nome')],
            rows: [],
            isLoading: true,
          ),
        ),
      );
      expect(find.text('Carregando...'), findsOneWidget);

      await tester.pumpWidget(
        _wrap(
          const TrDataTable<_RowData>(
            columns: [TrDataTableColumn(field: 'name', title: 'Nome')],
            rows: [],
          ),
        ),
      );
      expect(find.text('Nenhum dado encontrado'), findsOneWidget);
    });
  });

  group('TrSkeleton & TrListPageSkeleton (native)', () {
    testWidgets('renders enabled and disabled TrSkeleton and sliver', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(const TrSkeleton(child: Text('Loading...'))),
      );
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.byType(ShaderMask), findsOneWidget);

      await tester.pumpWidget(
        _wrap(const TrSkeleton(enabled: false, child: Text('Loaded'))),
      );
      expect(find.byType(ShaderMask), findsNothing);
      expect(find.text('Loaded'), findsOneWidget);

      await tester.pumpWidget(
        _wrap(
          const CustomScrollView(
            slivers: [
              TrSkeleton.sliver(
                child: SliverToBoxAdapter(child: Text('Sliver item')),
              ),
            ],
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 200));
      expect(find.byType(SliverOpacity), findsOneWidget);
    });

    testWidgets('renders TrListPageSkeleton', (tester) async {
      await tester.pumpWidget(
        _wrap(const TrListPageSkeleton(itemCount: 3, kpiCount: 2)),
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(TrSkeleton), findsOneWidget);
    });
  });

  group('TrCarouselSlider (native)', () {
    testWidgets('renders items, overlay and dots', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const TrCarouselSlider(
            headline: 'Destaque',
            subhead: 'Subtítulo',
            items: [Text('Slide 1'), Text('Slide 2')],
          ),
        ),
      );
      expect(find.text('Slide 1'), findsOneWidget);
      expect(find.text('Destaque'), findsOneWidget);
      expect(find.byType(PageView), findsOneWidget);
    });
  });

  group('TrRefreshIndicator (native)', () {
    testWidgets('wraps child in native RefreshIndicator', (tester) async {
      await tester.pumpWidget(
        _wrap(
          TrRefreshIndicator(
            onRefresh: () async {},
            child: ListView(children: const [Text('Item 1')]),
          ),
        ),
      );
      expect(find.byType(RefreshIndicator), findsOneWidget);
      expect(find.text('Item 1'), findsOneWidget);
    });
  });

  group('TrLayoutGrid (native)', () {
    testWidgets('renders responsive grid children', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const SizedBox(
            width: 600,
            child: TrLayoutGrid(
              minColumnWidth: 180,
              children: [Text('A'), Text('B'), Text('C'), Text('D')],
            ),
          ),
        ),
      );
      expect(find.text('A'), findsOneWidget);
      expect(find.text('D'), findsOneWidget);
    });
  });

  group('TrPagedGridView & TrSliverPagedGridView (native)', () {
    testWidgets('renders TrPagedGridView rows', (tester) async {
      await tester.pumpWidget(
        _wrap(
          TrPagedGridView(
            itemCount: 4,
            perPage: 10,
            hasMore: false,
            onLoadMore: (_) async {},
            itemBuilder: (_, index) => Text('Grid $index'),
          ),
        ),
      );
      expect(find.text('Grid 0'), findsOneWidget);
      expect(find.text('Grid 3'), findsOneWidget);
    });

    testWidgets('renders TrSliverPagedGridView rows', (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _wrap(
          CustomScrollView(
            controller: controller,
            slivers: [
              TrSliverPagedGridView(
                itemCount: 4,
                perPage: 10,
                hasMore: false,
                hostScrollController: controller,
                onLoadMore: (_) async {},
                itemBuilder: (_, index) => Text('SliverGrid $index'),
              ),
            ],
          ),
        ),
      );
      expect(find.text('SliverGrid 0'), findsOneWidget);
      expect(find.text('SliverGrid 3'), findsOneWidget);
    });
  });

  group('TrScaffold & TrScrollController (native)', () {
    testWidgets('renders scrollable appBars and updates shrink percent', (
      tester,
    ) async {
      final controller = TrScrollController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MaterialApp(
          theme: TrTheme.light(),
          home: TrScaffold(
            controller: controller,
            appBars: const [TrAppBar(title: Text('Header'))],
            body: ListView.builder(
              controller: controller,
              itemCount: 40,
              itemBuilder: (_, i) => SizedBox(height: 50, child: Text('R$i')),
            ),
          ),
        ),
      );

      expect(find.text('Header'), findsOneWidget);
      expect(controller.getShrinkedPercent(0), 0.0);

      await tester.drag(find.byType(ListView), const Offset(0, -200));
      await tester.pump();
      expect(controller.getShrinkedPercent(0), greaterThan(0.0));
    });
  });

  group('TrMaskTextInputFormatter & TrBrazilDocumentMasks (native)', () {
    test('formats CPF, CNPJ, CEP and date correctly', () {
      final cpf = TrBrazilDocumentMasks.cpf();
      final cpfResult = cpf.formatEditUpdate(
        TextEditingValue.empty,
        const TextEditingValue(text: '12345678901'),
      );
      expect(cpfResult.text, '123.456.789-01');
      expect(cpf.getUnmaskedText(), '12345678901');
      expect(cpf.isFill(), isTrue);

      final cnpj = TrBrazilDocumentMasks.cnpj(initialText: '12345678000199');
      expect(cnpj.getMaskedText(), '12.345.678/0001-99');

      final cep = TrBrazilDocumentMasks.cep(initialText: '01001000');
      expect(cep.getMaskedText(), '01001-000');

      final date = TrBrazilDocumentMasks.date(initialText: '25122026');
      expect(date.getMaskedText(), '25/12/2026');
    });
  });

  group('TrTopSnackbar & TrOverlayNotificationManager (native)', () {
    testWidgets('shows and dismisses TrOverlayNotificationManager', (
      tester,
    ) async {
      final key = GlobalKey<TrOverlayNotificationManagerState>();

      await tester.pumpWidget(
        _wrap(
          TrOverlayNotificationManager(
            key: key,
            child: const Text('App Content'),
          ),
        ),
      );

      key.currentState!.showSuccess(
        'Operação concluída',
        duration: const Duration(milliseconds: 500),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Operação concluída'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 500));
      await tester.pumpAndSettle();
      expect(find.text('Operação concluída'), findsNothing);
    });

    testWidgets('shows TrTopSnackbar.showInfo', (tester) async {
      late BuildContext capturedContext;
      await tester.pumpWidget(
        _wrap(
          Builder(
            builder: (context) {
              capturedContext = context;
              return const SizedBox.shrink();
            },
          ),
        ),
      );

      // ignore: deprecated_member_use_from_same_package
      TrTopSnackbar.showInfo(
        capturedContext,
        'Aviso nativo',
        displayDuration: const Duration(milliseconds: 100),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      expect(find.text('Aviso nativo'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Aviso nativo'), findsNothing);
    });
  });
}
