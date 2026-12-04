import 'package:trama_ui/src/components/pagination/pagination_state.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

enum TrPaginationVariant {
  /// Barra completa com todos os controles.
  paginationDefault,

  /// Minimalista para uso em cards/mobile.
  compact,

  /// Apenas números de página (sem first/last).
  simple,
}

/// Widget de paginação visual para navegação por páginas.
///
/// Usa [CSPaginationState] para controle de estado e suporta navegação
/// por página com botões « ‹ 1 2 3 ... › ».
///
/// Exemplo de uso:
/// ```dart
/// TrPagination(
///   state: store.paginationState,
///   onPageChanged: store.setPage,
///   onPageSizeChanged: store.setPageSize,
///   showPageSizeSelector: true,
///   pageSizeOptions: const [10, 25, 50, 100],
///   showResultsInfo: true,
///   variant: TrPaginationVariant.default,
/// )
/// ```
class TrPagination extends StatelessWidget {
  const TrPagination({
    required this.state,
    required this.onPageChanged,
    super.key,
    this.onPageSizeChanged,
    this.showPageSizeSelector = true,
    this.pageSizeOptions = const [10, 25, 50, 100],
    this.showResultsInfo = true,
    this.variant = TrPaginationVariant.paginationDefault,
  });

  /// Estado atual de paginação.
  final CSPaginationState state;

  /// Callback quando o usuário muda de página.
  final ValueChanged<int> onPageChanged;

  /// Callback quando o usuário muda o page size.
  final ValueChanged<int>? onPageSizeChanged;

  /// Mostra seletor de quantidade por página.
  final bool showPageSizeSelector;

  /// Opções de page size.
  final List<int> pageSizeOptions;

  /// Mostra info de resultados.
  final bool showResultsInfo;

