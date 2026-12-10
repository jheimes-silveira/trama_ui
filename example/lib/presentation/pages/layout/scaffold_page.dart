import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'scaffold/scaffold_accessibility.dart';
import 'scaffold/scaffold_code.dart';
import 'scaffold/scaffold_overview.dart';
import 'scaffold/scaffold_storybook.dart';
import 'scaffold/scaffold_variants.dart';

/// Documentation page for [TrScaffold] and [TrFixedBottomBar].
class ScaffoldPage extends StatelessWidget {
  /// Creates a [ScaffoldPage].
  const ScaffoldPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'components/layout/scaffold',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const ScaffoldOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const ScaffoldVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const ScaffoldCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const ScaffoldAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const ScaffoldStorybookPage(),
        ),
      ],
    );
  }
}
