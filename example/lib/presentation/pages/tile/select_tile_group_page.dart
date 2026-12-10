import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'select_tile_group/select_tile_group_accessibility.dart';
import 'select_tile_group/select_tile_group_code.dart';
import 'select_tile_group/select_tile_group_overview.dart';
import 'select_tile_group/select_tile_group_storybook.dart';
import 'select_tile_group/select_tile_group_variants.dart';

/// Documentation page for `TrSelectTileGroup`.
class SelectTileGroupPage extends StatelessWidget {
  /// Creates a [SelectTileGroupPage].
  const SelectTileGroupPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/tile/select-tile-group',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const SelectTileGroupOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const SelectTileGroupVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const SelectTileGroupCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const SelectTileGroupAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const SelectTileGroupStorybookPage(),
        ),
      ],
    );
  }
}
