import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'product_image_empty/product_image_empty_accessibility.dart';
import 'product_image_empty/product_image_empty_code.dart';
import 'product_image_empty/product_image_empty_overview.dart';
import 'product_image_empty/product_image_empty_storybook.dart';
import 'product_image_empty/product_image_empty_variants.dart';

/// Documentation page for the domain-exclusive [TrProductImageEmpty].
class ProductImageEmptyPage extends StatelessWidget {
  /// Creates a [ProductImageEmptyPage].
  const ProductImageEmptyPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'especializados/product-image-empty',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const ProductImageEmptyOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const ProductImageEmptyVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const ProductImageEmptyCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const ProductImageEmptyAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const ProductImageEmptyStorybookPage(),
        ),
      ],
    );
  }
}
