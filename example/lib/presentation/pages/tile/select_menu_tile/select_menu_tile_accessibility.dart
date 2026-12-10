import 'package:material_ui/material_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrSelectMenuTile].
class SelectMenuTileAccessibilityPage extends StatelessWidget {
  /// Creates a [SelectMenuTileAccessibilityPage].
  const SelectMenuTileAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'Acessibilidade — TrSelectMenuTile',
      description: 'Ativação por teclado, fechamento por Escape e semântica.',
      componentPath:
          'lib/src/components/select_menu_tile/tr_select_menu_tile.dart',
      child: ComponentSection(
        title: 'Diretrizes',
        description: 'Boas práticas garantidas pelo componente.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '• Abre o popover via toque ou teclado (Enter/Espaço) no TrTile.',
            ),
            SizedBox(height: 8),
            Text(
              '• Fecha automaticamente ao selecionar uma opção, clicar fora ou pressionar Escape.',
            ),
            SizedBox(height: 8),
            Text(
              '• Opções desabilitadas não são clicáveis e mantêm o valor anterior intacto.',
            ),
          ],
        ),
      ),
    );
  }
}
