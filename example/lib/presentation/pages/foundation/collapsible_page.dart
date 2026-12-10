import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'collapsible/collapsible_accessibility.dart';
import 'collapsible/collapsible_code.dart';
import 'collapsible/collapsible_overview.dart';
import 'collapsible/collapsible_storybook.dart';
import 'collapsible/collapsible_variants.dart';

/// Documentation page for [TrCollapsible].
class CollapsiblePage extends StatelessWidget {
  /// Creates a [CollapsiblePage].
  const CollapsiblePage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/foundation/collapsible',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const CollapsibleOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const CollapsibleVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const CollapsibleCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const CollapsibleAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const CollapsibleStorybookPage(),
        ),
      ],
    );
  }
}
