import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrAlert].
class AlertAccessibilityPage extends StatelessWidget {
  /// Creates an [AlertAccessibilityPage].
  const AlertAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrAlert — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para live regions, contraste semântico e tolerância a TextScaler 2.0x.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Garantias automáticas para leitores de tela e baixa visão.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '4.1.3 Mensagens de Status',
                  description:
                      'Envolve o alerta em Semantics(container: true, liveRegion: true) para anúncio imediato em TalkBack e VoiceOver.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste Mínimo',
                  description:
                      'Usa pares onErrorContainer/errorContainer, onWarningContainer/warningContainer e onSuccessContainer/successContainer em claro e escuro.',
                ),
                UsageRule(
                  rule: '1.4.4 Redimensionamento de Texto',
                  description:
                      'Textos em Expanded permitem quebra de linha fluida sem overflow mesmo em 320px com TextScaler 2.0x.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para alertas claros e acessíveis.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Combine cor e ícone semântico',
                  description:
                      'Nunca comunique severidade apenas por cor; mantenha o ícone padrão ou equivalente descritivo.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não coloque textos longos dentro de Row sem flex',
                  description:
                      'Caso customize o conteúdo do título, preserve quebra de linha para evitar cortes horizontais.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
