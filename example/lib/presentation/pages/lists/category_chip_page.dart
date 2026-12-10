import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/component_doc_tabs_scaffold.dart';
import 'category_chip/category_chip_accessibility.dart';
import 'category_chip/category_chip_code.dart';
import 'category_chip/category_chip_overview.dart';
import 'category_chip/category_chip_storybook.dart';
import 'category_chip/category_chip_variants.dart';

/// Documentation page for [TrCategoryItemChip].
class CategoryChipPage extends StatelessWidget {
  /// Creates a [CategoryChipPage].
  const CategoryChipPage({super.key, this.initialTabId});

  /// Optional initial tab ID override for standalone tests.
  final String? initialTabId;

  @override
  Widget build(BuildContext context) {
    return ComponentDocTabsScaffold(
      routePath: 'chip-categoria',
      initialTabId: initialTabId,
      tabs: <ComponentDocTab>[
        ComponentDocTab(
          id: 'overview',
          label: 'Visão Geral',
          icon: TrIcons.visibility,
          child: const CategoryChipOverviewPage(),
        ),
        ComponentDocTab(
          id: 'variants',
          label: 'Variantes',
          icon: TrIcons.palette,
          child: const CategoryChipVariantsPage(),
        ),
        ComponentDocTab(
          id: 'code',
          label: 'Código',
          icon: TrIcons.fileText,
          child: const CategoryChipCodePage(),
        ),
        ComponentDocTab(
          id: 'accessibility',
          label: 'Acessibilidade',
          icon: TrIcons.accessibility,
          child: const CategoryChipAccessibilityPage(),
        ),
        ComponentDocTab(
          id: 'storybook',
          label: 'Storybook',
          icon: TrIcons.bookOpen,
          child: const CategoryChipStorybookPage(),
        ),
      ],
    );
  }
}
