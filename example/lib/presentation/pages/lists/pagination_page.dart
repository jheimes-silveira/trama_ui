import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class PaginationPage extends StatelessWidget {
  const PaginationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPagination',
      description:
          'Controles de paginação com 3 variantes: paginationDefault, compact e simple.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Variantes',
            description: 'As 3 variantes de paginação disponíveis.',
            child: Column(
              children: [
                _PaginationExample(
                  name: 'paginationDefault (Full)',
                  state: CSPaginationState(
                    page: 2,
                    totalCount: 48,
                    pageSize: 12,
                  ),
                  variant: TrPaginationVariant.paginationDefault,
                  ds: ds,
                ),
                SizedBox(height: ds.spacing.lg),
                _PaginationExample(
                  name: 'compact (Mobile)',
                  state: CSPaginationState(
                    page: 2,
                    totalCount: 48,
                    pageSize: 12,
                  ),
                  variant: TrPaginationVariant.compact,
                  ds: ds,
                ),
                SizedBox(height: ds.spacing.lg),
                _PaginationExample(
                  name: 'simple (Apenas números)',
                  state: CSPaginationState(
                    page: 2,
                    totalCount: 48,
                    pageSize: 12,
                  ),
                  variant: TrPaginationVariant.simple,
                  ds: ds,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Estados de Página',
            description:
                'Primeira página, última página e páginas intermediárias.',
            child: Column(
              children: [
                _PaginationExample(
                  name: 'Primeira página',
                  state: CSPaginationState(
                    page: 1,
                    totalCount: 48,
                    pageSize: 12,
                  ),
                  variant: TrPaginationVariant.paginationDefault,
                  ds: ds,
                ),
                SizedBox(height: ds.spacing.lg),
                _PaginationExample(
                  name: 'Última página',
                  state: CSPaginationState(
                    page: 5,
                    totalCount: 48,
                    pageSize: 12,
                  ),
                  variant: TrPaginationVariant.paginationDefault,
                  ds: ds,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Com Page Size Selector',
            description: 'Seletor de quantidade de itens por página.',
            child: _PaginationExample(
              name: 'Com page sizes',
              state: CSPaginationState(page: 1, totalCount: 96, pageSize: 12),
              variant: TrPaginationVariant.paginationDefault,
              showPageSizeSelector: true,
              ds: ds,
            ),
          ),
          ComponentSection(
            title: 'Responsividade',
            description:
                'Use compact em mobile e paginationDefault em desktop.',
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: ds.colors.surfaceContainerHighest,
                      borderRadius: ds.borderRadius.sm,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mobile (< 600px)',
                          style: ds.typography.labelMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: ds.spacing.sm),
                        TrPagination(
                          state: CSPaginationState(
                            page: 2,
                            totalCount: 48,
                            pageSize: 12,
                          ),
                          variant: TrPaginationVariant.compact,
                          showResultsInfo: false,
                          onPageChanged: (page) {},
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: ds.spacing.md),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: ds.colors.surfaceContainerHighest,
                      borderRadius: ds.borderRadius.sm,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Desktop (>= 600px)',
                          style: ds.typography.labelMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: ds.spacing.sm),
                        TrPagination(
                          state: CSPaginationState(
                            page: 2,
                            totalCount: 48,
                            pageSize: 12,
                          ),
                          variant: TrPaginationVariant.paginationDefault,
                          onPageChanged: (page) {},
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Sem Info de Resultados',
            description: 'Paginação oculta a informação de range.',
            child: _PaginationExample(
              name: 'showResultsInfo: false',
              state: CSPaginationState(page: 3, totalCount: 84, pageSize: 12),
              variant: TrPaginationVariant.paginationDefault,
              showResultsInfo: false,
              ds: ds,
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso do TrPagination.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                'TrPagination(\n'
                '  state: CSPaginationState(\n'
                '    page: 2,\n'
                '    totalCount: 48,\n'
                '    pageSize: 12,\n'
                '  ),\n'
                '  onPageChanged: (page) {\n'
                '    controller.setPage(page);\n'
                '  },\n'
                '  onPageSizeChanged: (size) {\n'
                '    controller.setPageSize(size);\n'
                '  },\n'
                '  variant: TrPaginationVariant.paginationDefault,\n'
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

class _PaginationExample extends StatelessWidget {
  const _PaginationExample({
    required this.name,
    required this.state,
    required this.variant,
    this.showPageSizeSelector = false,
    this.showResultsInfo = true,
    required this.ds,
  });

  final String name;
  final CSPaginationState state;
  final TrPaginationVariant variant;
  final bool showPageSizeSelector;
  final bool showResultsInfo;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: ds.typography.labelMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          TrPagination(
            state: state,
            variant: variant,
            showPageSizeSelector: showPageSizeSelector,
            showResultsInfo: showResultsInfo,
            onPageChanged: (page) {},
            onPageSizeChanged: showPageSizeSelector ? (size) {} : null,
          ),
        ],
      ),
    );
  }
}
