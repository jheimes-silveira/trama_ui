import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrDivider].
class DividerAccessibilityPage extends StatelessWidget {
  /// Creates a [DividerAccessibilityPage].
  const DividerAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrDivider — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para separadores decorativos e agrupamento semântico.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Tratamento automático de semântica decorativa e contraste.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.3.1 Informações e Relações',
                  description:
                      'Quando semanticsLabel é omitido, aplica ExcludeSemantics para não poluir leitores de tela com nós decorativos.',
                ),
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Expõe Semantics(label: ...) quando semanticsLabel é informado para separações estruturais relevantes.',
                ),
                UsageRule(
                  rule: '1.4.11 Contraste Não Textual',
                  description:
                      'Usa TrColors.outlineVariant adaptado automaticamente aos temas claro e escuro.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações de uso em listas e layouts compostos.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use em Rows com altura definida ou IntrinsicHeight',
                  description:
                      'Para TrDivider.vertical(), forneça altura explícita ou IntrinsicHeight para que o traço acompanhe o conteúdo.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não adicione semanticsLabel em divisores puramente visuais',
                  description:
                      'Evite anúncios repetitivos entre cada linha de uma lista longa; reserve semanticsLabel para quebras semânticas.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
