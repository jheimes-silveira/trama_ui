import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'multi_select/multi_select_accessibility.dart';
import 'multi_select/multi_select_code.dart';
import 'multi_select/multi_select_overview.dart';
import 'multi_select/multi_select_storybook.dart';
import 'multi_select/multi_select_variants.dart';

/// Documentation page for `TrMultiSelect`.
class MultiSelectPage extends StatelessWidget {
  /// Creates a [MultiSelectPage].
  const MultiSelectPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/form/multi-select',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const MultiSelectOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const MultiSelectVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const MultiSelectCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const MultiSelectAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const MultiSelectStorybookPage(),
        ),
      ],
    );
  }
}
