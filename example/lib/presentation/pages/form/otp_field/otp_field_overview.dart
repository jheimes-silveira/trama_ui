import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrOtpField].
class OtpFieldOverviewPage extends StatefulWidget {
  /// Creates a [OtpFieldOverviewPage].
  const OtpFieldOverviewPage({super.key});

  @override
  State<OtpFieldOverviewPage> createState() => _OtpFieldOverviewPageState();
}

class _OtpFieldOverviewPageState extends State<OtpFieldOverviewPage> {
  String _completed = '';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrOtpField',
      description: 'Campo segmentado para códigos OTP com filtro numérico padrão, distribuição automática ao colar e navegação por teclado.',
      componentPath: 'lib/src/components/otp_field/tr_otp_field.dart',
      child: ComponentSection(
        title: 'Playground Interativo',
        description: 'Digite ou cole um código de 6 dígitos.',
        child: TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              TrOtpField(
                length: 6,
                label: const Text('Código de verificação'),
                description: const Text(
                  'Enviamos um código de 6 dígitos para seu e-mail.',
                ),
                onCompleted: (code) => setState(() => _completed = code),
              ),
              if (_completed.isNotEmpty) ...<Widget>[
                SizedBox(height: ds.spacing.md),
                Text('Último código concluído: $_completed'),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
