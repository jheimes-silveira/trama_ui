import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrResizable].
class ResizableAccessibilityPage extends StatelessWidget {
  /// Creates a [ResizableAccessibilityPage].
  const ResizableAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrResizable — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para divisores focáveis por teclado, RTL e semântica de slider.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Suporte nativo a teclado, leitores de tela e contorno de foco.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'Cada divisor é focável via Tab e ajustável com setas Esquerda/Direita (horizontal) ou Cima/Baixo (vertical), respeitando direção RTL.',
                ),
                UsageRule(
                  rule: '2.4.7 Foco Visível',
                  description:
                      'Exibe TrFocusedOutline ao redor do grip quando o divisor recebe foco de teclado.',
                ),
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Expõe Semantics(slider: true) com percentual atual e ações semânticas onIncrease / onDecrease.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para layouts divididos responsivos.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Configure minExtent adequado ao conteúdo interno',
                  description:
                      'Garanta um mínimo legível (ex.: >= 80px) para evitar colapso completo de painéis importantes.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não esqueça de dar dispose em controllers externos',
                  description:
                      'Quando instanciar TrResizableController fora do widget, descarte-o em State.dispose().',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
