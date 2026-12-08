import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrLayoutGrid].
class LayoutGridAccessibilityPage extends StatelessWidget {
  /// Creates a [LayoutGridAccessibilityPage].
  const LayoutGridAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrLayoutGrid — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para reflow responsivo, ordem de leitura e navegação por teclado em grades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Comportamento estrutural e boas práticas para manter a grade acessível em qualquer viewport.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.4.10 Reflow (Redistribuição)',
                  description:
                      'O cálculo automático de colunas via minColumnWidth adapta o layout para 1 coluna em telas estreitas (320px) sem exigir rolagem horizontal.',
                ),
                UsageRule(
                  rule: '1.3.2 Sequência Significativa',
                  description:
                      'Os filhos seguem estritamente a ordem da lista children (esquerda para direita, cima para baixo), preservando a leitura coerente em leitores de tela.',
                ),
                UsageRule(
                  rule: '2.4.3 Ordem de Foco',
                  description:
                      'Componentes interativos dentro das células mantêm ordem previsível de navegação por Tab conforme a sequência visual da grade.',
                ),
                UsageRule(
                  rule: '1.4.4 Redimensionamento de Texto',
                  description:
                      'Com rowHeight: auto, as linhas expandem automaticamente quando o usuário aumenta o fator de escala de texto do sistema, evitando cortes verticais.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description:
                'Recomendações para garantir legibilidade e navegação confortável.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title:
                      'Mantenha a ordem lógica dos filhos na lista children',
                  description:
                      'Ordene cards e campos de formulário na sequência em que o usuário deve lê-los e preenchê-los, tanto no desktop quanto empilhados no mobile.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title:
                      'Escolha minColumnWidth compatível com escalas de fonte maiores',
                  description:
                      'Teste a grade com textScaler aumentado para garantir que títulos e ações continuem legíveis sem overflow.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title:
                      'Não fixe alturas rígidas nos filhos quando o texto puder crescer',
                  description:
                      'Deixe o TrLayoutGrid calcular a altura da linha com rowHeight: auto para acomodar textos longos e acessibilidade de fonte grande.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
