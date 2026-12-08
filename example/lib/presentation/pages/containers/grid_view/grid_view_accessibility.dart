import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrGridView].
class GridViewAccessibilityPage extends StatelessWidget {
  /// Creates a [GridViewAccessibilityPage].
  const GridViewAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrGridView — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para navegação em grade, ordem de leitura, áreas de toque e contraste.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Como estruturar itens dentro de TrGridView para leitores de tela e navegação por teclado.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.3.2 Sequência Significativa',
                  description:
                      'A ordem de foco e leitura segue a sequência dos índices (esquerda para direita, topo para base). Use reverse: true apenas quando a ordem invertida fizer sentido semântico.',
                ),
                UsageRule(
                  rule: '1.4.10 Refluxo (Reflow)',
                  description:
                      'Adapte crossAxisCount com LayoutBuilder em telas estreitas para evitar texto truncado ou rolagem horizontal indesejada.',
                ),
                UsageRule(
                  rule: '2.5.8 Tamanho do Alvo (Mínimo)',
                  description:
                      'Garanta que cards interativos dentro da grade mantenham área de toque mínima de 44×44 dp e espaçamento adequado entre células.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste Mínimo',
                  description:
                      'Use cores de TrTheme.of(context) para superfícies, bordas e textos dos cards, preservando contraste nos modos claro e escuro.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações de acessibilidade ao compor grades.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Envolva itens clicáveis com Semantics ou InkWell',
                  description:
                      'Forneça rótulo claro (ex.: nome do produto e preço) e estado de botão para que leitores de tela anunciem cada card corretamente.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Mantenha espaçamento mínimo entre células interativas',
                  description:
                      'Use crossAxisSpacing e mainAxisSpacing de pelo menos 8px para reduzir toques acidentais em dispositivos móveis.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não comprima textos com colunas demais em telas estreitas',
                  description:
                      'Grades com 4 colunas em smartphones impedem o aumento de fonte (TextScaler) e quebram a legibilidade.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa apenas de cor para diferenciar status nos cards',
                  description:
                      'Combine cor com texto ou ícone descritivo para garantir compreensão por usuários com daltonismo.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