  /// Variante visual.
  final TrPaginationVariant variant;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    switch (variant) {
      case TrPaginationVariant.paginationDefault:
        return _buildDefaultLayout(ds);
      case TrPaginationVariant.compact:
        return _buildCompactLayout(ds);
      case TrPaginationVariant.simple:
        return _buildSimpleLayout(ds);
    }
  }

  Widget _buildDefaultLayout(TrTheme ds) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.sm,
      ),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        border: Border(top: BorderSide(color: ds.colors.outline)),
      ),
      child: Row(
        children: [
          if (showResultsInfo) ...[
            Expanded(
              child: Text(
                state.rangeDescription,
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ),
          ] else
            const Spacer(),
          if (showPageSizeSelector && onPageSizeChanged != null) ...[
            _buildPageSizeSelector(ds),
            SizedBox(width: ds.spacing.lg),
          ],
          _buildNavigationBar(ds),
        ],
      ),
    );
  }

  Widget _buildCompactLayout(TrTheme ds) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.sm,
        vertical: ds.spacing.xs,
      ),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        border: Border(top: BorderSide(color: ds.colors.outline)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            state.rangeDescription,
            style: ds.typography.labelSmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          if (showPageSizeSelector && onPageSizeChanged != null) ...[
            SizedBox(width: ds.spacing.sm),
            _buildPageSizeSelector(ds),
          ],
          SizedBox(width: ds.spacing.sm),
          _buildCompactNavigation(ds),
        ],
      ),
    );
  }

  Widget _buildSimpleLayout(TrTheme ds) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.sm,
      ),
      child: _buildPageNumbers(ds),
    );
  }

  Widget _buildPageSizeSelector(TrTheme ds) {
    final options = pageSizeOptions.contains(state.pageSize)
        ? pageSizeOptions
        : (List<int>.from(pageSizeOptions)
            ..add(state.pageSize)
            ..sort());

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Por página:',
          style: ds.typography.labelSmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(width: ds.spacing.xs),
        SizedBox(
          width: 60,
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              value: state.pageSize,
              isDense: true,
              items: options.map((size) {
                return DropdownMenuItem<int>(
                  value: size,
                  child: Text(
                    size.toString(),
                    style: ds.typography.bodySmall,
                  ),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null && onPageSizeChanged != null) {
                  onPageSizeChanged!(value);
                }
              },
              style: ds.typography.bodySmall,
              dropdownColor: ds.colors.surface,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNavigationBar(TrTheme ds) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _PageNavButton(
          icon: TrIcons.firstPage.icon,
          onPressed: state.hasPrevious ? () => onPageChanged(1) : null,
          tooltip: 'Primeira página',
          ds: ds,
        ),
        _PageNavButton(
          icon: TrIcons.chevronLeft.icon,
          onPressed: state.hasPrevious
              ? () => onPageChanged(state.page - 1)
              : null,
          tooltip: 'Página anterior',
          ds: ds,
        ),
        SizedBox(width: ds.spacing.xs),
        _buildPageNumbers(ds),
        SizedBox(width: ds.spacing.xs),
        _PageNavButton(
          icon: TrIcons.chevronRight.icon,
          onPressed: state.hasNext ? () => onPageChanged(state.page + 1) : null,
          tooltip: 'Próxima página',
          ds: ds,
        ),
        _PageNavButton(
          icon: TrIcons.lastPage.icon,
          onPressed: state.hasNext && state.totalPages != null
              ? () => onPageChanged(state.totalPages!)
              : null,
          tooltip: 'Última página',
          ds: ds,
        ),
      ],
    );
  }

  Widget _buildCompactNavigation(TrTheme ds) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _PageNavButton(
          icon: TrIcons.firstPage.icon,
          onPressed: state.hasPrevious ? () => onPageChanged(1) : null,
          tooltip: 'Primeira página',
          ds: ds,
          compact: true,
        ),
        _buildPageNumbers(ds, compact: true),
        _PageNavButton(
          icon: TrIcons.lastPage.icon,
          onPressed: state.hasNext && state.totalPages != null
              ? () => onPageChanged(state.totalPages!)
              : null,
          tooltip: 'Última página',
          ds: ds,
          compact: true,
        ),
      ],
    );
  }

  Widget _buildPageNumbers(TrTheme ds, {bool compact = false}) {
    final pages = state.visiblePages;
    final buttonSize = compact ? 28.0 : 32.0;
    final fontSize = compact
        ? ds.typography.labelSmall
        : ds.typography.bodySmall;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: pages.map((page) {
        if (page < 0) {
          return SizedBox(
            width: buttonSize,
            child: Center(
              child: Text(
                '...',
                style: fontSize.copyWith(color: ds.colors.onSurfaceVariant),
              ),
            ),
          );
        }

        final isCurrentPage = page == state.page;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1),
          child: Material(
            color: isCurrentPage ? ds.colors.primary : Colors.transparent,
            borderRadius: ds.borderRadius.sm,
            child: InkWell(
              onTap: () => onPageChanged(page),
              borderRadius: ds.borderRadius.sm,
              child: Container(
                width: buttonSize,
                height: buttonSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: ds.borderRadius.sm,
                  border: Border.all(
                    color: isCurrentPage
                        ? ds.colors.primary
                        : ds.colors.outline,
                  ),
                ),
                child: Text(
                  page.toString(),
                  style: fontSize.copyWith(
                    color: isCurrentPage
                        ? ds.colors.onPrimary
                        : ds.colors.onSurface,
                    fontWeight: isCurrentPage
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _PageNavButton extends StatelessWidget {
  const _PageNavButton({
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    required this.ds,
    this.compact = false,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String tooltip;
  final TrTheme ds;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final isDisabled = onPressed == null;
    final buttonSize = compact ? 28.0 : 32.0;

    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: ds.borderRadius.sm,
          child: Container(
            width: buttonSize,
            height: buttonSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: ds.borderRadius.sm,
              border: Border.all(
                color: isDisabled
                    ? ds.colors.surfaceVariant
                    : ds.colors.outline,
              ),
            ),
            child: Icon(
              icon,
              size: compact ? 14 : 18,
              color: isDisabled
                  ? ds.colors.onSurfaceVariant
                  : ds.colors.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
