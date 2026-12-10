import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrTextFormField].
class TextFormFieldCodePage extends StatelessWidget {
  /// Creates a [TextFormFieldCodePage].
  const TextFormFieldCodePage({super.key});

  static const String _snippet = '''
Form(
  key: formKey,
  child: TrTextFormField(
    label: const Text('Nome'),
    hint: 'Digite seu nome',
    validator: (v) =>
        (v == null || v.trim().isEmpty) ? 'Obrigatório' : null,
  ),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTextFormField — Código',
      description:
          'Exemplo de uso integrado ao Form e referência de parâmetros.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Validação integrada ao Form do Flutter.',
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
            title: 'Parâmetros de TrTextFormField',
            description: 'Contrato público do campo de formulário.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'controller',
                  type: 'TextEditingController?',
                  description: 'Controlador externo de texto.',
                ),
                ParamRow(
                  param: 'label',
                  type: 'Widget?',
                  description: 'Rótulo exibido acima do campo.',
                ),
                ParamRow(
                  param: 'validator',
                  type: 'FormFieldValidator<String>?',
                  description:
                      'Retorna a mensagem de erro ou null quando válido.',
                ),
                ParamRow(
                  param: 'autovalidateMode',
                  type: 'AutovalidateMode?',
                  description:
                      'Define quando a validação automática é executada.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
