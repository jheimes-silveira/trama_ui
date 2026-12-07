import 'package:trama_ui/src/components/data_table/tr_kpi_card.dart';
import 'package:trama_ui/src/components/tr_app_bar.dart';
import 'package:trama_ui/src/components/button/button.dart';
import 'package:trama_ui/src/components/card/card.dart';
import 'package:trama_ui/src/components/tr_empty_state.dart';
import 'package:trama_ui/src/components/tr_layout_grid.dart';
import 'package:trama_ui/src/components/tr_refresh_indicator.dart';
import 'package:trama_ui/src/components/scaffold/scaffold.dart';
import 'package:trama_ui/src/iconography/tr_icon_data.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/tokens/tr_breakpoints.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

/// Widget de alto nível para telas de lista.
///
/// Encapsula toda a estrutura padrão de uma tela de lista:
/// - AppBar com título e ações
/// - Header com métricas e filtros
/// - Lista responsiva (tabela desktop / cards mobile)
/// - Empty state e loading state
/// - Pull-to-refresh
///
/// Exemplo de uso:
/// ```dart
/// TrListPageTemplate<T>(
///   title: 'Gestão de Escritórios',
///   kpis: [TrKpiCard(...), ...],
///   filters: [searchField, chosenFilter],
///   fetchData: () => repository.getItems(),
///   itemBuilder: (item, ds) => MyListItem(item: item),
///   mobileItemBuilder: (item, ds) => MyCardItem(item: item),
/// )
/// ```
class TrListPageTemplate<T> extends StatefulWidget {
  const TrListPageTemplate({
    required this.title,
    super.key,
    this.subtitle,
    this.breadcrumbs,
    this.actions,
    this.kpis,
    this.filters,
    this.searchController,
    this.onSearchChanged,
    this.searchHintText,
    this.fetchData,
    this.onRefresh,
    this.itemBuilder,
    this.mobileItemBuilder,
    this.emptyIcon,
    this.emptyTitle,
    this.emptyDescription,
    this.emptyActionLabel,
    this.emptyAction,
    this.pagination,
    this.onPageChanged,
    this.isLoading,
    this.items,
    this.itemCount,
    this.headerLeading,
    this.breakpoint,
  });

  /// Título da página.
  final String title;

  /// Subtítulo opcional.
  final String? subtitle;

  /// Breadcrumbs para navegação hierárquica.
  final List<TrAppBarBreadcrumb>? breadcrumbs;

  /// Ações da AppBar.
  final List<Widget>? actions;

  /// Lista de KPIs a serem exibidos no header.
  final List<TrKpiCard>? kpis;

  /// Lista de widgets de filtro (TrTextField, TrChosen*, etc).
  final List<Widget>? filters;

  /// Controller do campo de busca.
  final TextEditingController? searchController;

  /// Callback chamado quando o texto de busca muda.
  final ValueChanged<String>? onSearchChanged;

  /// Placeholder do campo de busca.
  final String? searchHintText;

  /// Função para carregar dados.
  final Future<List<T>> Function()? fetchData;

  /// Callback para refresh (pull-to-refresh).
  final Future<void> Function()? onRefresh;

  /// Construtor de item para desktop (tabela).
  final Widget Function(T item, TrTheme ds)? itemBuilder;

  /// Construtor de item para mobile (cards).
  final Widget Function(T item, TrTheme ds)? mobileItemBuilder;

  /// Ícone para empty state.
  final TrIconData? emptyIcon;

  /// Título para empty state.
  final String? emptyTitle;

  /// Descrição para empty state.
  final String? emptyDescription;

  /// Label do botão de ação no empty state.
  final String? emptyActionLabel;

  /// Callback do botão de ação no empty state.
  final VoidCallback? emptyAction;

  /// Estado de paginação.
  final TrListPaginationState? pagination;

  /// Callback quando a página muda.
  final ValueChanged<int>? onPageChanged;

  /// Se está carregando (alternativa ao fetchData).
  final bool? isLoading;

  /// Itens carregados (alternativa ao fetchData).
  final List<T>? items;

  /// Contador total de itens.
  final int? itemCount;

  /// Widget opcional à esquerda do título no header.
  final Widget? headerLeading;

  /// Breakpoint customizado para alternar mobile/desktop.
  final double? breakpoint;

  @override
  State<TrListPageTemplate<T>> createState() => _DSListPageTemplateState<T>();
}

