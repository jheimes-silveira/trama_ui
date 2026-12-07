import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

/// Célula de cabeçalho para tabelas de dados.
///
/// Usada em tabelas que exibem listas de dados, fornecendo
/// estilização consistente e opções de alinhamento.
class TrDataTableHeaderCell extends StatelessWidget {
  const TrDataTableHeaderCell({
    required this.title,
    super.key,
    this.flex = 1,
    this.align = TextAlign.left,
    this.sortable = false,
    this.onSort,
    this.sortAscending,
  });

  /// Texto do cabeçalho.
  final String title;

  /// Flex do expanded que contém a célula.
  final int flex;

  /// Alinhamento do texto.
  final TextAlign align;

  /// Se a coluna é ordenável.
  final bool sortable;

  /// Callback chamado quando o usuário clica para ordenar.
  final VoidCallback? onSort;

  /// Direção atual da ordenação (true = ascendente).
  final bool? sortAscending;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            title,
            style: ds.typography.labelMedium.copyWith(
              fontWeight: FontWeight.bold,
              color: ds.colors.onSurfaceVariant,
            ),
            textAlign: align,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (sortable) ...[
          const SizedBox(width: 4),
          _SortIndicator(
            ascending: sortAscending,
            ds: ds,
          ),
        ],
      ],
    );

    return Expanded(
      flex: flex,
      child: sortable
          ? InkWell(
              onTap: onSort,
              borderRadius: ds.borderRadius.xs,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ds.spacing.xxs,
                  vertical: ds.spacing.xxs,
                ),
                child: content,
              ),
            )
          : content,
    );
  }
}

class _SortIndicator extends StatelessWidget {
  const _SortIndicator({
    required this.ascending,
    required this.ds,
  });

  final bool? ascending;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    final isSorted = ascending != null;

    return SizedBox(
      width: 16,
      height: 16,
      child: ascending ?? false
          ? Icon(
              Icons.arrow_upward,
              size: 14,
              color: isSorted
                  ? ds.colors.primary
                  : ds.colors.onSurfaceVariant.withValues(alpha: 0.5),
            )
          : ascending == false
          ? Icon(
              Icons.arrow_downward,
              size: 14,
              color: isSorted
                  ? ds.colors.primary
                  : ds.colors.onSurfaceVariant.withValues(alpha: 0.5),
            )
          : Icon(
              Icons.unfold_more,
              size: 14,
              color: ds.colors.onSurfaceVariant.withValues(alpha: 0.5),
            ),
    );
  }
}
