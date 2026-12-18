import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/foundation/collapsible/collapsible_page.dart';
import 'package:trama_ui_example/presentation/pages/lists/carousel/carousel_page.dart';
import 'package:trama_ui_example/presentation/pages/lists/category_chip/category_chip_page.dart';
import 'package:trama_ui_example/presentation/pages/lists/list_horizontal/list_horizontal_page.dart';
import 'package:trama_ui_example/presentation/pages/lists/refresh_indicator/refresh_indicator_page.dart';
import 'package:trama_ui_example/presentation/pages/navigation/bottom_navigation_bar/bottom_navigation_bar_page.dart';
import 'package:trama_ui_example/presentation/pages/navigation/breadcrumb/breadcrumb_page.dart';
import 'package:trama_ui_example/presentation/pages/navigation/header/header_page.dart';
import 'package:trama_ui_example/presentation/pages/navigation/pagination/pagination_page.dart';
import 'package:trama_ui_example/presentation/pages/navigation/sidebar/sidebar_page.dart';
import 'package:trama_ui_example/presentation/pages/navigation/tabs/tabs_page.dart';
import 'package:trama_ui_example/presentation/pages/specialized/data_table_page.dart';
import 'package:trama_ui_example/presentation/pages/specialized/document_viewer_page.dart';
import 'package:trama_ui_example/presentation/pages/specialized/enterprise_status_page.dart';
import 'package:trama_ui_example/presentation/pages/specialized/fading_network_product_image_page.dart';
import 'package:trama_ui_example/presentation/pages/specialized/html_text_page.dart';
import 'package:trama_ui_example/presentation/pages/specialized/paged_grid_view_page.dart';
import 'package:trama_ui_example/presentation/pages/specialized/pdf_viewer_page.dart';
import 'package:trama_ui_example/presentation/pages/specialized/product_description_webview_page.dart';
import 'package:trama_ui_example/presentation/pages/specialized/product_image_empty_page.dart';
import 'package:trama_ui_example/presentation/pages/specialized/side_menu_page.dart';
import 'package:trama_ui_example/presentation/pages/specialized/timeline_page.dart';
import 'package:trama_ui_example/presentation/widgets/component_doc_tabs_scaffold.dart';
import 'package:trama_ui_example/theme/storybook_theme_config.dart';

/// Estado de construção das páginas documentais da Onda 5.
typedef _Wave5Page = ({
  String name,
  Widget Function(String? initialTabId) build,
});

const List<String> _expectedTabIds = <String>[
  'overview',
  'variants',
  'code',
  'accessibility',
  'storybook',
];

List<_Wave5Page> _buildWave5Pages() {
  return <_Wave5Page>[
    // navigation (6)
    (
      name: 'BottomNavigationBarPage',
      build: (id) => BottomNavigationBarPage(initialTabId: id),
    ),
    (name: 'BreadcrumbPage', build: (id) => BreadcrumbPage(initialTabId: id)),
    (name: 'HeaderPage', build: (id) => HeaderPage(initialTabId: id)),
    (name: 'PaginationPage', build: (id) => PaginationPage(initialTabId: id)),
    (name: 'SidebarPage', build: (id) => SidebarPage(initialTabId: id)),
    (name: 'TabsPage', build: (id) => TabsPage(initialTabId: id)),
    // foundation/collapsible
    (name: 'CollapsiblePage', build: (id) => CollapsiblePage(initialTabId: id)),
    // lists (4)
    (name: 'CarouselPage', build: (id) => CarouselPage(initialTabId: id)),
    (
      name: 'CategoryChipPage',
      build: (id) => CategoryChipPage(initialTabId: id),
    ),
    (
      name: 'ListHorizontalPage',
      build: (id) => ListHorizontalPage(initialTabId: id),
    ),
    (
      name: 'RefreshIndicatorPage',
      build: (id) => RefreshIndicatorPage(initialTabId: id),
    ),
    // specialized (11)
    (name: 'DataTablePage', build: (id) => DataTablePage(initialTabId: id)),
    (name: 'TimelinePage', build: (id) => TimelinePage(initialTabId: id)),
    (name: 'SideMenuPage', build: (id) => SideMenuPage(initialTabId: id)),
    (name: 'PdfViewerPage', build: (id) => PdfViewerPage(initialTabId: id)),
    (
      name: 'DocumentViewerPage',
      build: (id) => DocumentViewerPage(initialTabId: id),
    ),
    (
      name: 'EnterpriseStatusPage',
      build: (id) => EnterpriseStatusPage(initialTabId: id),
    ),
    (
      name: 'FadingNetworkProductImagePage',
      build: (id) => FadingNetworkProductImagePage(initialTabId: id),
    ),
    (name: 'HtmlTextPage', build: (id) => HtmlTextPage(initialTabId: id)),
    (
      name: 'PagedGridViewPage',
      build: (id) => PagedGridViewPage(initialTabId: id),
    ),
    (
      name: 'ProductDescriptionWebViewPage',
      build: (id) => ProductDescriptionWebViewPage(initialTabId: id),
    ),
    (
      name: 'ProductImageEmptyPage',
      build: (id) => ProductImageEmptyPage(initialTabId: id),
    ),
  ];
}

