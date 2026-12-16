import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/app_router.dart';
import 'package:trama_ui_example/data/models/menu_model.dart';
import 'package:trama_ui_example/main.dart';
import 'package:trama_ui_example/presentation/pages/data_presentation/tr_json_view_page.dart';
import 'package:trama_ui_example/presentation/widgets/component_doc_tabs_scaffold.dart';

/// Headless audit of the TrJsonView example page.
///
/// Mirrors the Divider pattern (5 standardized tabs) and proves, without
/// rendering the app on a real device/screen, that:
///  1. the sidebar menu item resolves to a route (RouteMapping);
///  2. clicking the menu item navigates to the TrJsonView page;
///  3. every tab deep-link renders its functional example with no exception.
void main() {
  group('TrJsonView — menu/route wiring (Divider pattern)', () {
    test('RouteMapping resolves tr-json-view bidirectionally', () {
      expect(RouteMapping.getPath('tr-json-view'), AppRoutes.jsonView);
      expect(RouteMapping.getId('/${AppRoutes.jsonView}'), 'tr-json-view');

      final sections = getMenuSections();
      final item = sections
          .expand((section) => section.items)
          .firstWhere((item) => item.id == 'tr-json-view');
      expect(item.title, 'JsonView');
      expect(item.pageBuilder, isNotNull);
      expect(item.pageBuilder!(), isA<TrJsonViewPage>());
    });

    testWidgets('clicking JsonView in the sidebar navigates to the functional '
        'TrJsonView page (headless, via the real example app)', (tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(const TramaUIExampleApp());
      await tester.pumpAndSettle();

      // Filter the sidebar so the item is reachable without manual scroll.
      final searchField = find
          .descendant(
            of: find.byType(TrSidebar),
            matching: find.byType(TextField),
          )
          .first;
      await tester.enterText(searchField, 'JsonView');
      await tester.pumpAndSettle();

      final menuItems = find.descendant(
        of: find.byType(TrSidebar),
        matching: find.text('JsonView'),
      );
      expect(menuItems, findsWidgets);

      // The sidebar tree can contain duplicated label widgets; tap each
      // candidate until the route actually changes.
      var navigated = false;
      final candidateCount = menuItems.evaluate().length;
      for (var i = 0; i < candidateCount && !navigated; i++) {
        final candidate = menuItems.at(i);
        await tester.ensureVisible(candidate);
        await tester.pumpAndSettle();
        await tester.tap(candidate, warnIfMissed: false);
        await tester.pumpAndSettle();
        navigated = find.byType(TrJsonViewPage).evaluate().isNotEmpty;
      }
      expect(
        navigated,
        isTrue,
        reason: 'Sidebar item "JsonView" did not navigate',
      );

      expect(tester.takeException(), isNull);

      // Navigation landed on the json-view route.
      final pageElement = tester.element(find.byType(TrJsonViewPage));
      final router = GoRouter.of(pageElement);
      expect(
        router.routeInformationProvider.value.uri.path,
        '/${AppRoutes.jsonView}',
      );

      // Same 5-tab structure as DividerPage.
      final scaffold = tester.widget<ComponentDocTabsScaffold>(
        find.byType(ComponentDocTabsScaffold),
      );
      expect(
        scaffold.tabs.map((tab) => tab.id).toList(),
        equals(<String>[
          'overview',
          'variants',
          'code',
          'accessibility',
          'storybook',
        ]),
      );
      for (final label in <String>[
        'Visão Geral',
        'Variantes',
        'Código',
        'Acessibilidade',
        'Storybook',
      ]) {
        expect(
          find.descendant(of: find.byType(TabBar), matching: find.text(label)),
          findsOneWidget,
          reason: 'Missing tab "$label"',
        );
      }

      // Overview playground is functional: real TrJsonView instances.
      expect(find.byType(TrJsonView), findsWidgets);
      expect(find.textContaining('Configuração de backoffice'), findsWidgets);
    });

    testWidgets('every ?tab= deep-link renders without exception (headless)', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final router = createAppRouter(
        themeModeBuilder: () => ThemeMode.light,
        onThemeModeChanged: () {},
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        MaterialApp.router(
          theme: TrTheme.light(),
          darkTheme: TrTheme.dark(),
          routerConfig: router,
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      const tabIds = <String>[
        'overview',
        'variants',
        'code',
        'accessibility',
        'storybook',
      ];

      for (final tabId in tabIds) {
        router.go('/${AppRoutes.jsonView}?tab=$tabId');
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        expect(
          tester.takeException(),
          isNull,
          reason: 'Exception on ?tab=$tabId',
        );
        expect(
          find.byType(TrJsonViewPage),
          findsOneWidget,
          reason: 'JsonView page missing on ?tab=$tabId',
        );
        expect(
          router.routeInformationProvider.value.uri.queryParameters['tab'],
          equals(tabId),
          reason: 'Deep-link ?tab=$tabId not preserved',
        );

        switch (tabId) {
          case 'overview':
            expect(find.byType(TrJsonView), findsWidgets);
            expect(
              find.textContaining('Configuração de backoffice'),
              findsWidgets,
            );
          case 'variants':
            expect(find.byType(TrJsonView), findsWidgets);
            expect(find.textContaining('Vista em árvore'), findsWidgets);
          case 'code':
            expect(find.text('Uso básico'), findsWidgets);
          case 'accessibility':
            expect(find.textContaining('Informações e Relações'), findsWidgets);
          case 'storybook':
            // Exactly one functional preview instance on the storybook tab.
            expect(find.byType(TrJsonView), findsOneWidget);
        }
      }

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 300));
    });
  });
}
