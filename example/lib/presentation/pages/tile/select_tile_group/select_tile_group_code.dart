import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples for [TrSelectTileGroup].
class SelectTileGroupCodePage extends StatelessWidget {
  /// Creates a [SelectTileGroupCodePage].
  const SelectTileGroupCodePage({super.key});

  static const String _snippet = '''TrSelectTileGroup<String>(
  label: const Text('Conectividade'),
  multiSelect: true,
  initialValue: const {'Wi-Fi'},
  validator: (value) =>
      (value == null || value.isEmpty) ? 'Selecione ao menos um item' : null,
  children: const [
    TrSelectTile(value: 'Wi-Fi', title: Text('Wi-Fi')),
    TrSelectTile(value: 'Bluetooth', title: Text('Bluetooth')),
    TrSelectTile(value: 'NFC', title: Text('NFC')),
  ],
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return DocumentationPage(
      title: 'Código — TrSelectTileGroup',
      description: 'Exemplo com TrSelectTileGroupController e FormField.',
      componentPath:
          'lib/src/components/select_tile_group/tr_select_tile_group.dart',
      child: ComponentSection(
        title: 'Uso Básico',
        description: 'Seleção múltipla com validação de formulário.',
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
