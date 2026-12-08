import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrCard].
class CardAccessibilityPage extends StatelessWidget {
  /// Creates a [CardAccessibilityPage].
  const CardAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrCard — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para agrupamento semântico, navegação por teclado, foco visível e contraste em cards estáticos e interativos.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Comportamento acessível embutido em TrCard e TrTappable.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.3.1 Informações e Relações',
                  description:
                      'Quando semanticsLabel é fornecido em cards estáticos, envolve o conteúdo em Semantics(container: true, label: ...), agrupando o bloco para leitores de tela.',
                ),
                UsageRule(
                  rule: '2.1.1 Teclado e 2.4.7 Foco Visível',
                  description:
                      'Cards com onTap utilizam TrTappable, garantindo ativação por Enter/Espaço e anel de foco visível com borderRadius sincronizado.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste Mínimo e 1.4.11 Contraste Não Textual',
                  description:
                      'titleTextStyle (onSurface), subtitleTextStyle (onSurfaceVariant), superfície (surface) e borda (outlineVariant) são derivados de TrTheme para claro e escuro.',
                ),
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Em cards interativos, o semanticsLabel é repassado ao TrTappable para anunciar claramente a ação do cartão.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para manter cards acessíveis em todos os fluxos.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Informe semanticsLabel em cards clicáveis com resumo complexo',
                  description:
                      'Descreva a ação resultante (ex.: "Abrir detalhes da fatura de setembro") para evitar leituras fragmentadas.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Mantenha textos alternativos ou exclua imagens decorativas',
                  description:
                      'Quando usar o slot image apenas como decoração, envolva-o em ExcludeSemantics para não poluir o leitor de tela.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não aninhe elementos interativos dentro de um card com onTap',
                  description:
                      'Botões ou links dentro de um TrCard clicável criam conflitos de foco por teclado e ambiguidade em leitores de tela.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa apenas de cor de borda para comunicar erro ou status',
                  description:
                      'Ao estilizar um card com borda semântica (ex.: error ou primary), inclua também texto ou ícone descritivo no conteúdo.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
