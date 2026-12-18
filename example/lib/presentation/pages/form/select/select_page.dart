import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/select_accessibility.dart';
import 'tabs/select_code.dart';
import 'tabs/select_overview.dart';
import 'tabs/select_storybook.dart';
import 'tabs/select_variants.dart';

/// Metadados canônicos de documentação do componente `TrSelect`.
const selectInfo = ComponentDocumentationInfo(
  title: 'TrSelect',
  description:
      'Componente dropdown de seleção única com popover ancorado, suporte a '
      'busca (TrSelect.search), seções agrupadas (TrSelectSection), limpeza '
      'rápida e herança completa do TrTheme.',
  componentPath: 'lib/src/components/select/tr_select.dart',
  routePath: 'components/form/select',
);

/// Página de documentação do componente `TrSelect`.
final class SelectPage extends ComponentDocumentationPage<TrSelect<String>> {
  /// Cria uma [SelectPage].
  const SelectPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => selectInfo;

  @override
  ComponentOverviewTab<TrSelect<String>> get overview =>
      const SelectOverview(info: selectInfo);

  @override
  ComponentVariantsTab<TrSelect<String>> get variants =>
      const SelectVariants(info: selectInfo);

  @override
  ComponentCodeTab<TrSelect<String>> get code =>
      const SelectCode(info: selectInfo);

  @override
  ComponentAccessibilityTab<TrSelect<String>> get accessibility =>
      const SelectAccessibility(info: selectInfo);

  @override
  ComponentStorybookTab<TrSelect<String>> get storybook =>
      const SelectStorybook(info: selectInfo);
}
