import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrProductDescriptionWebView].
class ProductDescriptionWebViewAccessibilityPage extends StatelessWidget {
  /// Creates a [ProductDescriptionWebViewAccessibilityPage].
  const ProductDescriptionWebViewAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrProductDescriptionWebView — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para conteúdo HTML em WebView.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Requisitos relevantes para descrições ricas.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.3.1 Informações e Relações',
                  description:
                      'A marcação HTML (headings, listas) mantém a estrutura semântica do conteúdo.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste (Mínimo)',
                  description:
                      'O documento HTML injeta cores de superfície e texto do TrTheme no CSS.',
                ),
                UsageRule(
                  rule: '1.4.10 Refluxo',
                  description:
                      'O conteúdo rola verticalmente dentro do viewport, sem rolagem horizontal.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações de uso acessível.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Ofereça texto alternativo nas imagens do HTML',
                  description:
                      'O atributo alt mantém a informação acessível quando a imagem não carrega.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não embuta vídeos com autoplay',
                  description:
                      'Conteúdo que se move sozinho prejudica a leitura e o controle do usuário.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
