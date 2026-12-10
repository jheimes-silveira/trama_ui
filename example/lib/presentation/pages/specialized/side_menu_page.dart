import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'side_menu/side_menu_accessibility.dart';
import 'side_menu/side_menu_code.dart';
import 'side_menu/side_menu_overview.dart';
import 'side_menu/side_menu_storybook.dart';
import 'side_menu/side_menu_variants.dart';

/// Documentation page for the domain-exclusive `TrSideMenu`.
class SideMenuPage extends StatelessWidget {
  /// Creates a [SideMenuPage].
  const SideMenuPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'especializados/side-menu',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const SideMenuOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const SideMenuVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const SideMenuCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const SideMenuAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const SideMenuStorybookPage(),
        ),
      ],
    );
  }
}
