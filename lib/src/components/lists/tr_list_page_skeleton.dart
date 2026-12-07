import 'package:trama_ui/src/components/card/card.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Skeleton genérico para páginas de lista.
///
/// Usado durante o carregamento de dados para proporcionar
/// feedback visual consistente.
class TrListPageSkeleton extends StatelessWidget {
  const TrListPageSkeleton({
    super.key,
    this.itemCount = 5,
    this.showHeader = true,
    this.showFilters = true,
    this.showKpis = true,
    this.kpiCount = 4,
  });

  /// Número de itens (linhas/cards) no skeleton.
  final int itemCount;

  /// Se deve mostrar o skeleton do header (título + botão).
  final bool showHeader;

  /// Se deve mostrar o skeleton dos filtros.
  final bool showFilters;

  /// Se deve mostrar o skeleton dos KPIs.
  final bool showKpis;

  /// Número de KPIs a mostrar.
  final int kpiCount;

  @override
  Widget build(BuildContext context) {
    return const Skeletonizer(
      child: _SkeletonContent(),
    );
  }
}

class _SkeletonContent extends StatelessWidget {
  const _SkeletonContent();

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Skeleton do cabeçalho
          _SkeletonHeader(ds: ds),
          SizedBox(height: ds.spacing.lg),

          // Skeleton dos KPIs
          _SkeletonKpis(ds: ds),
          SizedBox(height: ds.spacing.lg),

          // Skeleton dos filtros
          _SkeletonFilters(ds: ds),
          SizedBox(height: ds.spacing.lg),

          // Skeleton dos itens da lista
          _SkeletonListItems(ds: ds),
        ],
      ),
    );
  }
}

class _SkeletonHeader extends StatelessWidget {
  const _SkeletonHeader({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 16,
              width: 200,
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.xs,
              ),
            ),
            SizedBox(height: ds.spacing.xxs),
            Container(
              height: 12,
              width: 150,
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.xs,
              ),
            ),
          ],
        ),
        Container(
          height: 40,
          width: 140,
          decoration: BoxDecoration(
            color: ds.colors.surfaceContainerHighest,
            borderRadius: ds.borderRadius.sm,
          ),
        ),
      ],
    );
  }
}

class _SkeletonKpis extends StatelessWidget {
  const _SkeletonKpis({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;

        if (isMobile) {
          return Column(
            children: List.generate(
              4,
              (index) => Padding(
                padding: EdgeInsets.only(bottom: ds.spacing.sm),
                child: _buildKpiCard(ds),
              ),
            ),
          );
        }

        return Row(
          children: List.generate(
            4,
            (index) => Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: index < 3 ? ds.spacing.md : 0,
                ),
                child: _buildKpiCard(ds),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildKpiCard(TrTheme ds) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 12,
                width: 80,
                decoration: BoxDecoration(
                  color: ds.colors.surfaceContainerHighest,
                  borderRadius: ds.borderRadius.xs,
                ),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.sm),
          Container(
            height: 28,
            width: 60,
            decoration: BoxDecoration(
              color: ds.colors.surfaceContainerHighest,
              borderRadius: ds.borderRadius.xs,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Container(
            height: 10,
            width: 100,
            decoration: BoxDecoration(
              color: ds.colors.surfaceContainerHighest,
              borderRadius: ds.borderRadius.xs,
            ),
          ),
        ],
      ),
    );
  }
}

class _SkeletonFilters extends StatelessWidget {
  const _SkeletonFilters({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600;

        if (isMobile) {
          return Column(
            children: [
              _buildSearchField(ds),
              SizedBox(height: ds.spacing.sm),
              _buildChosenField(ds),
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: _buildSearchField(ds)),
            SizedBox(width: ds.spacing.md),
            _buildChosenField(ds),
            SizedBox(width: ds.spacing.md),
            _buildChosenField(ds),
          ],
        );
      },
    );
  }

  Widget _buildSearchField(TrTheme ds) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
    );
  }

  Widget _buildChosenField(TrTheme ds) {
    return Container(
      width: 160,
      height: 48,
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
    );
  }
}

class _SkeletonListItems extends StatelessWidget {
  const _SkeletonListItems({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        5,
        (index) => Padding(
          padding: EdgeInsets.only(bottom: ds.spacing.sm),
          child: _buildListItem(ds),
        ),
      ),
    );
  }

  Widget _buildListItem(TrTheme ds) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 18,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: ds.colors.surfaceContainerHighest,
                        borderRadius: ds.borderRadius.xs,
                      ),
                    ),
                    SizedBox(height: ds.spacing.xs),
                    Container(
                      height: 12,
                      width: 120,
                      decoration: BoxDecoration(
                        color: ds.colors.surfaceContainerHighest,
                        borderRadius: ds.borderRadius.xs,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: ds.spacing.md),
              Container(
                height: 20,
                width: 80,
                decoration: BoxDecoration(
                  color: ds.colors.surfaceContainerHighest,
                  borderRadius: ds.borderRadius.xs,
                ),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.sm),
          Divider(color: ds.colors.outlineVariant),
          SizedBox(height: ds.spacing.sm),
          Row(
            children: [
              Container(
                height: 12,
                width: 100,
                decoration: BoxDecoration(
                  color: ds.colors.surfaceContainerHighest,
                  borderRadius: ds.borderRadius.xs,
                ),
              ),
              const Spacer(),
              Container(
                height: 12,
                width: 80,
                decoration: BoxDecoration(
                  color: ds.colors.surfaceContainerHighest,
                  borderRadius: ds.borderRadius.xs,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
