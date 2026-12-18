import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/layout/resizable/resizable_page.dart';
import 'package:trama_ui_example/presentation/pages/layout/resizable/tabs/resizable_storybook.dart';
import 'package:trama_ui_example/theme/storybook_theme_config.dart';

void main() {
  testWidgets(
    'ResizablePage renderiza a aba Storybook com 1 TrResizable e sem erros',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final appTheme = TrStorybookThemeConfig.applyTo(TrTheme.light());
      await tester.pumpWidget(
        MaterialApp(
          theme: appTheme,
          darkTheme: TrStorybookThemeConfig.applyTo(TrTheme.dark()),
          home: const ResizablePage(initialTabId: 'storybook'),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byType(ResizableStorybook), findsOneWidget);
      expect(find.byType(TrResizable), findsOneWidget);
    },
  );

  testWidgets(
    'ResizableStorybook alterna contextos de apresentação mantendo 1 TrResizable',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        MaterialApp(
          theme: TrStorybookThemeConfig.applyTo(TrTheme.light()),
          home: const Scaffold(body: ResizableStorybook(info: resizableInfo)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(TrResizable), findsOneWidget);

      await tester.tap(find.text('Editor + Console'));
      await tester.pumpAndSettle();
      expect(find.byType(TrResizable), findsOneWidget);

      await tester.tap(find.text('Painel Analítico'));
      await tester.pumpAndSettle();
      expect(find.byType(TrResizable), findsOneWidget);

      await tester.tap(find.text('Isolado').first);
      await tester.pumpAndSettle();
      expect(find.byType(TrResizable), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('ResizableStorybook aplica cenários prontos sem erros', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      MaterialApp(
        theme: TrStorybookThemeConfig.applyTo(TrTheme.dark()),
        home: const Scaffold(body: ResizableStorybook(info: resizableInfo)),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Vertical 60/40'));
    await tester.pumpAndSettle();

    final verticalResizable = tester.widget<TrResizable>(
      find.byType(TrResizable),
    );
    expect(verticalResizable.axis, equals(Axis.vertical));

    await tester.tap(find.text('Mínimo 100px'));
    await tester.pumpAndSettle();

    final minResizable = tester.widget<TrResizable>(find.byType(TrResizable));
    expect(minResizable.minExtent, equals(100.0));
    expect(tester.takeException(), isNull);
  });
}
