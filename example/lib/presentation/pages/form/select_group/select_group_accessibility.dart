import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrSelectGroup].
class SelectGroupAccessibilityPage extends StatelessWidget {
  /// Creates a [SelectGroupAccessibilityPage].
  const SelectGroupAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrSelectGroup — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para grupos de seleção, cobrindo semântica de rádio/checkbox, contraste nos temas claro e escuro, teclado e identificação de erros.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'O componente delega semântica e foco aos controles TrRadio/TrCheckbox e ao TrLabel.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.3.1 Informações e Relações',
                  description:
                      'O grupo é envolvido em Semantics(container: true), agrupando as opções e associando semanticsLabel ao conjunto. O modo rádio usa inMutuallyExclusiveGroup.',
                ),
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'TrRadio expõe selected e inMutuallyExclusiveGroup; TrCheckbox expõe checked. Cada opção anuncia seu papel e estado atual.',
                ),
                UsageRule(
                  rule: '1.4.11 Contraste Não Textual',
                  description:
                      'Bordas, pontos de seleção e caixas usam colors.primary, outline e error, que se adaptam automaticamente aos temas claro e escuro.',
                ),
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'A interação é feita via TrTappable, que suporta foco por teclado e ativação por Enter/Espaço, herdando o anel de foco do tema.',
                ),
                UsageRule(
                  rule: '3.3.1 / 3.3.3 Identificação de Erros',
                  description:
                      'O validator do Form é refletido no TrLabel com Semantics(liveRegion: true), anunciando o erro de validação aos leitores de tela.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste Mínimo',
                  description:
                      'Rótulos e descrições usam a tipografia do TrTheme sobre superfícies com contraste garantido em ambos os modos.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: "Boas Práticas (Do & Don't)",
            description:
                'Recomendações para manter grupos de seleção claros e acessíveis.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Sempre forneça um label visível para o grupo',
                  description:
                      'O label identifica o conjunto. Quando o contexto já for suficientemente explícito na tela, você pode omitir semanticsLabel.',
                  example: TrSelectGroup<String>.radio(
                    initialValue: 'sim',
                    label: const Text('Deseja receber novidades?'),
                    items: const <TrSelectGroupItem<String>>[
                      TrSelectGroupItem<String>(
                        value: 'sim',
                        label: Text('Sim'),
                      ),
                      TrSelectGroupItem<String>(
                        value: 'nao',
                        label: Text('Não'),
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Acompanhe itens indisponíveis com texto explicativo',
                  description:
                      'Use enabled: false e uma description que explique a restrição, para que a limitação não dependa apenas da cor.',
                  example: TrSelectGroup<String>.checkbox(
                    items: const <TrSelectGroupItem<String>>[
                      TrSelectGroupItem<String>(
                        value: 'billing',
                        label: Text('Gerenciar cobrança'),
                        description: Text('Disponível apenas para administradores.'),
                        enabled: false,
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use semanticsLabel quando o label visual for ambíguo',
                  description:
                      'Em grupos compactos dentro de barras de ferramentas, um semanticsLabel descritivo ajuda o leitor de tela a entender o conjunto.',
                  code: '''TrSelectGroup<String>.radio(
  semanticsLabel: 'Filtro de status da lista',
  label: const Text('Status'),
  items: items,
);''',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa só da cor para indicar a seleção',
                  description:
                      'Rádio mostra um ponto interno e checkbox exibe o check, além da cor. Nunca substitua esses indicadores por variação de cor isolada.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use grupos extensos sem outra forma de navegação',
                  description:
                      'Muitas opções aumentam o custo de navegação por teclado e leitor de tela. Para listas longas, prefira busca/dropdown.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
