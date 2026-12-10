import 'package:material_ui/material_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrSelectTileGroup].
class SelectTileGroupAccessibilityPage extends StatelessWidget {
  /// Creates a [SelectTileGroupAccessibilityPage].
  const SelectTileGroupAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'Acessibilidade — TrSelectTileGroup',
      description: 'Semântica de seleção/checagem e bloqueio de itens.',
      componentPath:
          'lib/src/components/select_tile_group/tr_select_tile_group.dart',
      child: ComponentSection(
        title: 'Diretrizes',
        description: 'Boas práticas garantidas pelo componente.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '• Cada opção expõe Semantics(selected, checked, enabled) coerentes com o estado atual.',
            ),
            SizedBox(height: 8),
            Text(
              '• Itens com enabled: false ignoram toques e não alteram o controller.',
            ),
            SizedBox(height: 8),
            Text(
              '• Integrado a FormField para anunciar erros de validação abaixo do grupo.',
            ),
          ],
        ),
      ),
    );
  }
}
