import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples for [TrSelectMenuTile].
class SelectMenuTileCodePage extends StatelessWidget {
  /// Creates a [SelectMenuTileCodePage].
  const SelectMenuTileCodePage({super.key});

  static const String _snippet = '''TrSelectMenuTile<String>(
  title: const Text('Idioma'),
  initialValue: 'Português',
  onChange: (value) {
    // atualiza preferência
  },
  options: const [
    TrSelectMenuTileOption(value: 'Português', title: Text('Português')),
    TrSelectMenuTileOption(value: 'Inglês', title: Text('Inglês')),
  ],
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return DocumentationPage(
      title: 'Código — TrSelectMenuTile',
      description: 'Exemplo de seleção via popover ancorado.',
      componentPath:
          'lib/src/components/select_menu_tile/tr_select_menu_tile.dart',
      child: ComponentSection(
        title: 'Uso Básico',
        description: 'Composição de TrTile com TrPopoverMenu.',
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