class _DSListPageTemplateState<T> extends State<TrListPageTemplate<T>> {
  bool _isLoading = true;
  List<T> _items = [];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    widget.searchController?.addListener(_onSearchChanged);
    _loadData();
  }

  @override
  void dispose() {
    widget.searchController?.removeListener(_onSearchChanged);
    super.dispose();
  }

  void _onSearchChanged() {
    final newQuery = widget.searchController?.text ?? '';
    if (newQuery != _searchQuery) {
      setState(() => _searchQuery = newQuery);
      widget.onSearchChanged?.call(newQuery);
    }
  }

  Future<void> _loadData() async {
    if (widget.fetchData == null) return;

    setState(() => _isLoading = true);
    try {
      final data = await widget.fetchData!();
      setState(() {
        _items = data;
        _isLoading = false;
      });
    } on Exception {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _handleRefresh() async {
    if (widget.onRefresh != null) {
      await widget.onRefresh!();
    } else {
      await _loadData();
    }
  }

  List<T> get _filteredItems {
    if (_searchQuery.isEmpty) return _items;
    // Subclasses podem sobrescrever este método para lógica
    // de filtro customizada
    return _items;
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final breakpoint = widget.breakpoint ?? TrBreakpoints.tablet;
    final isMobile = screenWidth < breakpoint;

    final effectiveLoading = widget.isLoading ?? _isLoading;
    final effectiveItems = widget.items ?? _items;
    final filteredItems = _filteredItems;

    return TrScaffold(
      appBars: [
        TrAppBar(
          title: Text(widget.title),
          subtitle: widget.subtitle,
          breadcrumbs: widget.breadcrumbs,
          actions: widget.actions,
        ),
      ],
      body: SafeArea(
        top: false,
        child: TrRefreshIndicator(
          onRefresh: _handleRefresh,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _buildHeader(ds, effectiveItems.length, isMobile),
              ),
              SliverFillRemaining(
                child: _buildContent(
                  ds,
                  filteredItems,
                  effectiveLoading,
                  isMobile,
                ),
              ),
              if (widget.pagination != null)
                SliverToBoxAdapter(
                  child: _buildPagination(ds),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(TrTheme ds, int totalCount, bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? ds.spacing.md : ds.spacing.lg),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        border: Border(
          bottom: BorderSide(color: ds.colors.outlineVariant),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Título + Contador + Ação
          _buildTitleRow(ds, totalCount),
          if (widget.kpis != null && widget.kpis!.isNotEmpty) ...[
            SizedBox(height: ds.spacing.md),
            _buildKpis(ds, isMobile),
          ],
          if (widget.filters != null && widget.filters!.isNotEmpty) ...[
            SizedBox(height: ds.spacing.md),
            _buildFilters(ds, isMobile),
          ],
        ],
      ),
    );
  }

  Widget _buildTitleRow(TrTheme ds, int totalCount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            children: [
              if (widget.headerLeading != null) ...[
                widget.headerLeading!,
                SizedBox(width: ds.spacing.sm),
              ],
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.itemCount != null)
                    Text(
                      '${widget.itemCount} registros',
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildKpis(TrTheme ds, bool isMobile) {
    if (isMobile) {
      return Column(
        children: widget.kpis!
            .map(
              (kpi) => Padding(
                padding: EdgeInsets.only(bottom: ds.spacing.sm),
                child: kpi,
              ),
            )
            .toList(),
      );
    }

    return TrLayoutGrid(
      minColumnWidth: 160,
      children: widget.kpis!,
    );
  }

  Widget _buildFilters(TrTheme ds, bool isMobile) {
    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: widget.filters!
            .map(
              (filter) => Padding(
                padding: EdgeInsets.only(bottom: ds.spacing.sm),
                child: filter,
              ),
            )
            .toList(),
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widget.filters!
          .map(
            (filter) => Padding(
              padding: EdgeInsets.only(right: ds.spacing.md),
              child: filter,
            ),
          )
          .toList(),
    );
  }

  Widget _buildContent(
    TrTheme ds,
    List<T> items,
    bool isLoading,
    bool isMobile,
  ) {
    if (isLoading && items.isEmpty) {
      return _buildLoadingSkeleton(ds, isMobile);
    }

    if (items.isEmpty) {
      return _buildEmptyState(ds);
    }

    if (isMobile && widget.mobileItemBuilder != null) {
      return ListView.separated(
        padding: EdgeInsets.all(ds.spacing.md),
        itemCount: items.length,
        separatorBuilder: (context, index) => SizedBox(height: ds.spacing.sm),
        itemBuilder: (context, index) {
          return widget.mobileItemBuilder!(items[index], ds);
        },
      );
    }

    if (widget.itemBuilder != null) {
      return ListView.separated(
        padding: EdgeInsets.all(ds.spacing.md),
        itemCount: items.length,
        separatorBuilder: (context, index) => SizedBox(height: ds.spacing.sm),
        itemBuilder: (context, index) {
          return widget.itemBuilder!(items[index], ds);
        },
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildLoadingSkeleton(TrTheme ds, bool isMobile) {
    return Padding(
      padding: EdgeInsets.all(ds.spacing.md),
      child: Column(
        children: List.generate(
          isMobile ? 5 : 8,
          (index) => Padding(
            padding: EdgeInsets.only(bottom: ds.spacing.sm),
            child: TrCard(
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(TrTheme ds) {
    return TrEmptyState(
      icon: widget.emptyIcon ?? TrIcons.list,
      title: widget.emptyTitle ?? 'Nenhum item encontrado',
      description:
          widget.emptyDescription ??
          'Tente ajustar os filtros ou adicione novos itens.',
    );
  }

  Widget _buildPagination(TrTheme ds) {
    final pagination = widget.pagination!;
    return Container(
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        border: Border(
          top: BorderSide(color: ds.colors.outlineVariant),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TrButton(
            label: 'Anterior',
            variant: TrButtonVariant.secondary,
            onPressed: pagination.currentPage > 1
                ? () => widget.onPageChanged?.call(pagination.currentPage - 1)
                : null,
          ),
          SizedBox(width: ds.spacing.md),
          Text(
            'Página ${pagination.currentPage} de ${pagination.totalPages}',
            style: ds.typography.bodyMedium,
          ),
          SizedBox(width: ds.spacing.md),
          TrButton(
            label: 'Próxima',
            variant: TrButtonVariant.secondary,
            onPressed: pagination.currentPage < pagination.totalPages
                ? () => widget.onPageChanged?.call(pagination.currentPage + 1)
                : null,
          ),
        ],
      ),
    );
  }
}

/// Estado de paginação para TrListPageTemplate.
class TrListPaginationState {
  const TrListPaginationState({
    required this.currentPage,
    required this.totalPages,
    this.totalItems,
    this.pageSize,
  });

  final int currentPage;
  final int totalPages;
  final int? totalItems;
  final int? pageSize;

  int get offset => (currentPage - 1) * (pageSize ?? 10);
  bool get hasNextPage => currentPage < totalPages;
  bool get hasPreviousPage => currentPage > 1;
}
