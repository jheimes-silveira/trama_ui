import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'persistent_sheet/persistent_sheet_accessibility.dart';
import 'persistent_sheet/persistent_sheet_code.dart';
import 'persistent_sheet/persistent_sheet_overview.dart';
import 'persistent_sheet/persistent_sheet_storybook.dart';
import 'persistent_sheet/persistent_sheet_variants.dart';

/// Documentation page for `TrPersistentSheet` and `TrPersistentSheetController`.
class PersistentSheetPage extends StatelessWidget {
  /// Creates a [PersistentSheetPage].
  const PersistentSheetPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/overlay/persistent-sheet',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const PersistentSheetOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const PersistentSheetVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const PersistentSheetCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const PersistentSheetAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const PersistentSheetStorybookPage(),
        ),
      ],
    );
  }
}
