import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrSelectMenuTile].
class SelectMenuTileOverviewPage extends StatefulWidget {
  /// Creates a [SelectMenuTileOverviewPage].
  const SelectMenuTileOverviewPage({super.key});

  @override
  State<SelectMenuTileOverviewPage> createState() =>
      _SelectMenuTileOverviewPageState();
}

class _SelectMenuTileOverviewPageState
    extends State<SelectMenuTileOverviewPage> {
  String _language = 'PortuguÃªs';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSelectMenuTile',
      description:
          'Tile interativo que compÃµe TrTile e TrPopoverMenu para abrir uma lista ancorada de opÃ§Ãµes e refletir a escolha atual em details.',
      componentPath:
          'lib/src/components/select_menu_tile/tr_select_menu_tile.dart',
      child: ComponentSection(
        title: 'Playground Interativo',
        description: 'Toque no tile para abrir o menu e trocar o idioma.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            TrSelectMenuTile<String>(
              prefix: TrIcon(TrIcons.palette),
              title: const Text('Idioma'),
              subtitle: const Text('Idioma principal da interface'),
              value: _language,
              onChange: (value) => setState(() => _language = value),
              options: const <TrSelectMenuTileOption<String>>[
                TrSelectMenuTileOption<String>(
                  value: 'PortuguÃªs',
                  title: Text('PortuguÃªs'),
                ),
                TrSelectMenuTileOption<String>(
                  value: 'InglÃªs',
                  title: Text('InglÃªs'),
                ),
                TrSelectMenuTileOption<String>(
                  value: 'Espanhol',
                  title: Text('Espanhol'),
                ),
              ],
            ),
            SizedBox(height: ds.spacing.sm),
            Text(
              'Idioma selecionado: $_language',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
