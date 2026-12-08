import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';
import 'product_description_webview_safe_preview.dart';

/// Variants showcase for [TrProductDescriptionWebView].
class ProductDescriptionWebViewVariantsPage extends StatelessWidget {
  /// Creates a [ProductDescriptionWebViewVariantsPage].
  const ProductDescriptionWebViewVariantsPage({super.key});

  static const String _html = '''
<h3>Especificações</h3>
<p>Material: <strong>Algodão</strong></p>
<table>
  <tr><td>Peso</td><td>180g</td></tr>
  <tr><td>Tamanhos</td><td>P, M, G, GG</td></tr>
</table>''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrProductDescriptionWebView — Variantes',
      description:
          'Conteúdo HTML, texto simples, descrição vazia e alturas de viewport.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Descrição com HTML',
            description: 'Markup completo renderizado pelo WebView.',
            child: TrCard(
              child: const ProductDescriptionWebViewSafePreview(
                description: _html,
                viewportHeight: 240,
              ),
            ),
          ),
          ComponentSection(
            title: 'Texto Simples',
            description:
                'Texto sem tags é escapado e exibido com quebras preservadas.',
            child: TrCard(
              child: const ProductDescriptionWebViewSafePreview(
                description:
                    'Camiseta de algodão com modelagem confortável.\n'
                    'Lavável à máquina.',
                viewportHeight: 160,
              ),
            ),
          ),
          ComponentSection(
            title: 'Descrição Vazia',
            description: 'Sem conteúdo, exibe "Sem descrição".',
            child: const TrCard(
              child: ProductDescriptionWebViewSafePreview(description: '   '),
            ),
          ),
          ComponentSection(
            title: 'Alturas de Viewport',
            description: 'viewportHeight adapta o quadro ao layout.',
            child: TrCard(
              child: Column(
                children: <Widget>[
                  for (final height in const <double>[120, 200])
                    Padding(
                      padding: EdgeInsets.only(bottom: ds.spacing.sm),
                      child: ProductDescriptionWebViewSafePreview(
                        description: _html,
                        viewportHeight: height,
                      ),
                    ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Entradas suportadas pelo componente.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'HTML',
                  description: 'Markup completo renderizado.',
                ),
                VariantItem(
                  name: 'Texto puro',
                  description: 'Escapado com pre-wrap.',
                ),
                VariantItem(
                  name: 'Vazio',
                  description: 'Exibe "Sem descrição".',
                ),
                VariantItem(
                  name: 'baseUrl',
                  description: 'Resolve URLs relativas do HTML.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
