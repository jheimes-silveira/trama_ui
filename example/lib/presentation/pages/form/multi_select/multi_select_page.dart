import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/multi_select_accessibility.dart';
import 'tabs/multi_select_code.dart';
import 'tabs/multi_select_overview.dart';
import 'tabs/multi_select_storybook.dart';
import 'tabs/multi_select_variants.dart';

/// Metadados canônicos de documentação do componente `TrMultiSelect`.
const multiSelectInfo = ComponentDocumentationInfo(
  title: 'TrMultiSelect',
  description:
      'Dropdown de seleção múltipla com chips removíveis para os itens '
      'selecionados, busca integrada (TrMultiSelect.search), seções agrupadas '
      'via TrSelectSection e limites min/max.',
  componentPath: 'lib/src/components/multi_select/tr_multi_select.dart',
  routePath: 'components/form/multi-select',
);

/// Página de documentação do componente `TrMultiSelect`.
final class MultiSelectPage
    extends ComponentDocumentationPage<TrMultiSelect<String>> {
  /// Cria uma [MultiSelectPage].
  const MultiSelectPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => multiSelectInfo;

  @override
  ComponentOverviewTab<TrMultiSelect<String>> get overview =>
      const MultiSelectOverview(info: multiSelectInfo);

  @override
  ComponentVariantsTab<TrMultiSelect<String>> get variants =>
      const MultiSelectVariants(info: multiSelectInfo);

  @override
  ComponentCodeTab<TrMultiSelect<String>> get code =>
      const MultiSelectCode(info: multiSelectInfo);

  @override
  ComponentAccessibilityTab<TrMultiSelect<String>> get accessibility =>
      const MultiSelectAccessibility(info: multiSelectInfo);

  @override
  ComponentStorybookTab<TrMultiSelect<String>> get storybook =>
      const MultiSelectStorybook(info: multiSelectInfo);
}
