import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrCalendar].
class CalendarAccessibilityPage extends StatelessWidget {
  /// Creates a [CalendarAccessibilityPage].
  const CalendarAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrCalendar — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para navegação por teclado, estados semânticos e rótulos localizados.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Garantias automáticas para leitores de tela e teclado.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Cada dia expõe Semantics(button: true, selected: isSelected, enabled: isSelectable), e dias bloqueados desativam ações de toque.',
                ),
                UsageRule(
                  rule: '3.1.2 Idioma de Partes',
                  description:
                      'Meses, dias da semana e rótulos de navegação (Mês anterior/Próximo mês) vêm de TrLocalizations (pt_BR/en).',
                ),
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'Todos os dias habilitados e controles de cabeçalho aceitam foco e ativação por Enter/Space.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para seletores de data.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use selectableDayPredicate para bloquear datas indisponíveis',
                  description:
                      'O componente atualiza automaticamente a semântica para enabled == false e impede seleção.',
                  example: TrCalendar(
                    today: TrLocalDate(2026, 6, 10),
                    selectableDayPredicate: (date) =>
                        date.weekday != DateTime.saturday &&
                        date.weekday != DateTime.sunday,
                  ),
                ),
                const DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não ignore a limpeza do controller externo',
                  description:
                      'Sempre chame controller.dispose() no State pai quando instanciar TrCalendarController manualmente.',
                  code: '@override\nvoid dispose() {\n  controller.dispose();\n  super.dispose();\n}',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
