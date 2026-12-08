import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrFadingNetworkProductImage].
class FadingNetworkProductImageAccessibilityPage extends StatelessWidget {
  /// Creates a [FadingNetworkProductImageAccessibilityPage].
  const FadingNetworkProductImageAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrFadingNetworkProductImage — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para imagens de produto e estados de carregamento.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Requisitos relevantes para imagens de produto.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.1.1 Conteúdo Não Textual',
                  description:
                      'O empty state expõe o rótulo "Sem imagem do produto" quando a imagem não carrega.',
                ),
                UsageRule(
                  rule: '1.4.11 Contraste Não Textual',
                  description:
                      'O placeholder usa cores do TrTheme com contraste adequado nos dois temas.',
                ),
                UsageRule(
                  rule: '2.2.2 Pausar, Parar, Ocultar',
                  description:
                      'O fade de 320ms é curto e não bloqueia a interação com a página.',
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
                  title: 'Garanta alternativa textual do produto',
                  description:
                      'O nome do produto ao lado da imagem comunica o conteúdo para leitores de tela.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa da imagem para informação essencial',
                  description:
                      'Preço e nome devem existir como texto, não só na foto.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
