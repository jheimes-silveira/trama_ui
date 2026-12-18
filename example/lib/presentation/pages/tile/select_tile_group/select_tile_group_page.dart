import 'package:trama_ui/trama_ui.dart';

import '../../../../core/pages/component_documentation.dart';
import 'tabs/select_tile_group_accessibility.dart';
import 'tabs/select_tile_group_code.dart';
import 'tabs/select_tile_group_overview.dart';
import 'tabs/select_tile_group_storybook.dart';
import 'tabs/select_tile_group_variants.dart';

/// Metadados canônicos de documentação do componente `TrSelectTileGroup`.
const selectTileGroupInfo = ComponentDocumentationInfo(
  title: 'TrSelectTileGroup',
  description:
      'Grupo de tiles selecionáveis com suporte a seleção única (rádio) ou '
      'múltipla, controlador externo TrSelectTileGroupController e integração '
      'nativa com FormField (validação, onSaved e autovalidateMode).',
  componentPath:
      'lib/src/components/select_tile_group/tr_select_tile_group.dart',
  routePath: 'components/tile/select-tile-group',
);

/// Página de documentação do componente `TrSelectTileGroup`.
final class SelectTileGroupPage
    extends ComponentDocumentationPage<TrSelectTileGroup<String>> {
  /// Cria uma [SelectTileGroupPage].
  const SelectTileGroupPage({super.key, super.initialTabId});

  @override
  ComponentDocumentationInfo get info => selectTileGroupInfo;

  @override
  ComponentOverviewTab<TrSelectTileGroup<String>> get overview =>
      const SelectTileGroupOverview(info: selectTileGroupInfo);

  @override
  ComponentVariantsTab<TrSelectTileGroup<String>> get variants =>
      const SelectTileGroupVariants(info: selectTileGroupInfo);

  @override
  ComponentCodeTab<TrSelectTileGroup<String>> get code =>
      const SelectTileGroupCode(info: selectTileGroupInfo);

  @override
  ComponentAccessibilityTab<TrSelectTileGroup<String>> get accessibility =>
      const SelectTileGroupAccessibility(info: selectTileGroupInfo);

  @override
  ComponentStorybookTab<TrSelectTileGroup<String>> get storybook =>
      const SelectTileGroupStorybook(info: selectTileGroupInfo);
}
