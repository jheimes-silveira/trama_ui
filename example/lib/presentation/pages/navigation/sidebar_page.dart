import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'sidebar/sidebar_accessibility.dart';
import 'sidebar/sidebar_code.dart';
import 'sidebar/sidebar_overview.dart';
import 'sidebar/sidebar_storybook.dart';
import 'sidebar/sidebar_variants.dart';

/// Documentation page for `TrSidebar`.
class SidebarPage extends StatelessWidget {
  /// Creates a [SidebarPage].
  const SidebarPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/navigation/sidebar',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const SidebarOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const SidebarVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const SidebarCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const SidebarAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const SidebarStorybookPage(),
        ),
      ],
    );
  }
}
