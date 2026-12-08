import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrListHorizontal].
class ListHorizontalAccessibilityPage extends StatelessWidget {
  /// Creates a [ListHorizontalAccessibilityPage].
  const ListHorizontalAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrListHorizontal — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para rolagem horizontal, foco e rótulos.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Requisitos relevantes para listas roláveis.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'A rolagem horizontal é acessível por teclado e leitores de tela ao percorrer a lista.',
                ),
                UsageRule(
                  rule: '1.4.10 Refluxo',
                  description:
                      'O conteúdo interno deve se adaptar a larguras estreitas sem cortar informações essenciais.',
                ),
                UsageRule(
                  rule: '2.4.6 Cabeçalhos e Rótulos',
                  description:
                      'Forneça um título descritivo para orientar o usuário sobre o conjunto de itens.',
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
                  title: 'Descreva cada item com rótulo textual',
                  description:
                      'Itens baseados apenas em ícone devem trazer texto para leitores de tela.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa de rolagem para conteúdo essencial único',
                  description:
                      'O usuário pode não perceber que há mais itens; sinalize com "Ver tudo".',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
