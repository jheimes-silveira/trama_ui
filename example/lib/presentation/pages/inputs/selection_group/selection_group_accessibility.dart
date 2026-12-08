import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for the selection group.
class SelectionGroupAccessibilityPage extends StatelessWidget {
  /// Creates a [SelectionGroupAccessibilityPage].
  const SelectionGroupAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrSelectGroup — Acessibilidade',
      description: 'Diretrizes WCAG 2.1 AA para grupos de seleção.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Semântica de grupo, rádio e checkbox.',
            child: Column(
              children: <Widget>[
                UsageRule(
                  rule: '1.3.1 Informações e Relações',
                  description:
                      'O grupo é exposto como container semântico com rótulo próprio.',
                ),
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'No modo rádio usa inMutuallyExclusiveGroup; no modo checkbox anuncia o estado marcado.',
                ),
                UsageRule(
                  rule: '3.3.1 Identificação do Erro',
                  description:
                      'Mensagens de validação são exibidas via TrLabel e anunciadas por região viva.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para grupos acessíveis.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Rotule o grupo e cada item',
                  description:
                      'Forneça label no grupo e rótulos claros nos itens para leitores de tela.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa apenas do visual',
                  description:
                      'O estado selecionado é anunciado semanticamente, não apenas por cor.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
