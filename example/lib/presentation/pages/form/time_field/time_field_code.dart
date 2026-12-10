import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrTimeField].
class TimeFieldCodePage extends StatelessWidget {
  /// Creates a [TimeFieldCodePage].
  const TimeFieldCodePage({super.key});

  static const String _snippet = '''
final controller = TrTimeFieldController();

TrTimeField(
  controller: controller,
  label: const Text('Horário da reunião'),
  description: const Text('Digite HH:mm ou selecione no popover.'),
  hour24: true,
  minuteInterval: 15,
  clearable: true,
  onChanged: (time) => debugPrint('\$time'),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTimeField — Código',
      description: 'Exemplo de uso e referência de parâmetros.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Campo com formato 24h e intervalo de 15 minutos.',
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
            title: 'Parâmetros de TrTimeField',
            description: 'Contrato público do campo de horário.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'controller',
                  type: 'TrTimeFieldController?',
                  description: 'Controlador externo do horário selecionado.',
                ),
                ParamRow(
                  param: 'hour24',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Formato de 24h ou 12h com AM/PM.',
                ),
                ParamRow(
                  param: 'minuteInterval',
                  type: 'int',
                  defaultValue: '1',
                  description: 'Intervalo entre os minutos disponíveis.',
                ),
                ParamRow(
                  param: 'clearable',
                  type: 'bool',
                  defaultValue: 'false',
                  description: 'Exibe botão para limpar a seleção.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
