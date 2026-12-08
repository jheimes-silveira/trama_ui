import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrPicker].
class PickerAccessibilityPage extends StatelessWidget {
  /// Creates a [PickerAccessibilityPage].
  const PickerAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrPicker — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para seleção por rodas com apoio assistivo.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Rótulos por coluna e contraste adequado.',
            child: Column(
              children: <Widget>[
                UsageRule(
                  rule: '4.1.2 Nome, Papel, Valor',
                  description:
                      'Cada TrPickerWheel expõe semanticsLabel descrevendo a coluna (ex.: dia, mês, ano).',
                ),
                UsageRule(
                  rule: '1.4.11 Contraste Não Textual',
                  description:
                      'O item selecionado usa cores derivadas de TrTheme com contraste AA em claro e escuro.',
                ),
                UsageRule(
                  rule: '2.5.1 Gestos de Ponteiro',
                  description:
                      'Além da rolagem, a seleção pode ser incrementada/decrementada assistivamente.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para seletores de roda.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Rotule cada roda com semanticsLabel',
                  description:
                      'Informe o significado de cada coluna para leitores de tela.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use rodas para listas muito longas',
                  description:
                      'Para grandes volumes, prefira TrSelect com busca para reduzir esforço de navegação.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
