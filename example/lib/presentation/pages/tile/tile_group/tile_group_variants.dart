import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrTileGroup].
class TileGroupVariantsPage extends StatelessWidget {
  /// Creates a [TileGroupVariantsPage].
  const TileGroupVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Variantes de TrTileGroup',
      description: 'Com erro, sem divisores e lista vazia segura.',
      componentPath: 'lib/src/components/tile_group/tr_tile_group.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ComponentSection(
            title: 'Estado de Erro',
            description: 'Borda e mensagem de erro abaixo do grupo.',
            child: TrTileGroup(
              label: const Text('Permissões'),
              error: const Text('Selecione ao menos uma permissão.'),
              children: const <Widget>[
                TrTile(title: Text('Leitura')),
                TrTile(title: Text('Escrita')),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.md),
          const ComponentSection(
            title: 'Sem Divisores',
            description: 'showDividers: false oculta os separadores internos.',
            child: TrTileGroup(
              showDividers: false,
              children: <Widget>[
                TrTile(title: Text('Item A')),
                TrTile(title: Text('Item B')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
