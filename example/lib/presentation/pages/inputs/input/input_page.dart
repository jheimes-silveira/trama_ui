import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/input_accessibility.dart';
import 'tabs/input_code.dart';
import 'tabs/input_overview.dart';
import 'tabs/input_storybook.dart';
import 'tabs/input_variants.dart';

/// Metadados canônicos de documentação da página Input (`TrTextField`).
const inputInfo = ComponentDocumentationInfo(
  title: 'TrTextField',
  description:
      'Campo de entrada de texto tematizado que integra TrLabel, botão de '
      'limpeza opcional, builders de prefixo/sufixo, controle estrito de '
      'readOnly/enabled e factories de domínio brasileiro (cpf, phone, email, '
      'cpfOrCnpj e password), herdando todos os tokens do TrTheme.',
  componentPath: 'lib/src/components/text_field/tr_text_field.dart',
  routePath: 'input',
);

/// Página de documentação do componente Input (`TrTextField`).
final class InputPage extends ComponentDocumentationPage<TrTextField> {
  /// Cria uma [InputPage].
  const InputPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => inputInfo;

  @override
  ComponentOverviewTab<TrTextField> get overview =>
      const InputOverview(info: inputInfo);

  @override
  ComponentVariantsTab<TrTextField> get variants =>
      const InputVariants(info: inputInfo);

  @override
  ComponentCodeTab<TrTextField> get code => const InputCode(info: inputInfo);

  @override
  ComponentAccessibilityTab<TrTextField> get accessibility =>
      const InputAccessibility(info: inputInfo);

  @override
  ComponentStorybookTab<TrTextField> get storybook =>
      const InputStorybook(info: inputInfo);
}
