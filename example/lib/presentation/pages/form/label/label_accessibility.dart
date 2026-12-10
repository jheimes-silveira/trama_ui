import 'package:material_ui/material_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrLabel].
class LabelAccessibilityPage extends StatelessWidget {
  /// Creates a [LabelAccessibilityPage].
  const LabelAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'TrLabel — Acessibilidade',
      description: 'Diretrizes de acessibilidade e anúncios semânticos.',
      child: ComponentSection(
        title: 'Boas Práticas',
        description: 'Mensagens de erro usam Semantics(liveRegion: true) para anúncio imediato.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '• Mensagens de erro são anunciadas dinamicamente como live region.',
            ),
            SizedBox(height: 8),
            Text(
              '• Cores de erro e desabilitado respeitam os tokens de TrTheme.light() e TrTheme.dark().',
            ),
          ],
        ),
      ),
    );
  }
}
