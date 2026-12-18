import 'package:material_ui/material_ui.dart';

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
      description: 'Diretrizes WCAG 2.1 AA para navegação em grade, escalonamento de fonte do sistema, ordem de leitura, áreas de toque e contraste.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Como TrGridView e TrSliverGridView garantem acessibilidade para leitores de tela, teclado e fontes ampliadas.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.4.4 Redimensionamento de Texto (até 200%)',
                  description: 'Diferente do GridView com childAspectRatio fixo, cada tile de TrGridView define sua própria altura. Quando o usuário aumenta o tamanho da fonte do sistema (100% → 150%+), as linhas crescem automaticamente sem cortar texto nem gerar overflow.',
                ),
                UsageRule(
                  rule: '1.3.2 Sequência Significativa e Índices Semânticos',
                  description: 'addSemanticIndexes vem ativado por padrão, envolvendo cada tile em IndexedSemantics na ordem exata dos índices. Use reverse: true apenas quando a ordem invertida fizer sentido semântico.',
                ),
                UsageRule(
                  rule: '1.4.10 Refluxo (Reflow)',
                  description: 'Use TrGridColumns.minExtent(180) para adaptar automaticamente o número de colunas à largura real da viewport ou painel lateral, evitando texto espremido ou rolagem horizontal indesejada.',
                ),
                UsageRule(
                  rule: '2.5.8 Tamanho do Alvo (Mínimo)',
                  description: 'Garanta que cards interativos dentro da grade mantenham área de toque mínima de 44×44 dp e espaçamento adequado (crossAxisSpacing / mainAxisSpacing).',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste Mínimo',
                  description: 'Use cores de TrTheme.of(context) para superfícies, bordas e textos dos cards, preservando contraste nos modos claro e escuro.',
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
                  description: 'Forneça rótulo claro (ex.: nome do produto e preço) e estado de botão para que leitores de tela anunciem cada card corretamente.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use Keys e findItemIndexCallback em listas filtráveis ou reordenáveis',
                  description: 'Mantém o estado e o foco de acessibilidade dos tiles corretos quando a lista muda de ordem.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title:
                      'Mantenha espaçamento mínimo entre células interativas',
                  description: 'Use crossAxisSpacing e mainAxisSpacing de pelo menos 8px para reduzir toques acidentais em dispositivos móveis.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não fixe colunas demais em telas estreitas sem minExtent',
                  description: 'Grades fixas com 4+ colunas em smartphones comprimem textos e prejudicam a leitura com TextScaler ampliado. Prefira TrGridColumns.minExtent.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa apenas de cor para diferenciar status nos cards',
                  description: 'Combine cor com texto ou ícone descritivo para garantir compreensão por usuários com daltonismo.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
