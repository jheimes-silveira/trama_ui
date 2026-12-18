import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/navigation/sidebar/sidebar_page.dart';
import 'package:trama_ui_example/presentation/pages/navigation/sidebar/tabs/sidebar_overview.dart';

void main() {
  Widget buildTestApp() {
    return MaterialApp(
      theme: TrTheme.light(),
      home: const Scaffold(
        body: SizedBox(
          width: 1280,
          height: 1200,
          child: SidebarOverview(info: sidebarInfo),
        ),
      ),
    );
  }

  group('SidebarOverview — renderização e playground', () {
    testWidgets(
      'renderiza TrSidebar no playground e nas seções de visão geral sem erros',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 1200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(buildTestApp());
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.byType(SidebarOverview), findsOneWidget);
        expect(find.byType(TrSidebar), findsWidgets);
      },
    );
  });
}
