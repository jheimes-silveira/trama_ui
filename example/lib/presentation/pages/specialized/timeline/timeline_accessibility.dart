import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrTimeline].
class TimelineAccessibilityPage extends StatelessWidget {
  /// Creates a [TimelineAccessibilityPage].
  const TimelineAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrTimeline — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para históricos cronológicos e destaque de cor.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Requisitos relevantes para linhas do tempo.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.3.1 Informações e Relações',
                  description:
                      'Cada evento expõe título e horário como texto, permitindo leitura linear pela árvore semântica.',
                ),
                UsageRule(
                  rule: '1.4.1 Uso de Cor',
                  description:
                      'O accentColor reforça, mas o status também é descrito por texto (título/subtítulo).',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste (Mínimo)',
                  description:
                      'Textos usam cores do TrTheme, garantindo contraste nos temas claro e escuro.',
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
                  title: 'Descreva o evento em texto, não apenas por cor',
                  description:
                      'Título e subtítulo devem comunicar o que aconteceu sem depender do indicador colorido.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use cores de destaque conflitantes com o tema',
                  description:
                      'Prefira cores semânticas do TrTheme (success, warning, error).',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
