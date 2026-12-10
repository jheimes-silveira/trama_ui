import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for the selection group.
class SelectionGroupCodePage extends StatelessWidget {
  /// Creates a [SelectionGroupCodePage].
  const SelectionGroupCodePage({super.key});

  static const String _snippet = '''
final controller = TrSelectGroupController<String>.radio(value: 'all');

TrSelectGroup<String>.radio(
  controller: controller,
  label: const Text('Status'),
  items: const [
    TrSelectGroupItem(value: 'all', label: Text('Todos')),
    TrSelectGroupItem(value: 'active', label: Text('Ativos')),
  ],
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSelectGroup — Código',
      description: 'Exemplo de uso com TrSelectGroupController.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Grupo no modo rádio com controlador externo.',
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
            title: 'Parâmetros de TrSelectGroup',
            description: 'Contrato público do grupo de seleção.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'items',
                  type: 'List<TrSelectGroupItem<T>>',
                  isRequired: true,
                  description: 'Itens exibidos no grupo.',
                ),
                ParamRow(
                  param: 'controller',
                  type: 'TrSelectGroupController<T>?',
                  description: 'Controlador externo dos valores selecionados.',
                ),
                ParamRow(
                  param: 'label / description / error',
                  type: 'Widget?',
                  description:
                      'Rótulo, descrição e mensagem de erro via TrLabel.',
                ),
                ParamRow(
                  param: 'validator',
                  type: 'FormFieldValidator<Set<T>>?',
                  description: 'Validação integrada ao Form.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
