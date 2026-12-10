import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'paged_grid_view/paged_grid_view_accessibility.dart';
import 'paged_grid_view/paged_grid_view_code.dart';
import 'paged_grid_view/paged_grid_view_overview.dart';
import 'paged_grid_view/paged_grid_view_storybook.dart';
import 'paged_grid_view/paged_grid_view_variants.dart';

/// Documentation page for the domain-exclusive [TrPagedGridView].
class PagedGridViewPage extends StatelessWidget {
  /// Creates a [PagedGridViewPage].
  const PagedGridViewPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'especializados/paged-grid-view',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const PagedGridViewOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const PagedGridViewVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const PagedGridViewCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const PagedGridViewAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const PagedGridViewStorybookPage(),
        ),
      ],
    );
  }
}
