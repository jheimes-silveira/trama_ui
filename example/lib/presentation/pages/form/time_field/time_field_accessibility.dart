import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrTimeField].
class TimeFieldAccessibilityPage extends StatelessWidget {
  /// Creates a [TimeFieldAccessibilityPage].
  const TimeFieldAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrTimeField — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para entrada de horário com digitação e popover.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Rótulos, dicas e erros expostos via Semantics.',
            child: Column(
              children: <Widget>[
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Rótulo, hint e mensagem de erro são anunciados via Semantics; o valor selecionado é refletido no campo.',
                ),
                UsageRule(
                  rule: '3.3.1 Identificação do Erro',
                  description:
                      'Validação integrada ao Form com mensagem anunciada por região viva.',
                ),
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'Digitação HH:mm e navegação por setas no popover com foco visível.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para entrada de horário acessível.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Indique o formato esperado',
                  description:
                      'Use a description para explicar se o campo espera HH:mm em 24h ou 12h.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa apenas da cor para indicar erro',
                  description:
                      'O erro é anunciado por texto e Semantics, garantindo percepção não visual.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
