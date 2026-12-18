import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/tile_accessibility.dart';
import 'tabs/tile_code.dart';
import 'tabs/tile_overview.dart';
import 'tabs/tile_storybook.dart';
import 'tabs/tile_variants.dart';

/// Metadados canônicos de documentação do componente `TrTile`.
const tileInfo = ComponentDocumentationInfo(
  title: 'TrTile',
  description:
      'Linha interativa de lista que organiza prefix, title, subtitle, details '
      'e suffix sobre TrTappable. Suporta seleção, estado desabilitado, '
      'navegação por teclado e integração automática com TrTileGroup.',
  componentPath: 'lib/src/components/tile/tr_tile.dart',
  routePath: 'components/tile/tile',
);

/// Página de documentação do componente `TrTile`.
final class TilePage extends ComponentDocumentationPage<TrTile> {
  /// Cria uma [TilePage].
  const TilePage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => tileInfo;

  @override
  ComponentOverviewTab<TrTile> get overview =>
      const TileOverview(info: tileInfo);

  @override
  ComponentVariantsTab<TrTile> get variants =>
      const TileVariants(info: tileInfo);

  @override
  ComponentCodeTab<TrTile> get code => const TileCode(info: tileInfo);

  @override
  ComponentAccessibilityTab<TrTile> get accessibility =>
      const TileAccessibility(info: tileInfo);

  @override
  ComponentStorybookTab<TrTile> get storybook =>
      const TileStorybook(info: tileInfo);
}
