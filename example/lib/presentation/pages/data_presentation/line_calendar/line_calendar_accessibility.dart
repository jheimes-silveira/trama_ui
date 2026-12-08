import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrLineCalendar].
class LineCalendarAccessibilityPage extends StatelessWidget {
  /// Creates a [LineCalendarAccessibilityPage].
  const LineCalendarAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrLineCalendar — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para faixas horizontais de data, área de toque e semântica de bloqueio.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Garantias aplicadas em cada cartão de dia.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.5.5 Tamanho do Alvo',
                  description:
                      'Dimensão padrão de 52x68dp supera o mínimo recomendado para toques confortáveis.',
                ),
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Células reportam button, selected e enabled conforme estado real; dias bloqueados expõem enabled == false.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para seletores horizontais.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use dimensões mínimas >= 48dp em largura e altura',
                  description:
                      'Mantém legibilidade mesmo sob TextScaler aumentado.',
                  example: TrLineCalendar(
                    today: TrLocalDate(2026, 6, 10),
                    initialScroll: TrLocalDate(2026, 6, 10),
                    semanticsLabel: 'Datas disponíveis',
                  ),
                ),
                const DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não gere listas gigantes sem builder lazy',
                  description:
                      'O TrLineCalendar já utiliza ListView.builder com itemExtent fixo para manter 60/120fps.',
                  code: 'TrLineCalendar(\n  // ListView.builder interno com itemExtent\n  initialScroll: today,\n)',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
