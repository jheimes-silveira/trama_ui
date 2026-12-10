import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrPicker].
class PickerCodePage extends StatelessWidget {
  /// Creates a [PickerCodePage].
  const PickerCodePage({super.key});

  static const String _snippet = '''
final controller = TrPickerController();

TrPicker(
  controller: controller,
  wheels: [
    TrPickerWheel.builder(
      semanticsLabel: 'Ano',
      builder: (context, index) => Text('\${2024 + index}'),
    ),
    TrPickerWheel(
      semanticsLabel: 'Mês',
      children: [for (final m in months) Text(m)],
    ),
  ],
  onChanged: (indexes) => debugPrint('\$indexes'),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPicker — Código',
      description: 'Exemplo de uso com TrPickerController e múltiplas rodas.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Seletor com duas colunas.',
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
            title: 'Parâmetros de TrPicker',
            description: 'Contrato público do seletor de rodas.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'wheels',
                  type: 'List<TrPickerWheel>',
                  isRequired: true,
                  description: 'Colunas do seletor, na ordem de exibição.',
                ),
                ParamRow(
                  param: 'controller',
                  type: 'TrPickerController?',
                  description: 'Controlador externo dos índices selecionados.',
                ),
                ParamRow(
                  param: 'enabled',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Habilita ou desabilita a interação.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
