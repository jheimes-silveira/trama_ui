import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Estilo visual para [TrPagination].
@immutable
final class TrPaginationStyle {
  /// Cria um [TrPaginationStyle].
  const TrPaginationStyle({
    required this.activeBackgroundColor,
    required this.inactiveBackgroundColor,
    required this.borderColor,
    required this.activeBorderColor,
    required this.activeTextStyle,
    required this.inactiveTextStyle,
    required this.disabledTextStyle,
    required this.itemPadding,
    required this.itemSpacing,
    required this.minItemSize,
    required this.borderRadius,
  });

  /// Deriva o estilo padrão a partir de [theme].
  factory TrPaginationStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrPaginationStyle(
      activeBackgroundColor: colors.primary,
      inactiveBackgroundColor: colors.surface,
      borderColor: colors.outline,
      activeBorderColor: colors.primary,
      activeTextStyle: theme.typography.labelMedium.copyWith(
        color: colors.onPrimary,
        fontWeight: FontWeight.w600,
      ),
      inactiveTextStyle: theme.typography.labelMedium.copyWith(
        color: colors.onSurface,
      ),
      disabledTextStyle: theme.typography.labelMedium.copyWith(
        color: colors.disabled,
      ),
      itemPadding: EdgeInsets.symmetric(
        horizontal: theme.spacing.sm,
        vertical: theme.spacing.xs,
      ),
      itemSpacing: theme.spacing.xs,
      minItemSize: 36,
      borderRadius: theme.borderRadius.sm,
    );
  }

  final Color activeBackgroundColor;
  final Color inactiveBackgroundColor;
  final Color borderColor;
  final Color activeBorderColor;
  final TextStyle activeTextStyle;
  final TextStyle inactiveTextStyle;
  final TextStyle disabledTextStyle;
  final EdgeInsetsGeometry itemPadding;
  final double itemSpacing;
  final double minItemSize;
  final BorderRadiusGeometry borderRadius;

  /// Retorna uma cópia com propriedades substituídas seletivamente.
  TrPaginationStyle copyWith({
    Color? activeBackgroundColor,
    Color? inactiveBackgroundColor,
    Color? borderColor,
    Color? activeBorderColor,
    TextStyle? activeTextStyle,
    TextStyle? inactiveTextStyle,
    TextStyle? disabledTextStyle,
    EdgeInsetsGeometry? itemPadding,
    double? itemSpacing,
    double? minItemSize,
    BorderRadiusGeometry? borderRadius,
  }) {
    return TrPaginationStyle(
      activeBackgroundColor:
          activeBackgroundColor ?? this.activeBackgroundColor,
      inactiveBackgroundColor:
          inactiveBackgroundColor ?? this.inactiveBackgroundColor,
      borderColor: borderColor ?? this.borderColor,
      activeBorderColor: activeBorderColor ?? this.activeBorderColor,
      activeTextStyle: activeTextStyle ?? this.activeTextStyle,
      inactiveTextStyle: inactiveTextStyle ?? this.inactiveTextStyle,
      disabledTextStyle: disabledTextStyle ?? this.disabledTextStyle,
      itemPadding: itemPadding ?? this.itemPadding,
      itemSpacing: itemSpacing ?? this.itemSpacing,
      minItemSize: minItemSize ?? this.minItemSize,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  /// Interpola linearmente entre dois [TrPaginationStyle].
  static TrPaginationStyle lerp(
    TrPaginationStyle a,
    TrPaginationStyle b,
    double t,
  ) {
    return TrPaginationStyle(
      activeBackgroundColor:
          Color.lerp(a.activeBackgroundColor, b.activeBackgroundColor, t) ??
          a.activeBackgroundColor,
      inactiveBackgroundColor:
          Color.lerp(a.inactiveBackgroundColor, b.inactiveBackgroundColor, t) ??
          a.inactiveBackgroundColor,
      borderColor: Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      activeBorderColor:
          Color.lerp(a.activeBorderColor, b.activeBorderColor, t) ??
          a.activeBorderColor,
      activeTextStyle:
          TextStyle.lerp(a.activeTextStyle, b.activeTextStyle, t) ??
          a.activeTextStyle,
      inactiveTextStyle:
          TextStyle.lerp(a.inactiveTextStyle, b.inactiveTextStyle, t) ??
          a.inactiveTextStyle,
      disabledTextStyle:
          TextStyle.lerp(a.disabledTextStyle, b.disabledTextStyle, t) ??
          a.disabledTextStyle,
      itemPadding:
          EdgeInsetsGeometry.lerp(a.itemPadding, b.itemPadding, t) ??
          a.itemPadding,
      itemSpacing: lerpDouble(a.itemSpacing, b.itemSpacing, t) ?? a.itemSpacing,
      minItemSize: lerpDouble(a.minItemSize, b.minItemSize, t) ?? a.minItemSize,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TrPaginationStyle &&
        other.activeBackgroundColor == activeBackgroundColor &&
        other.inactiveBackgroundColor == inactiveBackgroundColor &&
        other.borderColor == borderColor &&
        other.activeBorderColor == activeBorderColor &&
        other.activeTextStyle == activeTextStyle &&
        other.inactiveTextStyle == inactiveTextStyle &&
        other.disabledTextStyle == disabledTextStyle &&
        other.itemPadding == itemPadding &&
        other.itemSpacing == itemSpacing &&
        other.minItemSize == minItemSize &&
        other.borderRadius == borderRadius;
  }

  @override
  int get hashCode => Object.hash(
    activeBackgroundColor,
    inactiveBackgroundColor,
    borderColor,
    activeBorderColor,
    activeTextStyle,
    inactiveTextStyle,
    disabledTextStyle,
    itemPadding,
    itemSpacing,
    minItemSize,
    borderRadius,
  );
}
