import 'package:flutter/material.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrTile].
class TileAccessibilityPage extends StatelessWidget {
  /// Creates a [TileAccessibilityPage].
  const TileAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'Acessibilidade — TrTile',
      description:
          'Semântica, foco por teclado e estado desabilitado do componente TrTile.',
      componentPath: 'lib/src/components/tile/tr_tile.dart',
      child: ComponentSection(
        title: 'Diretrizes',
        description: 'Boas práticas garantidas pelo componente.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '• Expõe Semantics(enabled, selected, checked) automaticamente.',
            ),
            SizedBox(height: 8),
            Text(
              '• Suporta ativação via teclado (Enter e Espaço) e anel de foco via TrTappable.',
            ),
            SizedBox(height: 8),
            Text(
              '• Quando enabled: false, bloqueia callbacks e remove SemanticsFlag.isEnabled.',
            ),
          ],
        ),
      ),
    );
  }
}
