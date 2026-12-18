// ignore_for_file: deprecated_member_use

import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/selection_group_accessibility.dart';
import 'tabs/selection_group_code.dart';
import 'tabs/selection_group_overview.dart';
import 'tabs/selection_group_storybook.dart';
import 'tabs/selection_group_variants.dart';

/// Metadados canônicos de documentação do componente `TrSelectionGroup`.
const selectionGroupInfo = ComponentDocumentationInfo(
  title: 'TrSelectionGroup',
  description:
      'Controle segmentado horizontal para seleção única entre poucas opções '
      'mutuamente exclusivas, distribuindo os itens igualmente na linha com '
      'destaque visual derivado do TrTheme. (Depreciado em favor de TrSelectGroup.)',
  componentPath: 'lib/src/components/tr_selection_group.dart',
  routePath: 'grupo-selecao',
);

/// Página de documentação do componente `TrSelectionGroup`.
final class SelectionGroupPage
    extends ComponentDocumentationPage<TrSelectionGroup<String>> {
  /// Cria uma [SelectionGroupPage].
  const SelectionGroupPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => selectionGroupInfo;

  @override
  ComponentOverviewTab<TrSelectionGroup<String>> get overview =>
      const SelectionGroupOverview(info: selectionGroupInfo);

  @override
  ComponentVariantsTab<TrSelectionGroup<String>> get variants =>
      const SelectionGroupVariants(info: selectionGroupInfo);

  @override
  ComponentCodeTab<TrSelectionGroup<String>> get code =>
      const SelectionGroupCode(info: selectionGroupInfo);

  @override
  ComponentAccessibilityTab<TrSelectionGroup<String>> get accessibility =>
      const SelectionGroupAccessibility(info: selectionGroupInfo);

  @override
  ComponentStorybookTab<TrSelectionGroup<String>> get storybook =>
      const SelectionGroupStorybook(info: selectionGroupInfo);
}
