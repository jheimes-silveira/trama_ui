import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrTileGroup].
class TileGroupOverviewPage extends StatelessWidget {
  /// Creates a [TileGroupOverviewPage].
  const TileGroupOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrTileGroup',
      description:
          'Agrupa mÃºltiplos TrTile em um contÃªiner com borda compartilhada, label/description/error opcionais e inserÃ§Ã£o automÃ¡tica de exatamente N-1 divisores.',
      componentPath: 'lib/src/components/tile_group/tr_tile_group.dart',
      child: ComponentSection(
        title: 'Exemplo Agrupado',
        description:
            'TrÃªs tiles agrupados com 2 divisores internos automÃ¡ticos.',
        child: TrTileGroup(
          label: const Text('ConfiguraÃ§Ãµes da Conta'),
          description: const Text('Gerencie seus dados de acesso e seguranÃ§a.'),
          children: <Widget>[
            TrTile(
              prefix: TrIcon(TrIcons.person),
              title: const Text('Perfil'),
              suffix: TrIcon(TrIcons.chevronRight),
              onPress: () {},
            ),
            TrTile(
              prefix: TrIcon(TrIcons.palette),
              title: const Text('SeguranÃ§a'),
              suffix: TrIcon(TrIcons.chevronRight),
              onPress: () {},
            ),
            TrTile(
              prefix: TrIcon(TrIcons.visibility),
              title: const Text('Privacidade'),
              suffix: TrIcon(TrIcons.chevronRight),
              onPress: () {},
            ),
          ],
        ),
      ),
    );
  }
}
