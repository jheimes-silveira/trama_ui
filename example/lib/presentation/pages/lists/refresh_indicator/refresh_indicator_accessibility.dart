import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrRefreshIndicator].
class RefreshIndicatorAccessibilityPage extends StatelessWidget {
  /// Creates a [RefreshIndicatorAccessibilityPage].
  const RefreshIndicatorAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrRefreshIndicator — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para atualização por gesto e alternativas.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Requisitos relevantes para pull-to-refresh.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'O gesto de arrastar não é acessível por teclado; forneça um botão de atualizar equivalente.',
                ),
                UsageRule(
                  rule: '4.1.3 Mensagens de Status',
                  description:
                      'O toast de sucesso é anunciado como live region, informando o término da atualização.',
                ),
                UsageRule(
                  rule: '2.3.3 Animações a partir de Interações',
                  description:
                      'O indicador respeita o movimento reduzido do sistema ao animar.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações de uso acessível.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Ofereça um controle alternativo de atualização',
                  description:
                      'Um botão de atualizar garante acesso a quem não usa gestos.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não deixe a atualização silenciosa',
                  description:
                      'Sem feedback, usuários de leitores de tela não sabem que a ação concluiu.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
