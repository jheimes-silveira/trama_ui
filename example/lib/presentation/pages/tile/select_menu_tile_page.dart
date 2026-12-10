import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'select_menu_tile/select_menu_tile_accessibility.dart';
import 'select_menu_tile/select_menu_tile_code.dart';
import 'select_menu_tile/select_menu_tile_overview.dart';
import 'select_menu_tile/select_menu_tile_storybook.dart';
import 'select_menu_tile/select_menu_tile_variants.dart';

/// Documentation page for `TrSelectMenuTile`.
class SelectMenuTilePage extends StatelessWidget {
  /// Creates a [SelectMenuTilePage].
  const SelectMenuTilePage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/tile/select-menu-tile',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const SelectMenuTileOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const SelectMenuTileVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const SelectMenuTileCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const SelectMenuTileAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const SelectMenuTileStorybookPage(),
        ),
      ],
    );
  }
}
