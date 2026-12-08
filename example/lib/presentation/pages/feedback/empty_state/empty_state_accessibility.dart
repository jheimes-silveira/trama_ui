import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Accessibility guide (WCAG 2.1 AA) for [TrEmptyState].
class EmptyStateAccessibilityPage extends StatelessWidget {
  /// Creates an [EmptyStateAccessibilityPage].
  const EmptyStateAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrEmptyState — Acessibilidade',
      description:
          'Diretrizes WCAG 2.1 AA para estados vazios: semântica textual, '
          'contraste e ações acessíveis nos temas claro e escuro.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Critérios WCAG 2.1 AA Atendidos',
            description:
                'Texto legível, contraste adaptado ao tema e anúncio claro do estado.',
            child: Column(
              children: const <Widget>[
                UsageRule(
                  rule: '1.3.1 Informações e Relações',
                  description:
                      'Título e descrição são Text widgets lidos em ordem natural por leitores de tela.',
                ),
                UsageRule(
                  rule: '1.4.3 Contraste (Mínimo)',
                  description:
                      'Usa TrColors.onSurface e onSurfaceVariant herdados do TrTheme, adaptados ao claro e escuro.',
                ),
                UsageRule(
                  rule: '1.4.11 Contraste Não Textual',
                  description:
                      'Ícone usa TrColors.primary com alpha 0.6 sobre surfaceContainerHighest com alpha 0.4.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Boas Práticas (Do & Don\'t)',
            description:
                'Recomendações de acessibilidade ao integrar TrEmptyState.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use ícone com significado correspondente ao contexto',
                  description:
                      'O ícone ilustrativo deve reforçar o significado do vazio (ex.: '
                      'TrIcons.search para buscas sem resultado, TrIcons.fileText para documentos).',
                  example: Container(
                    padding: EdgeInsets.all(ds.spacing.lg),
                    decoration: BoxDecoration(
                      color: ds.colors.surfaceContainerHighest,
                      borderRadius: ds.borderRadius.md,
                    ),
                    child: TrEmptyState(
                      icon: TrIcons.search,
                      title: 'Nenhum resultado',
                      description: 'Tente ajustar sua busca ou filtros.',
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não dependa apenas do ícone para comunicar o estado',
                  description:
                      'O ícone é decorativo. O título e a descrição devem comunicar '
                      'o estado mesmo sem leitura visual do ícone.',
                  code: '''
// Use textos claros mesmo com ícone presente:
TrEmptyState(
  icon: TrIcons.inbox,
  title: 'Nenhum item encontrado',
  description: 'Ajuste os filtros ou crie um novo item.',
)''',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não exiba ação sem foco visível ou label claro',
                  description:
                      'Botões abaixo do estado vazio devem usar TrButton com label '
                      'imperativo e manter foco/contraste do tema ativo.',
                  code: '''
// Prefira label imperativo e variant do tema:
TrButton(
  label: 'Cadastrar cliente',
  variant: TrButtonVariant.primary,
  onPressed: () {},
)''',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
