import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/layout/scaffold/scaffold_page.dart';
import 'package:trama_ui_example/presentation/pages/layout/scaffold/tabs/scaffold_storybook.dart';
import 'package:trama_ui_example/theme/storybook_theme_config.dart';

Finder _previewScaffoldFinder() => find.descendant(
  of: find.byType(ScaffoldStorybook),
  matching: find.byType(TrScaffold),
);

void main() {
  testWidgets(
    'ScaffoldPage renderiza a aba Storybook com 1 TrScaffold e sem erros',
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
          home: const ScaffoldPage(initialTabId: 'storybook'),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byType(ScaffoldStorybook), findsOneWidget);
      expect(_previewScaffoldFinder(), findsOneWidget);
    },
  );

  testWidgets(
    'ScaffoldStorybook alterna contextos de apresentação mantendo 1 TrScaffold',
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
          home: const Scaffold(body: ScaffoldStorybook(info: scaffoldInfo)),
        ),
      );
      await tester.pumpAndSettle();

      expect(_previewScaffoldFinder(), findsOneWidget);

      await tester.tap(find.text('Checkout'));
      await tester.pumpAndSettle();
      expect(_previewScaffoldFinder(), findsOneWidget);

      await tester.tap(find.text('App Mobile'));
      await tester.pumpAndSettle();
      expect(_previewScaffoldFinder(), findsOneWidget);

      await tester.tap(find.text('Isolado'));
      await tester.pumpAndSettle();
      expect(_previewScaffoldFinder(), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('ScaffoldStorybook aplica cenários prontos sem erros', (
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
        home: const Scaffold(body: ScaffoldStorybook(info: scaffoldInfo)),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Completo'));
    await tester.pumpAndSettle();

    final fullScaffold = tester.widget<TrScaffold>(_previewScaffoldFinder());
    expect(fullScaffold.header, isNotNull);
    expect(fullScaffold.sidebar, isNotNull);
    expect(fullScaffold.footer, isNotNull);

    await tester.tap(find.text('Mínimo'));
    await tester.pumpAndSettle();

    final minScaffold = tester.widget<TrScaffold>(_previewScaffoldFinder());
    expect(minScaffold.header, isNull);
    expect(minScaffold.sidebar, isNull);
    expect(minScaffold.footer, isNull);
    expect(tester.takeException(), isNull);
  });
}
