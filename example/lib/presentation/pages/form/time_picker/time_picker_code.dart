import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrTimePicker].
class TimePickerCodePage extends StatelessWidget {
  /// Creates a [TimePickerCodePage].
  const TimePickerCodePage({super.key});

  static const String _snippet = '''
final controller = TrTimePickerController(
  initialTime: TrLocalTime(14, 30),
);

TrTimePicker(
  controller: controller,
  hour24: true,
  minuteInterval: 15,
  onChanged: (time) => debugPrint('\$time'),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTimePicker — Código',
      description: 'Exemplo de uso com TrTimePickerController.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Seletor de horário em 24h com passo de 15 minutos.',
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: SelectableText(
                _snippet,
                style: ds.typography.bodySmall.copyWith(
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrTimePicker',
            description: 'Contrato público do seletor de horário.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'controller',
                  type: 'TrTimePickerController?',
                  description: 'Controlador externo do horário selecionado.',
                ),
                ParamRow(
                  param: 'hour24',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Formato de 24h ou 12h com AM/PM.',
                ),
                ParamRow(
                  param: 'hourInterval',
                  type: 'int',
                  defaultValue: '1',
                  description: 'Passo entre as horas disponíveis.',
                ),
                ParamRow(
                  param: 'minuteInterval',
                  type: 'int',
                  defaultValue: '1',
                  description: 'Passo entre os minutos disponíveis.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
