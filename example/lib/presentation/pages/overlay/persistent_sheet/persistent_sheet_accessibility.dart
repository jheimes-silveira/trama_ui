import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for `TrPersistentSheet`.
class PersistentSheetAccessibilityPage extends StatelessWidget {
  /// Creates a [PersistentSheetAccessibilityPage].
  const PersistentSheetAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrPersistentSheet — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para painéis não-modais com foco preservado no conteúdo principal.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Comportamento assistivo não-bloqueante.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.4.3 Ordem de Foco Preservada',
                  description:
                      'Ao contrário de TrSheet modal, TrPersistentSheet não aplica trap de foco nem scrim, mantendo o body acessível por toque e Tab.',
                ),
                UsageRule(
                  rule: '1.3.1 Contêiner Semântico Explícito',
                  description:
                      'Semantics(container: true, explicitChildNodes: true) agrupa logicamente o painel para leitores de tela.',
                ),
                UsageRule(
                  rule: '2.5.1 Alternativa ao Arraste',
                  description:
                      'Sempre permita fechar ou minimizar por botão conectado a controller.close().',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Quando escolher TrPersistentSheet vs TrSheet.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para painéis auxiliares simultâneos',
                  description:
                      'Ideal para mini-players, resumos de carrinho ou inspetores que convivem com a tela principal.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não bloqueie ações críticas sem confirmação modal',
                  description:
                      'Para decisões destrutivas ou bloqueantes, prefira TrDialog ou TrSheet modal.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
