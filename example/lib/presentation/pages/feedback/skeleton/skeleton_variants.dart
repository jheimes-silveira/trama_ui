import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrSkeleton].
class SkeletonVariantsPage extends StatelessWidget {
  /// Creates a [SkeletonVariantsPage].
  const SkeletonVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSkeleton — Variantes',
      description:
          'Construtor padrão e sliver para CustomScrollView, além de padrões '
          'de texto, lista, card e grade simulados.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Texto',
            description:
                'Skeleton para títulos e parágrafos mantendo a tipografia percebida.',
            child: TrCard(
              child: TrSkeleton(
                enabled: true,
                child: Padding(
                  padding: EdgeInsets.all(ds.spacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        width: 200,
                        height: 20,
                        color: ds.colors.surfaceVariant,
                      ),
                      SizedBox(height: ds.spacing.sm),
                      Container(
                        width: double.infinity,
                        height: 16,
                        color: ds.colors.surfaceVariant,
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Container(
                        width: 250,
                        height: 16,
                        color: ds.colors.surfaceVariant,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Lista',
            description:
                'Skeleton para itens de lista com avatar, título e subtítulo.',
            child: TrCard(
              child: TrSkeleton(
                enabled: true,
                child: _buildList(ds),
              ),
            ),
          ),
          ComponentSection(
            title: 'Card',
            description:
                'Skeleton para cards de produto preservando imagem e conteúdo.',
            child: TrCard(
              child: TrSkeleton(
                enabled: true,
                child: _buildCard(ds),
              ),
            ),
          ),
          ComponentSection(
            title: 'Grade',
            description: 'Skeleton para TrLayoutGrid de cards.',
            child: TrCard(
              child: TrSkeleton(
                enabled: true,
                child: TrLayoutGrid(
                  minColumnWidth: 150,
                  children: List<Widget>.generate(
                    4,
                    (index) => TrCard(
                      child: Padding(
                        padding: EdgeInsets.all(ds.spacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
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
                              color: ds.colors.surfaceVariant,
                            ),
                            SizedBox(height: ds.spacing.xs),
                            Container(
                              width: 50,
                              height: 12,
                              color: ds.colors.surfaceVariant,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Construtores disponíveis em TrSkeleton.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrSkeleton(...)',
                  description:
                      'Wrapper padrão para conteúdo fora de slivers (enabled: true por padrão).',
                ),
                VariantItem(
                  name: 'TrSkeleton.sliver(...)',
                  description:
                      'Versão sliver para CustomScrollView com mesmo parâmetro enabled.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(TrTheme ds) {
    return Column(
      children: List<Widget>.generate(
        3,
        (index) => Padding(
          padding: EdgeInsets.only(bottom: ds.spacing.sm),
          child: Row(
            children: <Widget>[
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
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: 120,
                      height: 16,
                      color: ds.colors.surfaceVariant,
                    ),
                    SizedBox(height: ds.spacing.xs),
                    Container(
                      width: 80,
                      height: 12,
                      color: ds.colors.surfaceVariant,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(TrTheme ds) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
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
              children: <Widget>[
                Container(
                  width: 100,
                  height: 16,
                  color: ds.colors.surfaceVariant,
                ),
                SizedBox(height: ds.spacing.sm),
                Container(
                  width: 60,
                  height: 14,
                  color: ds.colors.surfaceVariant,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
