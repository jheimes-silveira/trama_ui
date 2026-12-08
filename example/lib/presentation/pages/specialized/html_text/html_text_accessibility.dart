import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrHtmlText].
class HtmlTextAccessibilityPage extends StatelessWidget {
  /// Creates a [HtmlTextAccessibilityPage].
  const HtmlTextAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrHtmlText — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para conteúdo rico e legibilidade em ambos os temas.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Requisitos relevantes para texto com marcação.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.3.1 Informações e Relações',
                  description:
                      'A marcação semântica (strong, em, listas) é preservada na árvore de acessibilidade.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste (Mínimo)',
                  description:
                      'O estilo vem do TrTheme, garantindo contraste nos temas claro e escuro.',
                ),
                UsageRule(
                  rule: '2.4.7 Foco Visível',
                  description:
                      'Links herdam a cor primária e permanecem distinguíveis do texto ao redor.',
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
                  title: 'Mantenha textos curtos e com headings reais',
                  description:
                      'Use h1–h6 com moderação; leitores de tela navegam por estrutura.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa apenas de cor para destacar',
                  description:
                      'Negrito/itálico reforçam o destaque além da cor.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
