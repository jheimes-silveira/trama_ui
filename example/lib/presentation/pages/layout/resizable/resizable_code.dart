import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrResizable].
class ResizableCodePage extends StatelessWidget {
  /// Creates a [ResizableCodePage].
  const ResizableCodePage({super.key});

  static const String _basicSnippet = '''
final controller = TrResizableController(
  initialRatios: const [0.4, 0.6],
  minExtents: const [100.0, 120.0],
);

SizedBox(
  height: 280,
  child: TrResizable(
    controller: controller,
    children: const [
      ColoredBox(color: Color(0xFFE0E7FF)),
      ColoredBox(color: Color(0xFFF8FAFC)),
    ],
  ),
)''';

  static const String _verticalSnippet = '''
TrResizable(
  axis: Axis.vertical,
  initialRatios: const [0.7, 0.3],
  minExtent: 64.0,
  children: [
    EditorPanel(),
    LogsPanel(),
  ],
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrResizable — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Com TrResizableController e minExtents',
            description:
                'Controle programático, leitura de proporções e reset().',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Orientação Vertical',
            description: 'Divisão vertical com extensão mínima uniforme.',
            child: _CopyableSnippet(code: _verticalSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description:
                'Contrato público de TrResizable e TrResizableController.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'children',
                  type: 'List<Widget>',
                  isRequired: true,
                  description:
                      'Lista de pelo menos 2 painéis redimensionáveis.',
                ),
                ParamRow(
                  param: 'axis',
                  type: 'Axis',
                  defaultValue: 'Axis.horizontal',
                  description: 'Direção de divisão (horizontal ou vertical).',
                ),
                ParamRow(
                  param: 'controller',
                  type: 'TrResizableController?',
                  defaultValue: 'interno',
                  description: 'Controller opcional para leitura e reset.',
                ),
                ParamRow(
                  param: 'minExtents',
                  type: 'List<double>?',
                  description:
                      'Extensão mínima em pixels por índice de painel.',
                ),
                ParamRow(
                  param: 'minExtent',
                  type: 'double',
                  defaultValue: '0.0',
                  description: 'Extensão mínima padrão quando minExtents omite o índice.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrResizableStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Cores do divisor, grip, área de toque e foco.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CopyableSnippet extends StatelessWidget {
  const _CopyableSnippet({required this.code, required this.ds});

  final String code;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Align(
            alignment: Alignment.centerRight,
            child: TrIconButton(
              icon: TrIcons.copy,
              tooltip: 'Copiar snippet',
              size: 18,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: code));
                ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                  const SnackBar(content: Text('Código copiado!')),
                );
              },
            ),
          ),
          SelectableText(
            code,
            style: ds.typography.bodySmall.copyWith(fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }
}
