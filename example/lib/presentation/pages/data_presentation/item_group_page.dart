import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'item_group/item_group_accessibility.dart';
import 'item_group/item_group_code.dart';
import 'item_group/item_group_overview.dart';
import 'item_group/item_group_storybook.dart';
import 'item_group/item_group_variants.dart';

/// Documentation page for [TrItemGroup].
class ItemGroupPage extends StatelessWidget {
  /// Creates an [ItemGroupPage].
  const ItemGroupPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/data-presentation/item-group',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const ItemGroupOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const ItemGroupVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const ItemGroupCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const ItemGroupAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const ItemGroupStorybookPage(),
        ),
      ],
    );
  }
}
