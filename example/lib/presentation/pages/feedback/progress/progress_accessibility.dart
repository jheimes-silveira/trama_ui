import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrProgress].
class ProgressAccessibilityPage extends StatelessWidget {
  /// Creates a [ProgressAccessibilityPage].
  const ProgressAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrProgress — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para anúncio percentual, movimento reduzido e limites seguros.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Suporte automático a leitores de tela e movimento reduzido.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Quando value é fornecido, expõe Semantics(value: "X%") junto com semanticsLabel.',
                ),
                UsageRule(
                  rule: '2.3.3 Animações a partir de Interações',
                  description:
                      'Pausa automaticamente o loop indeterminado quando MediaQuery.disableAnimationsOf(context) for true.',
                ),
                UsageRule(
                  rule: '1.4.11 Contraste Não Textual',
                  description:
                      'Trilha surfaceContainerHighest e preenchimento primary garantem leitura clara em claro e escuro.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para barras e indicadores de progresso.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Informe semanticsLabel em operações assíncronas',
                  description:
                      'Descreva o contexto da carga (ex.: "Enviando arquivo") para usuários de TalkBack e VoiceOver.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não deixe barra indeterminada rodando fora de tela',
                  description:
                      'Desmonte ou alterne para estado determinado ao concluir a tarefa para economizar bateria.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
