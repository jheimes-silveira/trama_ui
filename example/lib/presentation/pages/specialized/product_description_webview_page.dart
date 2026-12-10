import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'product_description_webview/product_description_webview_accessibility.dart';
import 'product_description_webview/product_description_webview_code.dart';
import 'product_description_webview/product_description_webview_overview.dart';
import 'product_description_webview/product_description_webview_storybook.dart';
import 'product_description_webview/product_description_webview_variants.dart';

/// Documentation page for the domain-exclusive [TrProductDescriptionWebView].
class ProductDescriptionWebViewPage extends StatelessWidget {
  /// Creates a [ProductDescriptionWebViewPage].
  const ProductDescriptionWebViewPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'especializados/product-description-webview',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const ProductDescriptionWebViewOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const ProductDescriptionWebViewVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const ProductDescriptionWebViewCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const ProductDescriptionWebViewAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const ProductDescriptionWebViewStorybookPage(),
        ),
      ],
    );
  }
}
