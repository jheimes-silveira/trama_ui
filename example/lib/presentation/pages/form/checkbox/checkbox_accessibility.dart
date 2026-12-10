import 'package:material_ui/material_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrCheckbox].
class CheckboxAccessibilityPage extends StatelessWidget {
  /// Creates a [CheckboxAccessibilityPage].
  const CheckboxAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'TrCheckbox — Acessibilidade',
      description: 'Semantics checked/enabled e navegação por teclado.',
      child: ComponentSection(
        title: 'Boas Práticas',
        description: 'Expõe Semantics(checked: value, enabled: isInteractive).',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('• Alternável via Space ou Enter quando focado.'),
            SizedBox(height: 8),
            Text('• Bloqueia totalmente interações quando enabled é false.'),
          ],
        ),
      ),
    );
  }
}
