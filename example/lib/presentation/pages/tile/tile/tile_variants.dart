import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrTile].
class TileVariantsPage extends StatelessWidget {
  /// Creates a [TileVariantsPage].
  const TileVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Variantes de TrTile',
      description:
          'Estados padrão, selecionado, desabilitado e somente leitura.',
      componentPath: 'lib/src/components/tile/tr_tile.dart',
      child: ComponentSection(
        title: 'Estados',
        description: 'Demonstração dos estados visuais suportados.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TrTile(
              prefix: TrIcon(TrIcons.person),
              title: const Text('Padrão interativo'),
              subtitle: const Text('Com subtítulo e sufixo'),
              suffix: TrIcon(TrIcons.chevronRight),
              onPress: () {},
            ),
            SizedBox(height: ds.spacing.sm),
            TrTile(
              prefix: TrIcon(TrIcons.check),
              title: const Text('Selecionado'),
              details: const Text('Ativo'),
              selected: true,
              onPress: () {},
            ),
            SizedBox(height: ds.spacing.sm),
            const TrTile(
              prefix: Icon(Icons.lock_outline),
              title: Text('Desabilitado'),
              subtitle: Text('Interação bloqueada'),
              enabled: false,
            ),
          ],
        ),
      ),
    );
  }
}
