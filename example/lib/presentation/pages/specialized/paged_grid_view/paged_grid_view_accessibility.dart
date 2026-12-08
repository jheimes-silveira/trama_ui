import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrPagedGridView].
class PagedGridViewAccessibilityPage extends StatelessWidget {
  /// Creates a [PagedGridViewAccessibilityPage].
  const PagedGridViewAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrPagedGridView — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para grades roláveis e carregamento incremental.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Requisitos relevantes para grades paginadas.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'A rolagem e o carregamento incremental funcionam por teclado e leitores de tela, não apenas por gesto.',
                ),
                UsageRule(
                  rule: '4.1.3 Mensagens de Status',
                  description:
                      'Os esqueletos sinalizam visualmente que mais conteúdo está sendo carregado.',
                ),
                UsageRule(
                  rule: '1.4.11 Contraste Não Textual',
                  description:
                      'Esqueletos e bordas derivam do TrTheme, mantendo contraste nos dois temas.',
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
                  title: 'Garanta um alvo de toque adequado em cada item',
                  description:
                      'Itens da grade devem ter área tocável confortável em telas pequenas.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa apenas do scroll infinito',
                  description:
                      'Ofereça alternativa de carregar mais quando o gesto não estiver disponível.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
