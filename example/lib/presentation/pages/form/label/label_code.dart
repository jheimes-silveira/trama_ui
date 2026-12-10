import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrLabel].
class LabelCodePage extends StatelessWidget {
  /// Creates a [LabelCodePage].
  const LabelCodePage({super.key});

  static const String _snippet = '''
TrLabel(
  axis: TrLabelAxis.vertical,
  state: TrLabelState.error,
  label: const Text('Nome completo'),
  description: const Text('Informe seu nome como no documento.'),
  error: const Text('Campo obrigatório'),
  child: childWidget,
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrLabel — Código',
      description: 'Exemplo de uso e contrato de parâmetros.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Composição com label, description e error.',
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
            title: 'Parâmetros',
            description: 'Principais propriedades de TrLabel.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'child',
                  type: 'Widget',
                  isRequired: true,
                  description: 'Controle de formulário associado.',
                ),
                ParamRow(
                  param: 'axis',
                  type: 'TrLabelAxis',
                  defaultValue: 'vertical',
                  description: 'Orientação vertical ou horizontal.',
                ),
                ParamRow(
                  param: 'state',
                  type: 'TrLabelState',
                  defaultValue: 'normal',
                  description: 'Estado visual (normal, error, disabled).',
                ),
                ParamRow(
                  param: 'error',
                  type: 'Widget?',
                  description: 'Mensagem de erro exibida com TrColors.error.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
