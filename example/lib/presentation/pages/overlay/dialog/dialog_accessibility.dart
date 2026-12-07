import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for `TrDialog`.
class DialogAccessibilityPage extends StatelessWidget {
  /// Creates a [DialogAccessibilityPage].
  const DialogAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrDialog — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para focus trap, escopo semântico modal e fechamento por teclado.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Comportamentos assistivos embarcados no TrDialog.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.1.2 / 2.4.3 Focus Trap',
                  description:
                      'FocusScope com TraversalEdgeBehavior.closedLoop retém a navegação via Tab estritamente dentro do diálogo aberto.',
                ),
                UsageRule(
                  rule: '4.1.2 Escopo Semântico de Rota',
                  description:
                      'Semantics(scopesRoute: true, namesRoute: true) anuncia a abertura do diálogo e isola o conteúdo subjacente no TalkBack/VoiceOver.',
                ),
                UsageRule(
                  rule: '2.1.1 Teclado (Escape)',
                  description:
                      'Pressionar Escape fecha diálogos com barrierDismissible: true e é bloqueado quando barrierDismissible: false.',
                ),
                UsageRule(
                  rule: '1.4.4 Movimento Reduzido & Escala 2.0x',
                  description:
                      'Respeita MediaQuery.disableAnimationsOf(context) e aplica OverflowBar + SingleChildScrollView em 320px.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para diálogos modais previsíveis.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Sempre forneça uma ação explícita de saída',
                  description:
                      'Especialmente quando barrierDismissible: false, inclua ao menos um botão claro para fechar ou cancelar.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não omita título ou contexto semântico',
                  description:
                      'Evite diálogos apenas com ícones sem texto ou semanticsLabel descritivo.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
