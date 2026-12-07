import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for `TrToast`.
class ToastAccessibilityPage extends StatelessWidget {
  /// Creates a [ToastAccessibilityPage].
  const ToastAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrToast — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para live regions, tempo de leitura e alternativa ao swipe.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Comunicação assistiva e descarte seguro de notificações.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '4.1.3 Mensagens de Status',
                  description:
                      'TrToast envolve cada notificação em Semantics(container: true, liveRegion: true) para anúncio imediato sem roubar o foco atual.',
                ),
                UsageRule(
                  rule: '2.2.1 Tempo Ajustável / Persistência',
                  description:
                      'Passe duration: null + showCloseButton: true quando o toast contiver ações importantes que exijam tempo extra.',
                ),
                UsageRule(
                  rule: '2.5.1 Alternativa ao Swipe',
                  description:
                      'showCloseButton: true disponibiliza botão acionável por toque e teclado além do swipe horizontal.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para toasts claros e não intrusivos.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Prefira TrToast ao legado TrTopSnackbar',
                  description:
                      'TrToast cancela todos os timers no dispose(), respeita liveRegion e acompanha TrTheme claro e escuro.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não coloque ações obrigatórias em toasts com duração curta',
                  description:
                      'Para confirmações bloqueantes ou erros críticos persistentes, use TrDialog ou TrAlert.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
