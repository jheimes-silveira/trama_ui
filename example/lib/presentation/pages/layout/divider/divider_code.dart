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
  crossAxisAlignment: CrossAxisAlignment.start,
  children: const [
    Text('Notificações por e-mail'),
    TrDivider.horizontal(),
    Text('Verificação em duas etapas'),
  ],
)''';

  static const String _verticalSnippet = '''
IntrinsicHeight(
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const Expanded(child: Text('Pedidos: 128')),
      TrDivider.vertical(
        style: TrDividerStyle.inherit(
          TrTheme.of(context),
          axis: Axis.vertical,
        ).copyWith(width: 1.5),
      ),
      const Expanded(child: Text('Conversão: 4,2%')),
    ],
  ),
)''';

  static const String _semanticSnippet = '''
TrDivider.horizontal(
  semanticsLabel: 'Separador do total do pedido',
  style: TrDividerStyle.inherit(TrTheme.of(context)).copyWith(
    color: TrTheme.of(context).colors.outline,
    width: 1.5,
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
            description:
                'Separador padrão entre grupos de conteúdo em uma coluna ou card.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Vertical com IntrinsicHeight',
            description:
                'Use TrDivider.vertical dentro de IntrinsicHeight ou SizedBox com altura definida.',
            child: _CopyableSnippet(code: _verticalSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Destaque e Semântica',
            description:
                'Personalize cor/espessura e adicione semanticsLabel apenas em quebras estruturais relevantes.',
            child: _CopyableSnippet(code: _semanticSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros de TrDivider',
            description: 'Contrato público de TrDivider.',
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
                      'Descrição semântica opcional; quando null, aplica ExcludeSemantics.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Propriedades de TrDividerStyle',
            description:
                'Tokens customizáveis via TrDividerStyle.inherit(theme, axis: ...).copyWith(...).',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'color',
                  type: 'Color',
                  defaultValue: 'colors.outlineVariant',
                  description: 'Cor da linha divisória adaptada ao tema ativo.',
                ),
                ParamRow(
                  param: 'width',
                  type: 'double',
                  defaultValue: '1.0',
                  description: 'Espessura do traço em pixels lógicos.',
                ),
                ParamRow(
                  param: 'padding',
                  type: 'EdgeInsetsGeometry',
                  defaultValue: 'spacing.sm (eixo)',
                  description:
                      'Espaçamento externo ao redor da linha (vertical no horizontal e vice-versa).',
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
