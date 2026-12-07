import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrCollapsible].
class CollapsibleAccessibilityPage extends StatelessWidget {
  /// Creates a [CollapsibleAccessibilityPage].
  const CollapsibleAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrCollapsible — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para movimento reduzido, isolamento de foco e árvore semântica.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Garantias automáticas aplicadas pelo TrCollapsible em runtime.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.3.3 Animações a partir de Interações',
                  description:
                      'Respeita MediaQuery.disableAnimationsOf(context), saltando instantaneamente quando movimento reduzido estiver ativo.',
                ),
                UsageRule(
                  rule: '2.4.3 Ordem de Foco',
                  description:
                      'Aplica ExcludeFocus automaticamente enquanto value == 0.0 para evitar foco em controles ocultos.',
                ),
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Aplica ExcludeSemantics quando recolhido para que leitores de tela não anunciem conteúdo invisível.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações de uso em acordeões e painéis expansíveis.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use em conjunto com um gatilho com semântica de expansão',
                  description:
                      'Exponha no botão gatilho se o painel está expandido ou recolhido via Semantics(expanded: ...).',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não force duração negativa ou animações sem clip',
                  description:
                      'Mantenha clipBehavior habilitado (padrão Clip.hardEdge) para evitar sobreposição visual em transições.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
