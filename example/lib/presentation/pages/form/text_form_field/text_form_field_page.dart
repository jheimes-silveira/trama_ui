import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/text_form_field_accessibility.dart';
import 'tabs/text_form_field_code.dart';
import 'tabs/text_form_field_overview.dart';
import 'tabs/text_form_field_storybook.dart';
import 'tabs/text_form_field_variants.dart';

/// Metadados canônicos de documentação do componente `TrTextFormField`.
const textFormFieldInfo = ComponentDocumentationInfo(
  title: 'TrTextFormField',
  description:
      'Wrapper FormField em torno de TrTextField que integra validator, '
      'onSaved, autovalidateMode, reset de formulário e exibição automática '
      'de mensagens de erro via TrTheme.',
  componentPath: 'lib/src/components/text_form_field/tr_text_form_field.dart',
  routePath: 'components/form/text-form-field',
);

/// Página de documentação do componente `TrTextFormField`.
final class TextFormFieldPage
    extends ComponentDocumentationPage<TrTextFormField> {
  /// Cria uma [TextFormFieldPage].
  const TextFormFieldPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => textFormFieldInfo;

  @override
  ComponentOverviewTab<TrTextFormField> get overview =>
      const TextFormFieldOverview(info: textFormFieldInfo);

  @override
  ComponentVariantsTab<TrTextFormField> get variants =>
      const TextFormFieldVariants(info: textFormFieldInfo);

  @override
  ComponentCodeTab<TrTextFormField> get code =>
      const TextFormFieldCode(info: textFormFieldInfo);

  @override
  ComponentAccessibilityTab<TrTextFormField> get accessibility =>
      const TextFormFieldAccessibility(info: textFormFieldInfo);

  @override
  ComponentStorybookTab<TrTextFormField> get storybook =>
      const TextFormFieldStorybook(info: textFormFieldInfo);
}
