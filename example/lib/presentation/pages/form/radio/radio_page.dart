import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/radio_accessibility.dart';
import 'tabs/radio_code.dart';
import 'tabs/radio_overview.dart';
import 'tabs/radio_storybook.dart';
import 'tabs/radio_variants.dart';

/// Metadados canônicos de documentação do componente `TrRadio`.
const radioInfo = ComponentDocumentationInfo(
  title: 'TrRadio',
  description:
      'Controle de botão de rádio mutuamente exclusivo para selecionar um '
      'único valor em um grupo, com composição opcional de TrLabel, suporte a '
      'erro e acessibilidade completa via TrTheme.',
  componentPath: 'lib/src/components/radio/tr_radio.dart',
  routePath: 'components/form/radio',
);

/// Página de documentação do componente `TrRadio`.
final class RadioPage extends ComponentDocumentationPage<TrRadio<String>> {
  /// Cria uma [RadioPage].
  const RadioPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => radioInfo;

  @override
  ComponentOverviewTab<TrRadio<String>> get overview =>
      const RadioOverview(info: radioInfo);

  @override
  ComponentVariantsTab<TrRadio<String>> get variants =>
      const RadioVariants(info: radioInfo);

  @override
  ComponentCodeTab<TrRadio<String>> get code =>
      const RadioCode(info: radioInfo);

  @override
  ComponentAccessibilityTab<TrRadio<String>> get accessibility =>
      const RadioAccessibility(info: radioInfo);

  @override
  ComponentStorybookTab<TrRadio<String>> get storybook =>
      const RadioStorybook(info: radioInfo);
}
