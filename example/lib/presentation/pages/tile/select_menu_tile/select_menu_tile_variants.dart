import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrSelectMenuTile].
class SelectMenuTileVariantsPage extends StatelessWidget {
  /// Creates a [SelectMenuTileVariantsPage].
  const SelectMenuTileVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Variantes de TrSelectMenuTile',
      description: 'Uso não controlado (initialValue) e estado desabilitado.',
      componentPath:
          'lib/src/components/select_menu_tile/tr_select_menu_tile.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ComponentSection(
            title: 'Não Controlado',
            description: 'Gerencia estado interno a partir de initialValue.',
            child: TrSelectMenuTile<String>(
              title: const Text('Fuso Horário'),
              initialValue: 'BRT (UTC-3)',
              options: const <TrSelectMenuTileOption<String>>[
                TrSelectMenuTileOption<String>(
                  value: 'BRT (UTC-3)',
                  title: Text('BRT (UTC-3)'),
                ),
                TrSelectMenuTileOption<String>(
                  value: 'UTC',
                  title: Text('UTC'),
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.md),
          const ComponentSection(
            title: 'Desabilitado',
            description: 'Bloqueia abertura do popover quando enabled: false.',
            child: TrSelectMenuTile<String>(
              title: Text('Região'),
              initialValue: 'Brasil',
              enabled: false,
              options: <TrSelectMenuTileOption<String>>[
                TrSelectMenuTileOption<String>(
                  value: 'Brasil',
                  title: Text('Brasil'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
