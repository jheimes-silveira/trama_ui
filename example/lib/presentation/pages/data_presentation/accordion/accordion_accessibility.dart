import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrAccordion].
class AccordionAccessibilityPage extends StatelessWidget {
  /// Creates an [AccordionAccessibilityPage].
  const AccordionAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrAccordion — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para cabeçalhos expansíveis, semântica de estado e movimento reduzido.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Garantias estruturais aplicadas automaticamente em cada seção.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Cada cabeçalho expõe Semantics(button: true, expanded: isExpanded) e dica localizada de expandir/recolher.',
                ),
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'Ativação via Enter ou Space com anel de foco TrFocusedOutline integrado via TrTappable.',
                ),
                UsageRule(
                  rule: '2.3.3 Movimento Reduzido',
                  description:
                      'Tanto TrCollapsible quanto o indicador chevron saltam instantaneamente quando disableAnimations está ativo.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para textos e controles dentro de acordeões.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                const DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use títulos concisos e descritivos',
                  description:
                      'Permita que o leitor de tela identifique rapidamente o assunto antes de expandir o painel.',
                  example: TrAccordion(
                    children: <TrAccordionItem>[
                      TrAccordionItem(
                        title: Text('Notificações por e-mail'),
                        child: Text('Resumo semanal de atividade.'),
                      ),
                    ],
                  ),
                ),
                const DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não aninhe botões interativos dentro do próprio título',
                  description:
                      'O cabeçalho inteiro já atua como botão de alternância via TrTappable.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
