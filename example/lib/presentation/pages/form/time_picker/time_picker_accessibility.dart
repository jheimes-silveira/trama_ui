import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrTimePicker].
class TimePickerAccessibilityPage extends StatelessWidget {
  /// Creates a [TimePickerAccessibilityPage].
  const TimePickerAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrTimePicker — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para seleção de horário por rodas.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Rótulos semânticos por coluna e contraste AA.',
            child: Column(
              children: <Widget>[
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Cada coluna expõe rótulo semântico localizado (hora, minuto e AM/PM quando aplicável).',
                ),
                UsageRule(
                  rule: '1.4.11 Contraste Não Textual',
                  description:
                      'Indicador central e itens usam cores de TrTheme com contraste mínimo AA em claro e escuro.',
                ),
                UsageRule(
                  rule: '2.5.1 Gestos de Ponteiro',
                  description:
                      'Rolagem com ajuste assistivo e seleção por incremento/decremento.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para seletores de horário.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Prefira 24h em contextos profissionais',
                  description:
                      'Evita ambiguidade AM/PM em agendas, escalas e logs.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para intervalos de tempo',
                  description:
                      'Para durações, combine hora inicial e final em campos separados.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
