import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/text_field_accessibility.dart';
import 'tabs/text_field_code.dart';
import 'tabs/text_field_overview.dart';
import 'tabs/text_field_storybook.dart';
import 'tabs/text_field_variants.dart';

/// Metadados canônicos de documentação do componente `TrTextField`.
const textFieldInfo = ComponentDocumentationInfo(
  title: 'TrTextField',
  description:
      'Campo de entrada de texto tematizado que integra TrLabel, botão de '
      'limpeza, alternador de visibilidade de senha, builders de prefixo/'
      'sufixo e factories de domínio brasileiro (cpf, phone, email, cpfOrCnpj, '
      'password).',
  componentPath: 'lib/src/components/text_field/tr_text_field.dart',
  routePath: 'components/form/text-field',
);

/// Página de documentação do componente `TrTextField`.
final class TextFieldPage extends ComponentDocumentationPage<TrTextField> {
  /// Cria uma [TextFieldPage].
  const TextFieldPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => textFieldInfo;

  @override
  ComponentOverviewTab<TrTextField> get overview =>
      const TextFieldOverview(info: textFieldInfo);

  @override
  ComponentVariantsTab<TrTextField> get variants =>
      const TextFieldVariants(info: textFieldInfo);

  @override
  ComponentCodeTab<TrTextField> get code =>
      const TextFieldCode(info: textFieldInfo);

  @override
  ComponentAccessibilityTab<TrTextField> get accessibility =>
      const TextFieldAccessibility(info: textFieldInfo);

  @override
  ComponentStorybookTab<TrTextField> get storybook =>
      const TextFieldStorybook(info: textFieldInfo);
}
