import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for the enterprise status widgets.
class EnterpriseStatusAccessibilityPage extends StatelessWidget {
  /// Creates an [EnterpriseStatusAccessibilityPage].
  const EnterpriseStatusAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'Enterprise Status — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para status, capacidade e bloqueios.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Requisitos relevantes para indicadores de estado.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.4.1 Uso de Cor',
                  description:
                      'Cada status traz rótulo textual, então a informação não depende apenas da cor.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste (Mínimo)',
                  description:
                      'Cores de texto e container vêm dos tokens do TrTheme para os dois temas.',
                ),
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Badges e banners expõem texto legível para leitores de tela.',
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
                  title: 'Sempre acompanhe a cor com texto',
                  description:
                      'O rótulo do status garante leitura para pessoas com daltonismo.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não exiba bloqueios apenas como aviso visual',
                  description:
                      'O banner descreve a consequência do bloqueio em texto claro.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
