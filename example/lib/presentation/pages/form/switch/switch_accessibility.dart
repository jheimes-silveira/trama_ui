import 'package:material_ui/material_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrSwitch].
class SwitchAccessibilityPage extends StatelessWidget {
  /// Creates a [SwitchAccessibilityPage].
  const SwitchAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'TrSwitch — Acessibilidade',
      description: 'Semantics toggled/enabled e redução de movimento.',
      child: ComponentSection(
        title: 'Boas Práticas',
        description:
            'Respeita MediaQuery.disableAnimations e Semantics(toggled).',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('• Expõe Semantics(toggled: value, enabled: isInteractive).'),
            SizedBox(height: 8),
            Text(
              '• Respeita a preferência do sistema de redução de animações.',
            ),
          ],
        ),
      ),
    );
  }
}
