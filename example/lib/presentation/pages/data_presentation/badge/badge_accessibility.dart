import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrBadge].
class BadgeAccessibilityPage extends StatelessWidget {
  /// Creates a [BadgeAccessibilityPage].
  const BadgeAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrBadge — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para contraste de texto em pílulas compactas e clareza semântica.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Garantias automáticas para contraste e escala tipográfica.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.4.3 Contraste Mínimo',
                  description:
                      'Todas as variantes utilizam pares validados (onPrimary/primary, onSecondaryContainer/secondaryContainer, onErrorContainer/errorContainer).',
                ),
                UsageRule(
                  rule: '1.4.4 Redimensionamento de Texto',
                  description:
                      'Texto em Flexible adapta-se a TextScaler até 2.0x sem cortes abruptos.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações de uso em status e contadores.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                const DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use texto curto e objetivo na badge',
                  description:
                      'Se a badge exibe apenas um número, forneça semanticsLabel contextual (ex.: "3 notificações").',
                  example: TrBadge(
                    semanticsLabel: '3 notificações não lidas',
                    child: Text('3'),
                  ),
                ),
                const DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não confie apenas na cor para indicar erro crítico',
                  description:
                      'Combine variante destructive com texto claro ou ícone descritivo.',
                  example: TrBadge.destructive(
                    leading: Icon(Icons.error),
                    child: Text('Crítico'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
