import 'package:material_ui/material_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrTileGroup].
class TileGroupAccessibilityPage extends StatelessWidget {
  /// Creates a [TileGroupAccessibilityPage].
  const TileGroupAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'Acessibilidade — TrTileGroup',
      description: 'Navegação por foco e semântica de grupo.',
      componentPath: 'lib/src/components/tile_group/tr_tile_group.dart',
      child: ComponentSection(
        title: 'Diretrizes',
        description: 'Boas práticas garantidas pelo componente.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '• Utiliza FocusTraversalGroup para manter ordem previsível de tabulação.',
            ),
            SizedBox(height: 8),
            Text(
              '• Aceita semanticsLabel para rotular o grupo para leitores de tela.',
            ),
            SizedBox(height: 8),
            Text(
              '• Quando children está vazio, não renderiza divisores nem bordas órfãs.',
            ),
          ],
        ),
      ),
    );
  }
}
