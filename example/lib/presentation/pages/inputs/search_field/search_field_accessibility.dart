import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrSearchField].
class SearchFieldAccessibilityPage extends StatelessWidget {
  /// Creates a [SearchFieldAccessibilityPage].
  const SearchFieldAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrSearchField — Acessibilidade',
      description: 'Diretrizes WCAG 2.1 AA para campos de busca.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Rótulo, teclado e feedback de resultados.',
            child: Column(
              children: <Widget>[
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'O campo expõe hintText como rótulo acessível e papel de campo de texto.',
                ),
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'Navegável por teclado; onSubmitted permite executar a busca com Enter.',
                ),
                UsageRule(
                  rule: '3.3.3 Sugestão de Erro',
                  description:
                      'Quando a busca não retorna resultados, forneça uma mensagem clara em vez de vazio silencioso.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para busca acessível.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Anuncie o resultado da busca',
                  description:
                      'Use liveRegion ou um texto de contagem para informar o que foi encontrado.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use apenas placeholder como rótulo',
                  description:
                      'Placeholders desaparecem ao digitar; associe um rótulo semântico via Semantics quando necessário.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
