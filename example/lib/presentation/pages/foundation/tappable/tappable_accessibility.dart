import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrTappable].
class TappableAccessibilityPage extends StatelessWidget {
  /// Creates a [TappableAccessibilityPage].
  const TappableAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrTappable — Acessibilidade',
      description:
          'Conformidade WCAG 2.1 AA para interação por teclado, leitores de tela, cursor e movimento reduzido.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Suporte completo a teclado e tecnologia assistiva.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'Ativa onPress via Enter, NumpadEnter e Space quando focado.',
                ),
                UsageRule(
                  rule: '2.4.7 Foco Visível',
                  description:
                      'Integra TrFocusedOutline exibindo contorno de foco em navegação tradicional por teclado.',
                ),
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Expõe Semantics(button: true, enabled: ..., selected: ...) e remove SemanticsAction.tap quando desabilitado.',
                ),
                UsageRule(
                  rule: '2.3.3 Movimento Reduzido',
                  description:
                      'Zera duração de animação de escala quando MediaQuery.disableAnimationsOf(context) estiver ativo.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Diretrizes de área de toque e semântica.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Garanta área mínima de toque de 48x48dp em controles finais',
                  description:
                      'Botões, tiles e ícones clicáveis sobre TrTappable devem respeitar hit target mínimo de 44/48dp.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não forneça função vazia () {} para estado desabilitado',
                  description:
                      'Passe onPress: null ou enabled: false para que Semantics e foco por Tab reflitam o bloqueio.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
