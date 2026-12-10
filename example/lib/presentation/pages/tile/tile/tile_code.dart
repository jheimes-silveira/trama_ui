import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples for [TrTile].
class TileCodePage extends StatelessWidget {
  /// Creates a [TileCodePage].
  const TileCodePage({super.key});

  static const String _snippet = '''TrTile(
  prefix: TrIcon(TrIcons.notifications),
  title: const Text('Notificações'),
  subtitle: const Text('Gerencie alertas do aplicativo'),
  details: const Text('Ativo'),
  suffix: TrIcon(TrIcons.chevronRight),
  onPress: () {
    // ação ao tocar
  },
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return DocumentationPage(
      title: 'Código — TrTile',
      description: 'Exemplo de uso básico e customização via TrTileStyle.',
      componentPath: 'lib/src/components/tile/tr_tile.dart',
      child: ComponentSection(
        title: 'Uso Básico',
        description: 'Instanciação de um TrTile interativo.',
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
