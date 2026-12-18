import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/select_menu_tile_accessibility.dart';
import 'tabs/select_menu_tile_code.dart';
import 'tabs/select_menu_tile_overview.dart';
import 'tabs/select_menu_tile_storybook.dart';
import 'tabs/select_menu_tile_variants.dart';

/// Metadados canônicos de documentação do componente `TrSelectMenuTile`.
const selectMenuTileInfo = ComponentDocumentationInfo(
  title: 'TrSelectMenuTile',
  description:
      'Tile interativo que abre um TrPopoverMenu ancorado com opções '
      'selecionáveis e reflete o valor escolhido automaticamente em '
      'TrTile.details. Suporta modo controlado e não controlado, ancoragem '
      'personalizada e integração com TrTileGroup.',
  componentPath: 'lib/src/components/select_menu_tile/tr_select_menu_tile.dart',
  routePath: 'components/tile/select-menu-tile',
);

/// Página de documentação do componente `TrSelectMenuTile`.
final class SelectMenuTilePage
    extends ComponentDocumentationPage<TrSelectMenuTile<String>> {
  /// Cria uma [SelectMenuTilePage].
  const SelectMenuTilePage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => selectMenuTileInfo;

  @override
  ComponentOverviewTab<TrSelectMenuTile<String>> get overview =>
      const SelectMenuTileOverview(info: selectMenuTileInfo);

  @override
  ComponentVariantsTab<TrSelectMenuTile<String>> get variants =>
      const SelectMenuTileVariants(info: selectMenuTileInfo);

  @override
  ComponentCodeTab<TrSelectMenuTile<String>> get code =>
      const SelectMenuTileCode(info: selectMenuTileInfo);

  @override
  ComponentAccessibilityTab<TrSelectMenuTile<String>> get accessibility =>
      const SelectMenuTileAccessibility(info: selectMenuTileInfo);

  @override
  ComponentStorybookTab<TrSelectMenuTile<String>> get storybook =>
      const SelectMenuTileStorybook(info: selectMenuTileInfo);
}
