import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/popover_menu_accessibility.dart';
import 'tabs/popover_menu_code.dart';
import 'tabs/popover_menu_overview.dart';
import 'tabs/popover_menu_storybook.dart';
import 'tabs/popover_menu_variants.dart';

/// Metadados canônicos de documentação do componente `TrPopoverMenu`.
const popoverMenuInfo = ComponentDocumentationInfo(
  title: 'TrPopoverMenu',
  description:
      'Menu popover ancorado que compõe TrPopover com TrItemGroup e TrItem, '
      'fechando automaticamente ao selecionar um item, tocar fora ou '
      'pressionar Escape, com herança completa de TrTheme.',
  componentPath: 'lib/src/components/popover_menu/tr_popover_menu.dart',
  routePath: 'components/overlay/popover-menu',
);

/// Página de documentação do componente `TrPopoverMenu`.
final class PopoverMenuPage extends ComponentDocumentationPage<TrPopoverMenu> {
  /// Cria uma [PopoverMenuPage].
  const PopoverMenuPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => popoverMenuInfo;

  @override
  ComponentOverviewTab<TrPopoverMenu> get overview =>
      const PopoverMenuOverview(info: popoverMenuInfo);

  @override
  ComponentVariantsTab<TrPopoverMenu> get variants =>
      const PopoverMenuVariants(info: popoverMenuInfo);

  @override
  ComponentCodeTab<TrPopoverMenu> get code =>
      const PopoverMenuCode(info: popoverMenuInfo);

  @override
  ComponentAccessibilityTab<TrPopoverMenu> get accessibility =>
      const PopoverMenuAccessibility(info: popoverMenuInfo);

  @override
  ComponentStorybookTab<TrPopoverMenu> get storybook =>
      const PopoverMenuStorybook(info: popoverMenuInfo);
}
