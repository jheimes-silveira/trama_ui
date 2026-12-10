import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'selection_group/selection_group_accessibility.dart';
import 'selection_group/selection_group_code.dart';
import 'selection_group/selection_group_overview.dart';
import 'selection_group/selection_group_storybook.dart';
import 'selection_group/selection_group_variants.dart';

/// Documentation page for the selection group component.
class SelectionGroupPage extends StatelessWidget {
  /// Creates a [SelectionGroupPage].
  const SelectionGroupPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'grupo-selecao',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const SelectionGroupOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const SelectionGroupVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const SelectionGroupCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const SelectionGroupAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const SelectionGroupStorybookPage(),
        ),
      ],
    );
  }
}
