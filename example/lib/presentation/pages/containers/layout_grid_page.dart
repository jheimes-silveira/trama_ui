import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'layout_grid/layout_grid_accessibility.dart';
import 'layout_grid/layout_grid_code.dart';
import 'layout_grid/layout_grid_overview.dart';
import 'layout_grid/layout_grid_storybook.dart';
import 'layout_grid/layout_grid_variants.dart';

/// Documentation page for [TrLayoutGrid].
class LayoutGridPage extends StatelessWidget {
  /// Creates a [LayoutGridPage].
  const LayoutGridPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/containers/layout-grid',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const LayoutGridOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const LayoutGridVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const LayoutGridCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const LayoutGridAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const LayoutGridStorybookPage(),
        ),
      ],
    );
  }
}
