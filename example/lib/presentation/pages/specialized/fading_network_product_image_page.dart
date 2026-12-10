import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'fading_network_product_image/fading_network_product_image_accessibility.dart';
import 'fading_network_product_image/fading_network_product_image_code.dart';
import 'fading_network_product_image/fading_network_product_image_overview.dart';
import 'fading_network_product_image/fading_network_product_image_storybook.dart';
import 'fading_network_product_image/fading_network_product_image_variants.dart';

/// Documentation page for the domain-exclusive [TrFadingNetworkProductImage].
class FadingNetworkProductImagePage extends StatelessWidget {
  /// Creates a [FadingNetworkProductImagePage].
  const FadingNetworkProductImagePage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'especializados/fading-network-product-image',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const FadingNetworkProductImageOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const FadingNetworkProductImageVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const FadingNetworkProductImageCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const FadingNetworkProductImageAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const FadingNetworkProductImageStorybookPage(),
        ),
      ],
    );
  }
}
