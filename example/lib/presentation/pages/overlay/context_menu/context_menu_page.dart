import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/context_menu_accessibility.dart';
import 'tabs/context_menu_code.dart';
import 'tabs/context_menu_overview.dart';
import 'tabs/context_menu_storybook.dart';
import 'tabs/context_menu_variants.dart';

/// Metadados canônicos de documentação do componente `TrContextMenu`.
const contextMenuInfo = ComponentDocumentationInfo(
  title: 'TrContextMenu',
  description:
      'Menu de contexto acionado por clique secundário do mouse ou toque longo, '
      'construído sobre TrPortal e TrItemGroup com reposicionamento automático '
      'na viewport, fechamento por Escape e herança de TrTheme.',
  componentPath: 'lib/src/components/context_menu/tr_context_menu.dart',
  routePath: 'components/overlay/context-menu',
);

/// Página de documentação do componente `TrContextMenu`.
final class ContextMenuPage extends ComponentDocumentationPage<TrContextMenu> {
  /// Cria uma [ContextMenuPage].
  const ContextMenuPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => contextMenuInfo;

  @override
  ComponentOverviewTab<TrContextMenu> get overview =>
      const ContextMenuOverview(info: contextMenuInfo);

  @override
  ComponentVariantsTab<TrContextMenu> get variants =>
      const ContextMenuVariants(info: contextMenuInfo);

  @override
  ComponentCodeTab<TrContextMenu> get code =>
      const ContextMenuCode(info: contextMenuInfo);

  @override
  ComponentAccessibilityTab<TrContextMenu> get accessibility =>
      const ContextMenuAccessibility(info: contextMenuInfo);

  @override
  ComponentStorybookTab<TrContextMenu> get storybook =>
      const ContextMenuStorybook(info: contextMenuInfo);
}
