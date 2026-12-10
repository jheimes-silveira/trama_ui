import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrProductDescriptionWebView].
class ProductDescriptionWebViewCodePage extends StatelessWidget {
  /// Creates a [ProductDescriptionWebViewCodePage].
  const ProductDescriptionWebViewCodePage({super.key});

  static const String _basicSnippet = '''
TrProductDescriptionWebView(
  description: produto.description, // HTML ou texto simples
  viewportHeight: 360,
  baseUrl: Uri.parse('https://loja.exemplo.com'),
)''';

  static const String _listSnippet = '''
// Dentro de uma lista/scroll, a altura do quadro é fixa
ListView(
  children: [
    for (final produto in produtos)
      ProductDescriptionWebView(
        description: produto.description,
        viewportHeight: 220,
      ),
  ],
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrProductDescriptionWebView — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Passe a descrição e ajuste a altura do viewport.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Dentro de Listas',
            description: 'Altura fixa evita conflito de scroll.',
            child: _CopyableSnippet(code: _listSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrProductDescriptionWebView',
            description: 'Contrato público do componente.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'description',
                  type: 'String',
                  isRequired: true,
                  description: 'Descrição em HTML ou texto simples.',
                ),
                ParamRow(
                  param: 'viewportHeight',
                  type: 'double',
                  defaultValue: '360',
                  description: 'Altura do retângulo do WebView.',
                ),
                ParamRow(
                  param: 'baseUrl',
                  type: 'Uri?',
                  description: 'Base para resolver URLs relativas.',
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
