import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/select_group_accessibility.dart';
import 'tabs/select_group_code.dart';
import 'tabs/select_group_overview.dart';
import 'tabs/select_group_storybook.dart';
import 'tabs/select_group_variants.dart';

/// Metadados canônicos de documentação do componente `TrSelectGroup`.
const selectGroupInfo = ComponentDocumentationInfo(
  title: 'TrSelectGroup',
  description:
      'Campo de formulário de seleção agrupada com suporte aos modos rádio '
      '(TrSelectGroup.radio) e checkbox (TrSelectGroup.checkbox), integrado ao '
      'Form do Flutter com validação, min/max via controller e TrTheme.',
  componentPath: 'lib/src/components/select_group/tr_select_group.dart',
  routePath: 'components/form/select-group',
);

/// Página de documentação do componente `TrSelectGroup`.
final class SelectGroupPage
    extends ComponentDocumentationPage<TrSelectGroup<String>> {
  /// Cria uma [SelectGroupPage].
  const SelectGroupPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => selectGroupInfo;

  @override
  ComponentOverviewTab<TrSelectGroup<String>> get overview =>
      const SelectGroupOverview(info: selectGroupInfo);

  @override
  ComponentVariantsTab<TrSelectGroup<String>> get variants =>
      const SelectGroupVariants(info: selectGroupInfo);

  @override
  ComponentCodeTab<TrSelectGroup<String>> get code =>
      const SelectGroupCode(info: selectGroupInfo);

  @override
  ComponentAccessibilityTab<TrSelectGroup<String>> get accessibility =>
      const SelectGroupAccessibility(info: selectGroupInfo);

  @override
  ComponentStorybookTab<TrSelectGroup<String>> get storybook =>
      const SelectGroupStorybook(info: selectGroupInfo);
}
