import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/button_accessibility.dart';
import 'tabs/button_code.dart';
import 'tabs/button_overview.dart';
import 'tabs/button_storybook.dart';
import 'tabs/button_variants.dart';

/// Metadados canônicos de documentação do componente `TrButton`.
const buttonInfo = ComponentDocumentationInfo(
  title: 'TrButton',
  description:
      'Botão interativo canônico com 6 variantes semânticas (TrButtonVariant), '
      'suporte a prefixo/sufixo, construtor compacto apenas com ícone '
      '(TrButton.icon) e estado de carregamento integrado com TrProgress.',
  componentPath: 'lib/src/components/button/tr_button.dart',
  routePath: 'components/form/button',
);

/// Página de documentação do componente `TrButton`.
final class ButtonPage extends ComponentDocumentationPage<TrButton> {
  /// Cria uma [ButtonPage].
  const ButtonPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => buttonInfo;

  @override
  ComponentOverviewTab<TrButton> get overview =>
      const ButtonOverview(info: buttonInfo);

  @override
  ComponentVariantsTab<TrButton> get variants =>
      const ButtonVariants(info: buttonInfo);

  @override
  ComponentCodeTab<TrButton> get code => const ButtonCode(info: buttonInfo);

  @override
  ComponentAccessibilityTab<TrButton> get accessibility =>
      const ButtonAccessibility(info: buttonInfo);

  @override
  ComponentStorybookTab<TrButton> get storybook =>
      const ButtonStorybook(info: buttonInfo);
}
