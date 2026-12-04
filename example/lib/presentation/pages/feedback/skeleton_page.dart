import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class SkeletonPage extends StatefulWidget {
  const SkeletonPage({super.key});

  @override
  State<SkeletonPage> createState() => _SkeletonPageState();
}

class _SkeletonPageState extends State<SkeletonPage> {
  bool _isLoading = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSkeleton',
      description:
          'Wrapper de skeletonizer para estados de loading. Use para manter layout durante carregamento.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Skeleton Básico',
            description: 'Texto simulando loading.',
            child: TrSkeleton(
              enabled: true,
              child: Padding(
                padding: EdgeInsets.all(ds.spacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 200,
                      height: 20,
                      color: ds.colors.surfaceContainerHighest,
                    ),
                    SizedBox(height: ds.spacing.sm),
                    Container(
                      width: double.infinity,
                      height: 16,
                      color: ds.colors.surfaceContainerHighest,
                    ),
                    SizedBox(height: ds.spacing.xs),
                    Container(
                      width: 250,
                      height: 16,
                      color: ds.colors.surfaceContainerHighest,
                    ),
                  ],
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Lista de Skeletons',
            description: 'Skeleton simulando lista de itens.',
            child: TrSkeleton(
              enabled: true,
              child: Column(
                children: List.generate(
                  3,
                  (index) => Padding(
                    padding: EdgeInsets.only(bottom: ds.spacing.sm),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: ds.colors.surfaceContainerHighest,
                            borderRadius: ds.borderRadius.sm,
                          ),
                        ),
                        SizedBox(width: ds.spacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 120,
                                height: 16,
                                color: ds.colors.surfaceContainerHighest,
                              ),
                              SizedBox(height: ds.spacing.xs),
                              Container(
                                width: 80,
                                height: 12,
                                color: ds.colors.surfaceContainerHighest,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Card Skeleton',
            description: 'Skeleton simulando card de produto.',
            child: TrSkeleton(
              enabled: true,
              child: TrCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 100,
                      decoration: BoxDecoration(
                        color: ds.colors.surfaceContainerHighest,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(ds.spacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 100,
                            height: 16,
                            color: ds.colors.surfaceContainerHighest,
                          ),
                          SizedBox(height: ds.spacing.sm),
                          Container(
                            width: 60,
                            height: 14,
                            color: ds.colors.surfaceContainerHighest,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Toggle Skeleton',
            description: 'Demonstração de skeleton ativado/desativado.',
            child: Column(
              children: [
                Row(
                  children: [
                    TrButton(
                      label: _isLoading ? 'Loading...' : 'Loaded',
                      variant: TrButtonVariant.primary,
                      isLoading: _isLoading,
                      onPressed: () {
                        setState(() => _isLoading = !_isLoading);
                      },
                    ),
                    SizedBox(width: ds.spacing.md),
                    Text(
                      _isLoading ? 'Skeleton visível' : 'Conteúdo real',
                      style: ds.typography.bodyMedium.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ds.spacing.lg),
                TrSkeleton(
                  enabled: _isLoading,
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: ds.colors.surfaceContainerHighest,
                          borderRadius: ds.borderRadius.sm,
                        ),
                      ),
                      SizedBox(width: ds.spacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 120,
                              height: 16,
                              color: ds.colors.surfaceContainerHighest,
                            ),
                            SizedBox(height: ds.spacing.xs),
                            Container(
                              width: 80,
                              height: 12,
                              color: ds.colors.surfaceContainerHighest,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'TrLayoutGrid com Skeleton',
            description: 'Skeleton para grid de cards.',
            child: TrSkeleton(
              enabled: true,
              child: TrLayoutGrid(
                minColumnWidth: 150,
                children: List.generate(
                  4,
                  (index) => TrCard(
                    child: Padding(
                      padding: EdgeInsets.all(ds.spacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 60,
                            decoration: BoxDecoration(
                              color: ds.colors.surfaceContainerHighest,
                              borderRadius: ds.borderRadius.sm,
                            ),
                          ),
                          SizedBox(height: ds.spacing.sm),
                          Container(
                            width: 80,
                            height: 14,
                            color: ds.colors.surfaceContainerHighest,
                          ),
                          SizedBox(height: ds.spacing.xs),
                          Container(
                            width: 50,
                            height: 12,
                            color: ds.colors.surfaceContainerHighest,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Regras de Uso',
            description: 'Boas práticas para skeletons.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _UsageRule(
                  rule: 'Layout idêntico',
                  description:
                      'Skeleton deve ter o mesmo layout do conteúdo carregado.',
                ),
                _UsageRule(
                  rule: 'Nunca branco puro',
                  description:
                      'Use cor do tema (surfaceContainerHighest) para skeletons.',
                ),
                _UsageRule(
                  rule: '4 estados',
                  description: 'Sempre cubra: loading, empty, error, loaded.',
                ),
                _UsageRule(
                  rule: 'Spinner apenas em ações',
                  description:
                      'Use skeleton para listas, spinner para ações pontuais.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso do TrSkeleton.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                '// Skeleton básico\n'
                'TrSkeleton(\n'
                '  enabled: isLoading,\n'
                '  child: Content(),\n'
                ')\n\n'
                '// Sliver para CustomScrollView\n'
                'TrSkeleton.sliver(\n'
                '  enabled: isLoading,\n'
                '  sliver: SliverList(...),\n'
                ')\n\n'
                '// State machine\n'
                'switch (state) {\n'
                '  case ListState.loading() when items.isEmpty:\n'
                '    => const _SkeletonView(),\n'
                '  case ListState.loaded() when items.isEmpty:\n'
                '    => TrEmptyState(...),\n'
                '  case ListState.loaded():\n'
                '    => _buildList(),\n'
                '}',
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
