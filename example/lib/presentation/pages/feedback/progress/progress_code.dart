import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrProgress].
class ProgressCodePage extends StatelessWidget {
  /// Creates a [ProgressCodePage].
  const ProgressCodePage({super.key});

  static const String _linearSnippet = '''
// Determinado (com clamp automático em [0.0, 1.0])
const TrProgress(
  value: 0.5,
  semanticsLabel: 'Upload em andamento',
)

// Indeterminado
const TrProgress()''';

  static const String _circularSnippet = '''
TrProgress.circular(
  value: 0.75,
  size: 32,
  strokeWidth: 3.5,
  style: TrProgressStyle.inherit(TrTheme.of(context)).copyWith(
    fillColor: TrTheme.of(context).colors.success,
  ),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrProgress — Código',
      description: 'Exemplos copiáveis e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Linear Determinado e Indeterminado',
            description: 'Use value entre 0.0 e 1.0 ou omita para indeterminado.',
            child: _CopyableSnippet(code: _linearSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Variante Circular e Estilo Customizado',
            description: 'Ajuste tamanho, espessura do traço e cores.',
            child: _CopyableSnippet(code: _circularSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrProgress e TrProgressStyle.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'value',
                  type: 'double?',
                  defaultValue: 'null',
                  description:
                      'Fração em [0.0, 1.0] (com clamp seguro); null ativa modo indeterminado.',
                ),
                ParamRow(
                  param: 'variant',
                  type: 'TrProgressVariant',
                  defaultValue: 'linear',
                  description: 'Formato linear ou circular.',
                ),
                ParamRow(
                  param: 'size',
                  type: 'double?',
                  defaultValue: 'style.circularSize',
                  description: 'Diâmetro em pixels na variante circular.',
                ),
                ParamRow(
                  param: 'strokeWidth',
                  type: 'double?',
                  defaultValue: 'style.strokeWidth',
                  description: 'Espessura do arco na variante circular.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrProgressStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Cores de trilha/preenchimento, altura e raio.',
                ),
                ParamRow(
                  param: 'semanticsLabel',
                  type: 'String?',
                  description: 'Descrição acessível anunciada junto ao percentual.',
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
