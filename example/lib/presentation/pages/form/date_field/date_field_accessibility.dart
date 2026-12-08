import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrDateField].
class DateFieldAccessibilityPage extends StatelessWidget {
  /// Creates a [DateFieldAccessibilityPage].
  const DateFieldAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrDateField — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para entrada de datas com digitação e calendário.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Rótulos, erros e calendário expostos via Semantics.',
            child: Column(
              children: <Widget>[
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Rótulo e mensagem de erro são anunciados via Semantics; o calendário expõe o dia selecionado.',
                ),
                UsageRule(
                  rule: '3.3.1 Identificação do Erro',
                  description:
                      'validate/errorText integrado ao TrLabel com liveRegion para validação de Form.',
                ),
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'Digitação mascarada, navegação por setas no calendário e foco visível com TrFocusedOutline.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para entrada de datas acessível.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Forneça rótulo e descrição claros',
                  description:
                      'Use label e description para indicar o formato esperado (dd/MM/yyyy) e o contexto do campo.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa apenas da cor para indicar erro',
                  description:
                      'O erro de validação é anunciado por texto e Semantics, não apenas pela cor da borda.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
