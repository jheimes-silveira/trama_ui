import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for `TrSheet`.
class SheetAccessibilityPage extends StatelessWidget {
  /// Creates a [SheetAccessibilityPage].
  const SheetAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrSheet — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para painéis modais, focus trap, SafeArea e alternativas ao gesto de arraste.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Suporte a leitores de tela, teclado e áreas seguras.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.1.2 Focus Trap Modal',
                  description:
                      'FocusScope com TraversalEdgeBehavior.closedLoop mantém a navegação via Tab dentro do painel enquanto aberto.',
                ),
                UsageRule(
                  rule: '2.5.1 Alternativa ao Gesto de Arraste',
                  description:
                      'Mesmo com arraste habilitado, Escape (quando dismissível) e botões explícitos permitem fechar sem gestos de deslize.',
                ),
                UsageRule(
                  rule: '4.1.2 Escopo Semântico de Rota',
                  description:
                      'Semantics(scopesRoute: true, namesRoute: true) isola a árvore atrás do scrim para leitores de tela.',
                ),
                UsageRule(
                  rule: '1.4.4 / SafeArea & Overflow',
                  description:
                      'Padding adaptativo evita notches/barras do sistema e SingleChildScrollView impede cortes sob TextScaler 2.0x.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações de usabilidade para folhas modais.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Inclua botão de fechar ou ação primária clara',
                  description:
                      'Usuários de teclado e Switch Access dependem de controles acionáveis além do arraste.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa exclusivamente de swipe para confirmar ou sair',
                  description:
                      'Sempre mantenha uma saída por botão ou barrierDismissible: true.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
