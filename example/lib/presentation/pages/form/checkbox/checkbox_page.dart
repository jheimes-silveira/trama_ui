import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/checkbox_accessibility.dart';
import 'tabs/checkbox_code.dart';
import 'tabs/checkbox_overview.dart';
import 'tabs/checkbox_storybook.dart';
import 'tabs/checkbox_variants.dart';

/// Metadados canônicos de documentação do componente `TrCheckbox`.
const checkboxInfo = ComponentDocumentationInfo(
  title: 'TrCheckbox',
  description:
      'Controle de seleção booleano com composição opcional de TrLabel '
      '(rótulo, descrição e erro), semântica acessível e interação por teclado '
      'e ponteiro via TrTappable.',
  componentPath: 'lib/src/components/checkbox/tr_checkbox.dart',
  routePath: 'components/form/checkbox',
);

/// Página de documentação do componente `TrCheckbox`.
final class CheckboxPage extends ComponentDocumentationPage<TrCheckbox> {
  /// Cria uma [CheckboxPage].
  const CheckboxPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => checkboxInfo;

  @override
  ComponentOverviewTab<TrCheckbox> get overview =>
      const CheckboxOverview(info: checkboxInfo);

  @override
  ComponentVariantsTab<TrCheckbox> get variants =>
      const CheckboxVariants(info: checkboxInfo);

  @override
  ComponentCodeTab<TrCheckbox> get code =>
      const CheckboxCode(info: checkboxInfo);

  @override
  ComponentAccessibilityTab<TrCheckbox> get accessibility =>
      const CheckboxAccessibility(info: checkboxInfo);

  @override
  ComponentStorybookTab<TrCheckbox> get storybook =>
      const CheckboxStorybook(info: checkboxInfo);
}
