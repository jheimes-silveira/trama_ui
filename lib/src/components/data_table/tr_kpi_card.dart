import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

/// Card de KPI (Key Performance Indicator) para dashboards.
///
/// Exibe um valor numérico com título, subtítulo e cor de destaque.
/// Usado em painéis de resumo para métricas importantes.
class TrKpiCard extends StatelessWidget {
  const TrKpiCard({
    required this.title,
    required this.value,
    super.key,
    this.subtitle,
    this.color,
    this.icon,
    this.trend,
    this.onTap,
    this.leftBorderAccent = true,
  });

  /// Título descritivo do KPI.
  final String title;

  /// Valor principal a ser exibido (pode ser string ou número).
  final String value;

  /// Subtítulo descritivo.
  final String? subtitle;

  /// Cor de destaque para a borda lateral e valor.
  final Color? color;

  /// Ícone opcional no topo do card.
  final IconData? icon;

  /// Tendência percentual (ex: "+12%", "-5%").
  final String? trend;

  /// Callback opcional ao tocar no card.
  final VoidCallback? onTap;

  /// Quando true, exibe borda lateral colorida (padrão: true).
  final bool leftBorderAccent;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final effectiveColor = color ?? ds.colors.primary;

    return Container(
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.sm,
        border: leftBorderAccent
            ? Border(
                left: BorderSide(color: effectiveColor, width: 4),
              )
            : null,
        boxShadow: [
          BoxShadow(
            color: ds.colors.scrim.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: ds.borderRadius.sm,
          child: Padding(
            padding: EdgeInsets.all(ds.spacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    if (icon != null) ...[
                      Icon(
                        icon,
                        size: 16,
                        color: effectiveColor,
                      ),
                      SizedBox(width: ds.spacing.xs),
                    ],
                    Expanded(
                      child: Text(
                        title,
                        style: ds.typography.labelMedium.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (trend != null) _buildTrend(trend!, effectiveColor, ds),
                  ],
                ),
                SizedBox(height: ds.spacing.xs),
                Text(
                  value,
                  style: ds.typography.headlineMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: effectiveColor,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: ds.typography.labelSmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTrend(String trend, Color color, TrTheme ds) {
    final isPositive = !trend.startsWith('-');
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.xs,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: (isPositive ? ds.colors.success : ds.colors.error).withValues(
          alpha: 0.15,
        ),
        borderRadius: ds.borderRadius.xs,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isPositive ? Icons.trending_up : Icons.trending_down,
            size: 12,
            color: isPositive ? ds.colors.success : ds.colors.error,
          ),
          const SizedBox(width: 2),
          Text(
            trend,
            style: ds.typography.labelSmall.copyWith(
              color: isPositive ? ds.colors.success : ds.colors.error,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
