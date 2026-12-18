import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/category_chip_accessibility.dart';
import 'tabs/category_chip_code.dart';
import 'tabs/category_chip_overview.dart';
import 'tabs/category_chip_storybook.dart';
import 'tabs/category_chip_variants.dart';

/// Metadados canônicos de documentação do componente `TrCategoryItemChip`.
const categoryChipInfo = ComponentDocumentationInfo(
  title: 'TrCategoryItemChip',
  description:
      'Chip circular de categoria com ícone central de 24px, rótulo inferior e '
      'transição animada de estado selecionado (cor primária, borda e sombra) '
      'herdados do TrTheme.',
  componentPath: 'lib/src/components/tr_category_chip.dart',
  routePath: 'chip-categoria',
);

/// Página de documentação do componente `TrCategoryItemChip`.
final class CategoryChipPage
    extends ComponentDocumentationPage<TrCategoryItemChip> {
  /// Cria uma [CategoryChipPage].
  const CategoryChipPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => categoryChipInfo;

  @override
  ComponentOverviewTab<TrCategoryItemChip> get overview =>
      const CategoryChipOverview(info: categoryChipInfo);

  @override
  ComponentVariantsTab<TrCategoryItemChip> get variants =>
      const CategoryChipVariants(info: categoryChipInfo);

  @override
  ComponentCodeTab<TrCategoryItemChip> get code =>
      const CategoryChipCode(info: categoryChipInfo);

  @override
  ComponentAccessibilityTab<TrCategoryItemChip> get accessibility =>
      const CategoryChipAccessibility(info: categoryChipInfo);

  @override
  ComponentStorybookTab<TrCategoryItemChip> get storybook =>
      const CategoryChipStorybook(info: categoryChipInfo);
}
