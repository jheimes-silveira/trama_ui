import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'bottom_navigation_bar/bottom_navigation_bar_accessibility.dart';
import 'bottom_navigation_bar/bottom_navigation_bar_code.dart';
import 'bottom_navigation_bar/bottom_navigation_bar_overview.dart';
import 'bottom_navigation_bar/bottom_navigation_bar_storybook.dart';
import 'bottom_navigation_bar/bottom_navigation_bar_variants.dart';

/// Documentation page for `TrBottomNavigationBar`.
class BottomNavigationBarPage extends StatelessWidget {
  /// Creates a [BottomNavigationBarPage].
  const BottomNavigationBarPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/navigation/bottom-navigation-bar',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const BottomNavigationBarOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const BottomNavigationBarVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const BottomNavigationBarCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const BottomNavigationBarAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const BottomNavigationBarStorybookPage(),
        ),
      ],
    );
  }
}
