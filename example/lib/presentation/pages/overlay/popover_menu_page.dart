import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'popover_menu/popover_menu_accessibility.dart';
import 'popover_menu/popover_menu_code.dart';
import 'popover_menu/popover_menu_overview.dart';
import 'popover_menu/popover_menu_storybook.dart';
import 'popover_menu/popover_menu_variants.dart';

/// Documentation page for `TrPopoverMenu`.
class PopoverMenuPage extends StatelessWidget {
  /// Creates a [PopoverMenuPage].
  const PopoverMenuPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/overlay/popover-menu',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const PopoverMenuOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const PopoverMenuVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const PopoverMenuCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const PopoverMenuAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const PopoverMenuStorybookPage(),
        ),
      ],
    );
  }
}
