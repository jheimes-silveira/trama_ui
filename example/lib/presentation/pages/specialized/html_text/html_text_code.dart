import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrHtmlText].
class HtmlTextCodePage extends StatelessWidget {
  /// Creates a [HtmlTextCodePage].
  const HtmlTextCodePage({super.key});

  static const String _basicSnippet = '''
TrHtmlText(
  data: produto.description, // pode conter HTML
  style: ds.typography.bodyMedium.copyWith(
    color: ds.colors.onSurface,
  ),
  maxLines: 3,
)''';

  static const String _helpersSnippet = '''
// Pré-processa o HTML bruto antes de exibir
final markup = trHtmlResolveMarkupSource(produto.description);

// Detecta se o conteúdo possui marcação
if (trHtmlLooksLikeHtml(produto.description)) {
  // ...
}

// Extrai texto puro para grades/tooltips
final resumo = trHtmlStripTags(produto.description);''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrHtmlText — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Passe o conteúdo e o estilo derivado do TrTheme.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Helpers Utilitários',
            description: 'Funções de apoio para tratar HTML da API.',
            child: _CopyableSnippet(code: _helpersSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrHtmlText',
            description: 'Contrato público do componente.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'data',
                  type: 'String',
                  isRequired: true,
                  description: 'Conteúdo que pode conter marcação HTML.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TextStyle',
                  isRequired: true,
                  description: 'Estilo base aplicado ao texto renderizado.',
                ),
                ParamRow(
                  param: 'maxLines',
                  type: 'int?',
                  description: 'Limite de linhas; habilita ellipsis.',
                ),
                ParamRow(
                  param: 'textAlign',
                  type: 'TextAlign?',
                  description: 'Alinhamento horizontal do conteúdo.',
                ),
                ParamRow(
                  param: 'shrinkWrap',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Reduz o tamanho ao conteúdo disponível.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Funções Auxiliares',
            description: 'Exportadas junto do componente.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'trHtmlDecodeEntities',
                  type: 'String Function(String)',
                  description: 'Decodifica &lt;p&gt;, &amp; e afins.',
                ),
                ParamRow(
                  param: 'trHtmlLooksLikeHtml',
                  type: 'bool Function(String)',
                  description: 'Indica se a string contém marcação.',
                ),
                ParamRow(
                  param: 'trHtmlResolveMarkupSource',
                  type: 'String Function(String)',
                  description: 'Resolve o markup final a renderizar.',
                ),
                ParamRow(
                  param: 'trHtmlStripTags',
                  type: 'String Function(String)',
                  description: 'Remove tags e retorna texto puro.',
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
