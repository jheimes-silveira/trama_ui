import 'package:material_ui/material_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrRadio].
class RadioAccessibilityPage extends StatelessWidget {
  /// Creates a [RadioAccessibilityPage].
  const RadioAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'TrRadio — Acessibilidade',
      description: 'Semantics selected e inMutuallyExclusiveGroup.',
      child: ComponentSection(
        title: 'Boas Práticas',
        description: 'Anunciado como opção de grupo mutuamente exclusivo.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '• Expõe Semantics(selected, inMutuallyExclusiveGroup: true, enabled).',
            ),
            SizedBox(height: 8),
            Text(
              '• Opções desabilitadas preservam o valor anterior sob qualquer toque.',
            ),
          ],
        ),
      ),
    );
  }
}
