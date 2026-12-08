import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrCategoryItemChip].
class CategoryChipAccessibilityPage extends StatelessWidget {
  /// Creates a [CategoryChipAccessibilityPage].
  const CategoryChipAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrCategoryItemChip — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para alvos de toque, estado e contraste.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Requisitos relevantes para chips de categoria.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '2.5.5 Tamanho do Alvo',
                  description:
                      'O círculo de 56x56 fornece alvo de toque confortável; mantenha o rótulo junto ao ícone.',
                ),
                UsageRule(
                  rule: '1.4.11 Contraste Não Textual',
                  description:
                      'O estado selecionado usa cores de destaque do TrTheme; verifique contraste do ícone sobre o fundo.',
                ),
                UsageRule(
                  rule: '1.3.1 Informações e Relações',
                  description:
                      'Mantenha o rótulo textual visível para não depender apenas do ícone para comunicar a categoria.',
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
                  title: 'Mantenha o rótulo sempre visível',
                  description:
                      'O texto sob o ícone é essencial para leitores de tela e para compreensão rápida.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa apenas da cor para indicar seleção',
                  description:
                      'Combine cor, sombra e posição de destaque para comunicar o estado ativo.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
