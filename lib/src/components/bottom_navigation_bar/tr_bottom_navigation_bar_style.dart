import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Estilização visual para [TrBottomNavigationBar].
@immutable
final class TrBottomNavigationBarStyle {
  /// Cria um [TrBottomNavigationBarStyle].
  const TrBottomNavigationBarStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.selectedIconColor,
    required this.unselectedIconColor,
    required this.selectedLabelStyle,
    required this.unselectedLabelStyle,
    required this.selectedIndicatorColor,
    required this.padding,
    required this.itemPadding,
    required this.iconSize,
    required this.itemSpacing,
    required this.minHeight,
    required this.borderRadius,
  });

  /// Deriva a estilização padrão a partir de [theme].
  factory TrBottomNavigationBarStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrBottomNavigationBarStyle(
      backgroundColor: colors.surface,
      borderColor: colors.outlineVariant,
      selectedIconColor: colors.primary,
      unselectedIconColor: colors.onSurfaceVariant,
      selectedLabelStyle: theme.typography.labelSmall.copyWith(
        color: colors.primary,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: theme.typography.labelSmall.copyWith(
        color: colors.onSurfaceVariant,
      ),
      selectedIndicatorColor: colors.primary.withValues(alpha: 0.12),
      padding: EdgeInsets.symmetric(
        horizontal: theme.spacing.sm,
        vertical: theme.spacing.xs,
      ),
      itemPadding: EdgeInsets.symmetric(
        horizontal: theme.spacing.sm,
        vertical: theme.spacing.xxs,
      ),
      iconSize: 22,
      itemSpacing: theme.spacing.xxs,
      minHeight: 60,
      borderRadius: theme.borderRadius.md,
    );
  }

  final Color backgroundColor;
  final Color borderColor;
  final Color selectedIconColor;
  final Color unselectedIconColor;
  final TextStyle selectedLabelStyle;
  final TextStyle unselectedLabelStyle;
  final Color selectedIndicatorColor;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry itemPadding;
  final double iconSize;
  final double itemSpacing;
  final double minHeight;
  final BorderRadiusGeometry borderRadius;

  /// Retorna uma cópia com propriedades seletivamente sobrescritas.
  TrBottomNavigationBarStyle copyWith({
    Color? backgroundColor,
    Color? borderColor,
    Color? selectedIconColor,
    Color? unselectedIconColor,
    TextStyle? selectedLabelStyle,
    TextStyle? unselectedLabelStyle,
    Color? selectedIndicatorColor,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? itemPadding,
    double? iconSize,
    double? itemSpacing,
    double? minHeight,
    BorderRadiusGeometry? borderRadius,
  }) {
    return TrBottomNavigationBarStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      selectedIconColor: selectedIconColor ?? this.selectedIconColor,
      unselectedIconColor: unselectedIconColor ?? this.unselectedIconColor,
      selectedLabelStyle: selectedLabelStyle ?? this.selectedLabelStyle,
      unselectedLabelStyle: unselectedLabelStyle ?? this.unselectedLabelStyle,
      selectedIndicatorColor:
          selectedIndicatorColor ?? this.selectedIndicatorColor,
      padding: padding ?? this.padding,
      itemPadding: itemPadding ?? this.itemPadding,
      iconSize: iconSize ?? this.iconSize,
      itemSpacing: itemSpacing ?? this.itemSpacing,
      minHeight: minHeight ?? this.minHeight,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  /// Interpola linearmente entre dois [TrBottomNavigationBarStyle]s.
  static TrBottomNavigationBarStyle lerp(
    TrBottomNavigationBarStyle a,
    TrBottomNavigationBarStyle b,
    double t,
  ) {
    return TrBottomNavigationBarStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      borderColor: Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      selectedIconColor:
          Color.lerp(a.selectedIconColor, b.selectedIconColor, t) ??
          a.selectedIconColor,
      unselectedIconColor:
          Color.lerp(a.unselectedIconColor, b.unselectedIconColor, t) ??
          a.unselectedIconColor,
      selectedLabelStyle:
          TextStyle.lerp(a.selectedLabelStyle, b.selectedLabelStyle, t) ??
          a.selectedLabelStyle,
      unselectedLabelStyle:
          TextStyle.lerp(a.unselectedLabelStyle, b.unselectedLabelStyle, t) ??
          a.unselectedLabelStyle,
      selectedIndicatorColor:
          Color.lerp(a.selectedIndicatorColor, b.selectedIndicatorColor, t) ??
          a.selectedIndicatorColor,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      itemPadding:
          EdgeInsetsGeometry.lerp(a.itemPadding, b.itemPadding, t) ??
          a.itemPadding,
      iconSize: lerpDouble(a.iconSize, b.iconSize, t) ?? a.iconSize,
      itemSpacing: lerpDouble(a.itemSpacing, b.itemSpacing, t) ?? a.itemSpacing,
      minHeight: lerpDouble(a.minHeight, b.minHeight, t) ?? a.minHeight,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TrBottomNavigationBarStyle &&
        other.backgroundColor == backgroundColor &&
        other.borderColor == borderColor &&
        other.selectedIconColor == selectedIconColor &&
        other.unselectedIconColor == unselectedIconColor &&
        other.selectedLabelStyle == selectedLabelStyle &&
        other.unselectedLabelStyle == unselectedLabelStyle &&
        other.selectedIndicatorColor == selectedIndicatorColor &&
        other.padding == padding &&
        other.itemPadding == itemPadding &&
        other.iconSize == iconSize &&
        other.itemSpacing == itemSpacing &&
        other.minHeight == minHeight &&
        other.borderRadius == borderRadius;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderColor,
    selectedIconColor,
    unselectedIconColor,
    selectedLabelStyle,
    unselectedLabelStyle,
    selectedIndicatorColor,
    padding,
    itemPadding,
    iconSize,
    itemSpacing,
    minHeight,
    borderRadius,
  );
}
