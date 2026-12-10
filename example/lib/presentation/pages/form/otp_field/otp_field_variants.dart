import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrOtpField].
class OtpFieldVariantsPage extends StatelessWidget {
  /// Creates a [OtpFieldVariantsPage].
  const OtpFieldVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrOtpField — Variantes',
      description:
          'Comprimentos diferentes, modo obscurecido e estado de erro.',
      child: ComponentSection(
        title: 'Configurações',
        description: 'Exemplos de TrOtpField.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const TrOtpField(length: 4, label: Text('PIN de 4 dígitos')),
            SizedBox(height: ds.spacing.md),
            const TrOtpField(
              length: 6,
              obscureText: true,
              label: Text('Código oculto'),
            ),
            SizedBox(height: ds.spacing.md),
            const TrOtpField(
              length: 6,
              label: Text('Com erro'),
              error: Text('Código inválido ou expirado'),
            ),
          ],
        ),
      ),
    );
  }
}
