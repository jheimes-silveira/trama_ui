import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'list_horizontal/list_horizontal_accessibility.dart';
import 'list_horizontal/list_horizontal_code.dart';
import 'list_horizontal/list_horizontal_overview.dart';
import 'list_horizontal/list_horizontal_storybook.dart';
import 'list_horizontal/list_horizontal_variants.dart';

/// Documentation page for [TrListHorizontal].
class ListHorizontalPage extends StatelessWidget {
  /// Creates a [ListHorizontalPage].
  const ListHorizontalPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'lista-horizontal',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const ListHorizontalOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const ListHorizontalVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const ListHorizontalCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const ListHorizontalAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const ListHorizontalStorybookPage(),
        ),
      ],
    );
  }
}
