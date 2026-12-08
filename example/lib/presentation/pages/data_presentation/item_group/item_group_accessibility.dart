import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrItemGroup].
class ItemGroupAccessibilityPage extends StatelessWidget {
  /// Creates an [ItemGroupAccessibilityPage].
  const ItemGroupAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrItemGroup — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para navegação por foco em grupo e divisores decorativos.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Garantias aplicadas pelo TrItemGroup.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.4.3 Ordem de Foco',
                  description:
                      'Envolve os filhos em FocusTraversalGroup para navegação previsível por Tab/Shift+Tab.',
                ),
                UsageRule(
                  rule: '1.3.1 Informações e Relações',
                  description:
                      'Divisores TrDivider internos são decorativos e excluídos da árvore semântica para não poluir leitores de tela.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações para menus e listas agrupadas.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use maxHeight em menus extensos',
                  description:
                      'Mantém a altura sob controle e ativa virtualização via ListView.separated.',
                  example: TrItemGroup(
                    maxHeight: 120,
                    children: <Widget>[
                      TrItem(title: const Text('Opção 1'), onPress: () {}),
                      TrItem(title: const Text('Opção 2'), onPress: () {}),
                      TrItem(title: const Text('Opção 3'), onPress: () {}),
                    ],
                  ),
                ),
                const DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não adicione TrDivider manualmente dentro de children',
                  description:
                      'Deixe o TrItemGroup gerenciar os N-1 divisores automaticamente.',
                  code: 'TrItemGroup(\n  children: [\n    itemA,\n    itemB,\n  ], // sem TrDivider manual\n)',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
