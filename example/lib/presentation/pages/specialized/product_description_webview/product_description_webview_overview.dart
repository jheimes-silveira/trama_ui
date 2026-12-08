import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';
import 'product_description_webview_safe_preview.dart';

/// Overview and interactive playground for [TrProductDescriptionWebView].
class ProductDescriptionWebViewOverviewPage extends StatefulWidget {
  /// Creates a [ProductDescriptionWebViewOverviewPage].
  const ProductDescriptionWebViewOverviewPage({super.key});

  @override
  State<ProductDescriptionWebViewOverviewPage> createState() =>
      _ProductDescriptionWebViewOverviewPageState();
}

class _ProductDescriptionWebViewOverviewPageState
    extends State<ProductDescriptionWebViewOverviewPage> {
  bool _withHtml = true;

  static const String _htmlDescription = '''
<h2>Camiseta Algodão Premium</h2>
<p>Confeccionada em <strong>100% algodão</strong>, com modelagem confortável
e costuras reforçadas.</p>
<ul>
  <li>Disponível em 5 cores</li>
  <li>Lavável à máquina</li>
  <li>Troca em até 30 dias</li>
</ul>
<img src="https://exemplo.com/camiseta.jpg" alt="Camiseta">''';

  static const String _plainDescription =
      'Camiseta confeccionada em 100% algodão, com modelagem confortável e '
      'costuras reforçadas. Disponível em 5 cores. Lavável à máquina.';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrProductDescriptionWebView',
      description:
          'Exibe a descrição do produto (HTML da API ou texto simples) em um '
          'WebView com altura fixa para funcionar dentro de listas/scroll. '
          'Depende de WebView nativo; neste preview é exibido um fallback '
          'visual seguro.',
      componentPath:
          'lib/src/components/product_description_webview/'
          'tr_product_description_webview.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Alterne entre descrição com HTML e texto simples.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: 'HTML',
                        variant: _withHtml
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => setState(() => _withHtml = true),
                      ),
                      TrButton(
                        label: 'Texto puro',
                        variant: !_withHtml
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () => setState(() => _withHtml = false),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  ProductDescriptionWebViewSafePreview(
                    description:
                        _withHtml ? _htmlDescription : _plainDescription,
                    viewportHeight: 300,
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para descrições ricas vindas da API.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para descrições longas com imagens',
                  description:
                      'O WebView renderiza HTML completo, incluindo imagens e tabelas da API.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Defina baseUrl para resolver URLs relativas',
                  description:
                      'Imagens e links relativos do HTML precisam de uma base para carregar.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Respeite a altura fixa em listas',
                  description:
                      'A rolagem acontece dentro do WebView; a altura do quadro permanece estável.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para textos curtos e simples',
                  description:
                      'Para descrições curtas sem HTML, prefira Text ou TrHtmlText (mais leve).',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use vários WebViews em uma mesma lista longa',
                  description:
                      'Cada WebView é custoso; evite montar dezenas simultaneamente.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Aba "Descrição" da página do produto.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Descrição do Produto',
                    style: ds.typography.titleSmall.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  const ProductDescriptionWebViewSafePreview(
                    description: _htmlDescription,
                    viewportHeight: 260,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
