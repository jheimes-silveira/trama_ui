import 'package:material_ui/material_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrTooltip].
class TooltipAccessibilityPage extends StatelessWidget {
  /// Creates a [TooltipAccessibilityPage].
  const TooltipAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'Acessibilidade — TrTooltip',
      description: 'Diretrizes de leitura de tela e ciclo de vida de timers em TrTooltip.',
      componentPath: 'lib/src/components/tooltip/tr_tooltip.dart',
      child: ComponentSection(
        title: 'Contrato Acessível',
        description: 'Garantias nativas de acessibilidade e estabilidade.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('• Expõe Semantics(tooltip: ...) para leitores de tela.'),
            SizedBox(height: 8),
            Text(
              '• Suporta hover em desktop/web e long-press em dispositivos de toque.',
            ),
            SizedBox(height: 8),
            Text(
              '• Cancela obrigatoriamente todos os timers pendentes no dispose().',
            ),
          ],
        ),
      ),
    );
  }
}
