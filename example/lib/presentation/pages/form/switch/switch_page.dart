import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/switch_accessibility.dart';
import 'tabs/switch_code.dart';
import 'tabs/switch_overview.dart';
import 'tabs/switch_storybook.dart';
import 'tabs/switch_variants.dart';

/// Metadados canônicos de documentação do componente `TrSwitch`.
const switchInfo = ComponentDocumentationInfo(
  title: 'TrSwitch',
  description:
      'Controle de alternância binária (ligado/desligado) com composição '
      'opcional de TrLabel, suporte a erro, integração com Form via '
      'TrSwitchFormField e herança completa do TrTheme.',
  componentPath: 'lib/src/components/switch/tr_switch.dart',
  routePath: 'components/form/switch',
);

/// Página de documentação do componente `TrSwitch`.
final class SwitchPage extends ComponentDocumentationPage<TrSwitch> {
  /// Cria uma [SwitchPage].
  const SwitchPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => switchInfo;

  @override
  ComponentOverviewTab<TrSwitch> get overview =>
      const SwitchOverview(info: switchInfo);

  @override
  ComponentVariantsTab<TrSwitch> get variants =>
      const SwitchVariants(info: switchInfo);

  @override
  ComponentCodeTab<TrSwitch> get code => const SwitchCode(info: switchInfo);

  @override
  ComponentAccessibilityTab<TrSwitch> get accessibility =>
      const SwitchAccessibility(info: switchInfo);

  @override
  ComponentStorybookTab<TrSwitch> get storybook =>
      const SwitchStorybook(info: switchInfo);
}
