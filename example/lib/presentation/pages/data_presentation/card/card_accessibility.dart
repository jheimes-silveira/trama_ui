import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrCard].
class CardAccessibilityPage extends StatelessWidget {
  /// Creates a [CardAccessibilityPage].
  const CardAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrCard — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para cartões estáticos e acionáveis por teclado/leitor de tela.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Comportamento acessível automático conforme o modo.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.1.1 Teclado & 2.4.7 Foco Visível',
                  description:
                      'Quando onTap é fornecido, TrCard delega interação ao TrTappable com suporte a Enter/Space e anel TrFocusedOutline.',
                ),
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Cards clicáveis anunciam papel button; cards estáticos preservam agrupamento semântico limpo.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para cartões informativos e acionáveis.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Defina semanticsLabel em cards clicáveis com conteúdo complexo',
                  description:
                      'Ajuda usuários de TalkBack/VoiceOver a entenderem o destino da ação sem navegar por dezenas de nós.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não coloque outros botões dentro de um TrCard com onTap',
                  description:
                      'Prefira ações dedicadas em cards estáticos ou itens separados via TrItemGroup.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
