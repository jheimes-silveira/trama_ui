import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrDateField].
class DateFieldCodePage extends StatelessWidget {
  /// Creates a [DateFieldCodePage].
  const DateFieldCodePage({super.key});

  static const String _snippet = '''
final controller = TrDateFieldController();

TrDateField(
  controller: controller,
  label: const Text('Data de nascimento'),
  description: const Text('Digite dd/MM/yyyy ou selecione no calendário.'),
  clearable: true,
  onChanged: (date) => debugPrint('\$date'),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrDateField — Código',
      description: 'Exemplo de uso e referência de parâmetros.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Campo com limpeza e callback de mudança.',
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
            title: 'Parâmetros de TrDateField',
            description: 'Contrato público do campo de data.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'controller',
                  type: 'TrDateFieldController?',
                  description: 'Controlador externo do valor selecionado.',
                ),
                ParamRow(
                  param: 'initialDate',
                  type: 'TrLocalDate?',
                  description: 'Data inicial exibida quando não há controller.',
                ),
                ParamRow(
                  param: 'start / end',
                  type: 'TrLocalDate?',
                  description:
                      'Limites mínimo e máximo do intervalo selecionável.',
                ),
                ParamRow(
                  param: 'clearable',
                  type: 'bool',
                  defaultValue: 'false',
                  description: 'Exibe botão para limpar a seleção.',
                ),
                ParamRow(
                  param: 'readOnly',
                  type: 'bool',
                  defaultValue: 'false',
                  description:
                      'Bloqueia digitação, permitindo apenas o calendário.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
