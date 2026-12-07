import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class SearchFieldPage extends StatelessWidget {
  const SearchFieldPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSearchField',
      description:
          'Campo de busca com ícone e botão de limpar. Use para buscas em listas e filtros.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Uso Básico',
            description: 'Campo de busca simples.',
            child: TrSearchField(
              hintText: 'Buscar por nome...',
              onChanged: (value) {},
            ),
          ),
          ComponentSection(
            title: 'Com Callback',
            description: 'Busca com callback de mudança.',
            child: TrSearchField(
              hintText: 'Buscar documentos...',
              onChanged: (value) {
                // Implementar debounce na prática
              },
            ),
          ),
          ComponentSection(
            title: 'Uso em Lista',
            description: 'Exemplo de uso em uma tela de listagem.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.md,
              ),
              child: Column(
                children: [
                  TrSearchField(
                    hintText: 'Buscar cliente...',
                    onChanged: (value) {},
                  ),
                  SizedBox(height: ds.spacing.md),
                  Container(
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: ds.colors.surface,
                      borderRadius: ds.borderRadius.sm,
                      border: Border.all(color: ds.colors.outlineVariant),
                    ),
                    child: Row(
                      children: [
                        TrIcon(
                          TrIcons.account,
                          size: 20,
                          color: ds.colors.onSurfaceVariant,
                        ),
                        SizedBox(width: ds.spacing.md),
                        Expanded(
                          child: Text(
                            'Maria Santos',
                            style: ds.typography.bodyMedium,
                          ),
                        ),
                        TrIcon(
                          TrIcons.chevronRight,
                          size: 20,
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  Container(
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: ds.colors.surface,
                      borderRadius: ds.borderRadius.sm,
                      border: Border.all(color: ds.colors.outlineVariant),
                    ),
                    child: Row(
                      children: [
                        TrIcon(
                          TrIcons.account,
                          size: 20,
                          color: ds.colors.onSurfaceVariant,
                        ),
                        SizedBox(width: ds.spacing.md),
                        Expanded(
                          child: Text(
                            'Pedro Oliveira',
                            style: ds.typography.bodyMedium,
                          ),
                        ),
                        TrIcon(
                          TrIcons.chevronRight,
                          size: 20,
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Regras de Uso',
            description: 'Boas práticas para campos de busca.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _UsageRule(
                  rule: 'Debounce',
                  description:
                      'Implemente debounce (300-500ms) para evitar chamadas excessivas.',
                ),
                _UsageRule(
                  rule: 'Estado Vazio',
                  description:
                      'Mostre TrEmptyState quando a busca não retornar resultados.',
                ),
                _UsageRule(
                  rule: 'Teclado',
                  description:
                      'Use TextInputAction.search para acionar a busca com Enter.',
                ),
                _UsageRule(
                  rule: 'Autofocus',
                  description: 'Considere autofocus em buscas de dashboards.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso do TrSearchField.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                '// Básico\n'
                'TrSearchField(\n'
                '  hintText: "Buscar cliente...",\n'
                '  onChanged: (value) {\n'
                '    // Implementar busca\n'
                '  },\n'
                ')',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UsageRule extends StatelessWidget {
  final String rule;
  final String description;

  const _UsageRule({required this.rule, required this.description});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(TrIcons.checkCircle, size: 16, color: ds.colors.success),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: ds.typography.bodyMedium,
                children: [
                  TextSpan(
                    text: '$rule: ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
