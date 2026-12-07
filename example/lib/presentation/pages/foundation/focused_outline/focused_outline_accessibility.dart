import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrFocusedOutline].
class FocusedOutlineAccessibilityPage extends StatelessWidget {
  /// Creates a [FocusedOutlineAccessibilityPage].
  const FocusedOutlineAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrFocusedOutline — Acessibilidade',
      description:
          'Conformidade WCAG 2.1 AA para visibilidade e contraste de foco por teclado.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Suporte a navegação por teclado em Web e Desktop.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.4.7 Foco Visível',
                  description:
                      'Exibe indicador de foco nítido (>= 2px) em volta de controles focáveis.',
                ),
                UsageRule(
                  rule: '1.4.11 Contraste Não-Textual',
                  description:
                      'Deriva a cor diretamente de TrTheme.colors.primary em claro e escuro.',
                ),
                UsageRule(
                  rule: '2.4.11 Aparência do Foco',
                  description:
                      'Desenhado externamente via outset sem provocar deslocamento de layout (layout shift).',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Como integrar o anel de foco sem poluir interações por toque.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Posicione fora de ClipRRect internos',
                  description:
                      'Envolva o elemento já estilizado para que o anel com outset negativo não seja cortado.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não reduza width para 0 em controles de teclado',
                  description:
                      'Mantenha espessura mínima de 2px para preservar visibilidade sob alto contraste.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
