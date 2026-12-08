import 'package:flutter/material.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrDataTable].
class DataTableAccessibilityPage extends StatelessWidget {
  /// Creates a [DataTableAccessibilityPage].
  const DataTableAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrDataTable — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para tabelas de dados, ordenação e seleção.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description: 'Requisitos relevantes para dados tabulares.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.3.1 Informações e Relações',
                  description:
                      'Cabeçalhos de coluna identificam cada célula; mantenha títulos curtos e descritivos.',
                ),
                UsageRule(
                  rule: '2.1.1 Teclado',
                  description:
                      'Ordenação e ações devem ser acionáveis por teclado, não apenas por hover.',
                ),
                UsageRule(
                  rule: '1.4.11 Contraste Não Textual',
                  description:
                      'Células com cor (status/valores) devem manter contraste adequado nos dois temas.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description: 'Recomendações de uso acessível em tabelas.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Descreva o status com texto, não só com cor',
                  description:
                      'Combine cor e rótulo textual para que a informação não dependa apenas da cor.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não sobrecarregue a tabela com muitas colunas',
                  description:
                      'Em telas estreitas, limite colunas e priorize as informações essenciais.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
