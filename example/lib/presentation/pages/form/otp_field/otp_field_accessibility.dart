import 'package:material_ui/material_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Accessibility guidelines for [TrOtpField].
class OtpFieldAccessibilityPage extends StatelessWidget {
  /// Creates a [OtpFieldAccessibilityPage].
  const OtpFieldAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const DocumentationPage(
      title: 'TrOtpField — Acessibilidade',
      description: 'Navegação por teclado e suporte a colagem completa.',
      child: ComponentSection(
        title: 'Boas Práticas',
        description: 'Facilita preenchimento via teclado, backspace e colagem.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '• Suporta navegação com ArrowLeft, ArrowRight e Backspace entre dígitos.',
            ),
            SizedBox(height: 8),
            Text(
              '• Colar o código completo preenche todos os campos automaticamente.',
            ),
          ],
        ),
      ),
    );
  }
}
