import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrOtpField].
class OtpFieldCodePage extends StatelessWidget {
  /// Creates a [OtpFieldCodePage].
  const OtpFieldCodePage({super.key});

  static const String _snippet = '''
TrOtpField(
  length: 6,
  numericOnly: true,
  label: const Text('Código de verificação'),
  onCompleted: (code) => verifyOtp(code),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrOtpField — Código',
      description: 'Exemplo de uso de TrOtpField.',
      child: ComponentSection(
        title: 'Uso Básico',
        description:
            'Distribui automaticamente códigos colados e dispara onCompleted.',
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.surfaceContainerHighest,
            borderRadius: ds.borderRadius.sm,
          ),
          child: SelectableText(
            _snippet,
            style: ds.typography.bodySmall.copyWith(fontFamily: 'monospace'),
          ),
        ),
      ),
    );
  }
}
