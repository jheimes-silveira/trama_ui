import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/popover_accessibility.dart';
import 'tabs/popover_code.dart';
import 'tabs/popover_overview.dart';
import 'tabs/popover_storybook.dart';
import 'tabs/popover_variants.dart';

/// Metadados canônicos de documentação do componente `TrPopover`.
const popoverInfo = ComponentDocumentationInfo(
  title: 'TrPopover',
  description:
      'Superfície flutuante ancorada construída sobre TrPortal, com '
      'reposicionamento automático na viewport, fechamento por toque externo '
      'via TapRegion, suporte à tecla Escape e herança de TrTheme.',
  componentPath: 'lib/src/components/popover/tr_popover.dart',
  routePath: 'components/overlay/popover',
);

/// Página de documentação do componente `TrPopover`.
final class PopoverPage extends ComponentDocumentationPage<TrPopover> {
  /// Cria uma [PopoverPage].
  const PopoverPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => popoverInfo;

  @override
  ComponentOverviewTab<TrPopover> get overview =>
      const PopoverOverview(info: popoverInfo);

  @override
  ComponentVariantsTab<TrPopover> get variants =>
      const PopoverVariants(info: popoverInfo);

  @override
  ComponentCodeTab<TrPopover> get code => const PopoverCode(info: popoverInfo);

  @override
  ComponentAccessibilityTab<TrPopover> get accessibility =>
      const PopoverAccessibility(info: popoverInfo);

  @override
  ComponentStorybookTab<TrPopover> get storybook =>
      const PopoverStorybook(info: popoverInfo);
}
