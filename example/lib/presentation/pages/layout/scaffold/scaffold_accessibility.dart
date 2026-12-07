import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrScaffold].
class ScaffoldAccessibilityPage extends StatelessWidget {
  /// Creates a [ScaffoldAccessibilityPage].
  const ScaffoldAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrScaffold — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para estrutura de regiões, SafeArea e proteção contra duplo envio.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Regiões estruturais, suporte RTL e estados de carregamento seguros.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.3.2 Ordem Significativa',
                  description:
                      'Mantém ordem lógica de leitura: appBar -> sidebar -> header -> conteúdo -> footer -> fixedBottomBar.',
                ),
                UsageRule(
                  rule: '2.5.5 Área de Toque e SafeArea',
                  description:
                      'TrFixedBottomBar aplica SafeArea(top: false) e botões com altura mínima >= 48dp.',
                ),
                UsageRule(
                  rule: '3.3.4 Prevenção de Erros',
                  description:
                      'isLoadingPositive e isLoadingNegative desabilitam o callback de clique durante operações em andamento.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para telas responsivas e acessíveis.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Defina largura explícita na sidebar',
                  description:
                      'Envolva o widget passado para sidebar em SizedBox ou ConstrainedBox para evitar layout ambíguo em desktop.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não continue usando TrLegacyScaffold em código novo',
                  description:
                      'TrLegacyScaffold está marcado com @Deprecated e deve ser mantido apenas durante a migração gradual.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
