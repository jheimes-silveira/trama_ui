import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

void main() {
  group('TrGridView', () {
    testWidgets(
      'renders backwards-compatible constructor inside SingleChildScrollView',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: TrGridView(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  itemCount: 4,
                  itemBuilder: (_, index) => Text('Item $index'),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        for (var i = 0; i < 4; i++) {
          expect(find.text('Item $i'), findsOneWidget);
        }
      },
    );

    testWidgets('supports masonry layout and columnSpan', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TrGridView.builder(
              layout: const TrGridLayout.masonry(),
              columns: const TrGridColumns.minExtent(150, maxCount: 3),
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              columnSpan: (i) => i == 0 ? 2 : 1,
              itemCount: 5,
              itemBuilder: (_, index) => SizedBox(
                height: 40.0 + (index * 20),
                child: Text('Masonry $index'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Masonry 0'), findsOneWidget);
      expect(find.text('Masonry 4'), findsOneWidget);
    });

    testWidgets('supports header, footer, onEndReached and TrGridController', (
      tester,
    ) async {
      final controller = TrGridController();
      var endReachedCalls = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              height: 300,
              child: TrGridView.builder(
                gridController: controller,
                crossAxisCount: 2,
                itemCount: 20,
                header: const Text('Grid Header'),
                footer: const Text('Grid Footer'),
                onEndReached: () => endReachedCalls++,
                itemBuilder: (_, index) =>
                    SizedBox(height: 60, child: Text('Tile $index')),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Grid Header'), findsOneWidget);
      expect(controller.isAttached, isTrue);

      final jumpFuture = controller.jumpToIndex(19);
      await tester.pumpAndSettle();
      await jumpFuture;

      expect(find.text('Tile 19'), findsOneWidget);
      expect(endReachedCalls, greaterThanOrEqualTo(1));
    });
  });
}
