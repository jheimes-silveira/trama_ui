import 'package:material_ui/material_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrSlider].
class SliderAccessibilityPage extends StatelessWidget {
  /// Creates a [SliderAccessibilityPage].
  const SliderAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'TrSlider — Acessibilidade',
      description: 'Navegação por teclado e Semantics de slider.',
      child: ComponentSection(
        title: 'Boas Práticas',
        description: 'Suporte a ArrowLeft, ArrowRight, Home e End.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '• Expõe Semantics(slider: true, value, increasedValue, decreasedValue).',
            ),
            SizedBox(height: 8),
            Text(
              '• Qualquer valor fora de [min..max] é contido deterministicamente.',
            ),
          ],
        ),
      ),
    );
  }
}
