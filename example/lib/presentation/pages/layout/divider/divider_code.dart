import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrDivider].
class DividerCodePage extends StatelessWidget {
  /// Creates a [DividerCodePage].
  const DividerCodePage({super.key});

  static const String _basicSnippet = '''
Column(
  children: const [
    Text('Item 1'),
    TrDivider(),
    Text('Item 2'),
  ],
)''';

  static const String _verticalSnippet = '''
SizedBox(
  height: 40,
  child: Row(
    children: [
      const Text('Editar'),
      TrDivider.vertical(
        style: TrDividerStyle.inherit(TrTheme.of(context)).copyWith(
          width: 1.5,
        ),
      ),
      const Text('Excluir'),
    ],
  ),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrDivider — Código',
      description: 'Exemplos copiáveis e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico (Horizontal)',
            description: 'Separador padrão entre itens de uma coluna ou lista.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Vertical e Estilo Customizado',
            description: 'Use TrDivider.vertical ou axis: Axis.vertical em Rows.',
            child: _CopyableSnippet(code: _verticalSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrDivider e TrDividerStyle.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'axis',
                  type: 'Axis',
                  defaultValue: 'Axis.horizontal',
                  description: 'Orientação horizontal ou vertical do traço.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrDividerStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Cor, espessura (width) e padding externo.',
                ),
                ParamRow(
                  param: 'semanticsLabel',
                  type: 'String?',
                  description:
                      'Descrição semântica opcional; quando null, é decorativo.',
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
