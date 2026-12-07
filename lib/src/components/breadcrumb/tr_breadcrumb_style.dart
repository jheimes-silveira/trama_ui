import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Estilização visual para [TrBreadcrumb].
@immutable
final class TrBreadcrumbStyle {
  /// Cria um [TrBreadcrumbStyle].
  const TrBreadcrumbStyle({
    required this.itemTextStyle,
    required this.currentItemTextStyle,
    required this.separatorColor,
    required this.hoverBackgroundColor,
    required this.itemPadding,
    required this.separatorSpacing,
    required this.separatorSize,
    required this.borderRadius,
  });

  /// Deriva a estilização padrão a partir de [theme].
  factory TrBreadcrumbStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrBreadcrumbStyle(
      itemTextStyle: theme.typography.bodySmall.copyWith(
        color: colors.onSurfaceVariant,
      ),
      currentItemTextStyle: theme.typography.bodySmall.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      separatorColor: colors.onSurfaceVariant.withValues(alpha: 0.7),
      hoverBackgroundColor: colors.surfaceVariant,
      itemPadding: EdgeInsets.symmetric(
        horizontal: theme.spacing.xs,
        vertical: theme.spacing.xxs,
      ),
      separatorSpacing: theme.spacing.xxs,
      separatorSize: 14,
      borderRadius: theme.borderRadius.sm,
    );
  }

  final TextStyle itemTextStyle;
  final TextStyle currentItemTextStyle;
  final Color separatorColor;
  final Color hoverBackgroundColor;
  final EdgeInsetsGeometry itemPadding;
  final double separatorSpacing;
  final double separatorSize;
  final BorderRadiusGeometry borderRadius;

  /// Retorna uma cópia com propriedades seletivamente sobrescritas.
  TrBreadcrumbStyle copyWith({
    TextStyle? itemTextStyle,
    TextStyle? currentItemTextStyle,
    Color? separatorColor,
    Color? hoverBackgroundColor,
    EdgeInsetsGeometry? itemPadding,
    double? separatorSpacing,
    double? separatorSize,
    BorderRadiusGeometry? borderRadius,
  }) {
    return TrBreadcrumbStyle(
      itemTextStyle: itemTextStyle ?? this.itemTextStyle,
      currentItemTextStyle: currentItemTextStyle ?? this.currentItemTextStyle,
      separatorColor: separatorColor ?? this.separatorColor,
      hoverBackgroundColor: hoverBackgroundColor ?? this.hoverBackgroundColor,
      itemPadding: itemPadding ?? this.itemPadding,
      separatorSpacing: separatorSpacing ?? this.separatorSpacing,
      separatorSize: separatorSize ?? this.separatorSize,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  /// Interpola linearmente entre dois [TrBreadcrumbStyle]s.
  static TrBreadcrumbStyle lerp(
    TrBreadcrumbStyle a,
    TrBreadcrumbStyle b,
    double t,
  ) {
    return TrBreadcrumbStyle(
      itemTextStyle:
          TextStyle.lerp(a.itemTextStyle, b.itemTextStyle, t) ??
          a.itemTextStyle,
      currentItemTextStyle:
          TextStyle.lerp(a.currentItemTextStyle, b.currentItemTextStyle, t) ??
          a.currentItemTextStyle,
      separatorColor:
          Color.lerp(a.separatorColor, b.separatorColor, t) ?? a.separatorColor,
      hoverBackgroundColor:
          Color.lerp(a.hoverBackgroundColor, b.hoverBackgroundColor, t) ??
          a.hoverBackgroundColor,
      itemPadding:
          EdgeInsetsGeometry.lerp(a.itemPadding, b.itemPadding, t) ??
          a.itemPadding,
      separatorSpacing:
          lerpDouble(a.separatorSpacing, b.separatorSpacing, t) ??
          a.separatorSpacing,
      separatorSize:
          lerpDouble(a.separatorSize, b.separatorSize, t) ?? a.separatorSize,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TrBreadcrumbStyle &&
        other.itemTextStyle == itemTextStyle &&
        other.currentItemTextStyle == currentItemTextStyle &&
        other.separatorColor == separatorColor &&
        other.hoverBackgroundColor == hoverBackgroundColor &&
        other.itemPadding == itemPadding &&
        other.separatorSpacing == separatorSpacing &&
        other.separatorSize == separatorSize &&
        other.borderRadius == borderRadius;
  }

  @override
  int get hashCode => Object.hash(
    itemTextStyle,
    currentItemTextStyle,
    separatorColor,
    hoverBackgroundColor,
    itemPadding,
    separatorSpacing,
    separatorSize,
    borderRadius,
  );
}
