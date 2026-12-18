import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/tile_group_accessibility.dart';
import 'tabs/tile_group_code.dart';
import 'tabs/tile_group_overview.dart';
import 'tabs/tile_group_storybook.dart';
import 'tabs/tile_group_variants.dart';

/// Metadados canônicos de documentação do componente `TrTileGroup`.
const tileGroupInfo = ComponentDocumentationInfo(
  title: 'TrTileGroup',
  description:
      'Contêiner de superfície com borda que agrupa uma lista de TrTile, '
      'inserindo divisores automáticos entre filhos adjacentes, suprimindo '
      'bordas individuais via TrTileGroupScope e suportando rótulo, descrição, '
      'erro e rolagem por maxHeight.',
  componentPath: 'lib/src/components/tile_group/tr_tile_group.dart',
  routePath: 'components/tile/tile-group',
);

/// Página de documentação do componente `TrTileGroup`.
final class TileGroupPage extends ComponentDocumentationPage<TrTileGroup> {
  /// Cria uma [TileGroupPage].
  const TileGroupPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => tileGroupInfo;

  @override
  ComponentOverviewTab<TrTileGroup> get overview =>
      const TileGroupOverview(info: tileGroupInfo);

  @override
  ComponentVariantsTab<TrTileGroup> get variants =>
      const TileGroupVariants(info: tileGroupInfo);

  @override
  ComponentCodeTab<TrTileGroup> get code =>
      const TileGroupCode(info: tileGroupInfo);

  @override
  ComponentAccessibilityTab<TrTileGroup> get accessibility =>
      const TileGroupAccessibility(info: tileGroupInfo);

  @override
  ComponentStorybookTab<TrTileGroup> get storybook =>
      const TileGroupStorybook(info: tileGroupInfo);
}
