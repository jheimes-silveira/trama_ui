import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrSearchField].
class SearchFieldCodePage extends StatelessWidget {
  /// Creates a [SearchFieldCodePage].
  const SearchFieldCodePage({super.key});

  static const String _snippet = '''
TrSearchField(
  hintText: 'Buscar cliente...',
  onChanged: (value) {
    // Aplique debounce antes de consultar.
  },
  onSubmitted: (value) {
    // Acione a busca com Enter.
  },
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSearchField — Código',
      description: 'Exemplo de uso e referência de parâmetros.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Campo de busca com callback de mudança e submit.',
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
            title: 'Parâmetros de TrSearchField',
            description: 'Contrato público do campo de busca.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'hintText',
                  type: 'String',
                  defaultValue: "'Buscar produtos...'",
                  description: 'Texto de placeholder exibido quando vazio.',
                ),
                ParamRow(
                  param: 'controller',
                  type: 'TextEditingController?',
                  description: 'Controlador externo de texto.',
                ),
                ParamRow(
                  param: 'onChanged',
                  type: 'ValueChanged<String>?',
                  description: 'Chamado a cada mudança de texto.',
                ),
                ParamRow(
                  param: 'onSubmitted',
                  type: 'ValueChanged<String>?',
                  description: 'Chamado ao confirmar a busca.',
                ),
                ParamRow(
                  param: 'readOnly',
                  type: 'bool',
                  defaultValue: 'false',
                  description: 'Bloqueia digitação (combine com onTap).',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