const List<String> _specializedNames = <String>[
  'DataTablePage',
  'TimelinePage',
  'SideMenuPage',
  'PdfViewerPage',
  'DocumentViewerPage',
  'EnterpriseStatusPage',
  'FadingNetworkProductImagePage',
  'HtmlTextPage',
  'PagedGridViewPage',
  'ProductDescriptionWebViewPage',
  'ProductImageEmptyPage',
];

Widget _wrap(Widget page) {
  return MaterialApp(
    theme: TrStorybookThemeConfig.applyTo(TrTheme.light()),
    darkTheme: TrStorybookThemeConfig.applyTo(TrTheme.dark()),
    home: page,
  );
}

/// Avança frames até a UI parar de agendar novos frames ou até um teto seguro.
///
/// Evita travar em animações/timers contínuos (auto-play de carrossel, etc.).
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 30; i++) {
    await tester.pump(const Duration(milliseconds: 40));
    if (!tester.binding.hasScheduledFrame) {
      return;
    }
  }
}

/// Desmonta a árvore para cancelar timers/animações pendentes antes do fim
/// do teste (evita "A Timer is still pending").
Future<void> _disposePage(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await _settle(tester);
}

void main() {
  group(
    'T5-CT-001 — Onda 5 renderiza as 5 abas padrão sem falha de plataforma',
    () {
      testWidgets('wave5_pages_render_5_tabs_without_platform_failure', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final pages = _buildWave5Pages();
        expect(pages, hasLength(22));

        for (final page in pages) {
          for (final tabId in _expectedTabIds) {
            await tester.pumpWidget(_wrap(page.build(tabId)));
            await _settle(tester);

            expect(
              tester.takeException(),
              isNull,
              reason: '${page.name} lançou exceção ao montar a aba "$tabId"',
            );

            expect(
              find.byType(ComponentDocTabsScaffold),
              findsOneWidget,
              reason:
                  '${page.name} deve ter exatamente 1 '
                  'ComponentDocTabsScaffold na aba "$tabId"',
            );

            final scaffold = tester.widget<ComponentDocTabsScaffold>(
              find.byType(ComponentDocTabsScaffold),
            );
            expect(
              scaffold.tabs.map((tab) => tab.id).toList(),
              equals(_expectedTabIds),
              reason: 'IDs das abas de ${page.name} divergem do padrão',
            );

            await _disposePage(tester);
          }
        }
      });
    },
  );

  group('T5-CT-002 — Fallback seguro em specialized sem WebView/PDF/rede', () {
    testWidgets('wave5_specialized_fallback_without_webview_pdf_network', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final specialized = _buildWave5Pages()
          .where((page) => _specializedNames.contains(page.name))
          .toList();
      expect(specialized, hasLength(11));

      for (final page in specialized) {
        for (final tabId in <String>['overview', 'storybook']) {
          await tester.pumpWidget(_wrap(page.build(tabId)));
          await tester.pump(const Duration(milliseconds: 500));
          await _settle(tester);

          final exception = tester.takeException();
          expect(
            exception,
            isNull,
            reason:
                '${page.name} lançou exceção de plataforma na aba '
                '"$tabId": $exception',
          );

          await _disposePage(tester);
        }
      }
    });
  });
}
