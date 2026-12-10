import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples for [TrTileGroup].
class TileGroupCodePage extends StatelessWidget {
  /// Creates a [TileGroupCodePage].
  const TileGroupCodePage({super.key});

  static const String _snippet = '''TrTileGroup(
  label: const Text('Conta'),
  description: const Text('Preferências gerais'),
  children: <Widget>[
    TrTile(title: const Text('Perfil'), onPress: () {}),
    TrTile(title: const Text('Segurança'), onPress: () {}),
    TrTile(title: const Text('Privacidade'), onPress: () {}),
  ],
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return DocumentationPage(
      title: 'Código — TrTileGroup',
      description: 'Exemplo de agrupamento com divisores automáticos.',
      componentPath: 'lib/src/components/tile_group/tr_tile_group.dart',
      child: ComponentSection(
        title: 'Uso Básico',
        description: 'TrTileGroup insere N-1 TrDivider entre os filhos.',
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.surfaceContainerHighest,
            borderRadius: ds.borderRadius.sm,
          ),
          child: SelectableText(
            _snippet,
            style: ds.typography.bodySmall.copyWith(fontFamily: 'monospace'),
          ),
        ),
      ),
    );
  }
}
