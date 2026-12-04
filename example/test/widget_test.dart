import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui_example/main.dart';

void main() {
  testWidgets('TramaUIExampleApp renders home screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TramaUIExampleApp());
    await tester.pumpAndSettle();

    expect(find.text('Trama UI'), findsWidgets);
  });
}
