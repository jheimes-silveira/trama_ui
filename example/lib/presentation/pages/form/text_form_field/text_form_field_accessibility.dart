import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrTextFormField].
class TextFormFieldAccessibilityPage extends StatelessWidget {
  /// Creates a [TextFormFieldAccessibilityPage].
  const TextFormFieldAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrTextFormField — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para campos de formulário com validação.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Integração nativa com FormField e anúncio de erros.',
            child: Column(
              children: <Widget>[
                UsageRule(
                  rule: '3.3.1 Identificação do Erro',
                  description:
                      'Mensagens de validação são exibidas via TrLabel com liveRegion para leitores de tela.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste Mínimo',
                  description:
                      'Texto, rótulo e erro usam cores de TrTheme com contraste mínimo 4.5:1 em claro e escuro.',
                ),
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'Foco navegável por teclado com rótulo persistente e indicador de foco visível.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para formulários acessíveis.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Vincule cada campo ao seu rótulo',
                  description:
                      'Sempre forneça label para que o controle seja anunciado corretamente.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não valide apenas ao submeter sem avisar',
                  description:
                      'Combine autovalidateMode com feedback claro para guiar a correção.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
