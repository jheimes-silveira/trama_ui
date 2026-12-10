import 'package:material_ui/material_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrButton].
class ButtonAccessibilityPage extends StatelessWidget {
  /// Creates a [ButtonAccessibilityPage].
  const ButtonAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'TrButton — Acessibilidade',
      description: 'Teclado, foco visível e Semantics.',
      child: ComponentSection(
        title: 'Boas Práticas',
        description:
            'Construído sobre TrTappable com suporte completo a teclado.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('• Ativável via Enter e Space quando focado.'),
            SizedBox(height: 8),
            Text(
              '• Em TrButton.icon, forneça sempre semanticsLabel descritivo.',
            ),
            SizedBox(height: 8),
            Text(
              '• Quando isLoading é true, cliques são bloqueados automaticamente.',
            ),
          ],
        ),
      ),
    );
  }
}
