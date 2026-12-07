import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Estilização visual para [TrSidebar].
@immutable
final class TrSidebarStyle {
  /// Cria um [TrSidebarStyle].
  const TrSidebarStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.itemSelectedBackgroundColor,
    required this.itemTextStyle,
    required this.itemSelectedTextStyle,
    required this.groupLabelStyle,
    required this.iconColor,
    required this.selectedIconColor,
    required this.expandedWidth,
    required this.collapsedWidth,
    required this.padding,
    required this.itemPadding,
    required this.borderRadius,
  });

  /// Deriva a estilização padrão a partir de [theme].
  factory TrSidebarStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrSidebarStyle(
      backgroundColor: colors.surface,
      borderColor: colors.outlineVariant,
      itemSelectedBackgroundColor: colors.primary.withValues(alpha: 0.12),
      itemTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.onSurface,
      ),
      itemSelectedTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.primary,
        fontWeight: FontWeight.w600,
      ),
      groupLabelStyle: theme.typography.labelSmall.copyWith(
        color: colors.onSurfaceVariant,
        fontWeight: FontWeight.w600,
      ),
      iconColor: colors.onSurfaceVariant,
      selectedIconColor: colors.primary,
      expandedWidth: 260,
      collapsedWidth: 72,
      padding: EdgeInsets.all(theme.spacing.sm),
      itemPadding: EdgeInsets.symmetric(
        horizontal: theme.spacing.sm,
        vertical: theme.spacing.xs,
      ),
      borderRadius: theme.borderRadius.sm,
    );
  }

  final Color backgroundColor;
  final Color borderColor;
  final Color itemSelectedBackgroundColor;
  final TextStyle itemTextStyle;
  final TextStyle itemSelectedTextStyle;
  final TextStyle groupLabelStyle;
  final Color iconColor;
  final Color selectedIconColor;
  final double expandedWidth;
  final double collapsedWidth;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry itemPadding;
  final BorderRadiusGeometry borderRadius;

  /// Retorna uma cópia com propriedades seletivamente substituídas.
  TrSidebarStyle copyWith({
    Color? backgroundColor,
    Color? borderColor,
    Color? itemSelectedBackgroundColor,
    TextStyle? itemTextStyle,
    TextStyle? itemSelectedTextStyle,
    TextStyle? groupLabelStyle,
    Color? iconColor,
    Color? selectedIconColor,
    double? expandedWidth,
    double? collapsedWidth,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? itemPadding,
    BorderRadiusGeometry? borderRadius,
  }) {
    return TrSidebarStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      itemSelectedBackgroundColor:
          itemSelectedBackgroundColor ?? this.itemSelectedBackgroundColor,
      itemTextStyle: itemTextStyle ?? this.itemTextStyle,
      itemSelectedTextStyle:
          itemSelectedTextStyle ?? this.itemSelectedTextStyle,
      groupLabelStyle: groupLabelStyle ?? this.groupLabelStyle,
      iconColor: iconColor ?? this.iconColor,
      selectedIconColor: selectedIconColor ?? this.selectedIconColor,
      expandedWidth: expandedWidth ?? this.expandedWidth,
      collapsedWidth: collapsedWidth ?? this.collapsedWidth,
      padding: padding ?? this.padding,
      itemPadding: itemPadding ?? this.itemPadding,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  /// Interpola linearmente entre dois [TrSidebarStyle]s.
  static TrSidebarStyle lerp(TrSidebarStyle a, TrSidebarStyle b, double t) {
    return TrSidebarStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      borderColor: Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      itemSelectedBackgroundColor:
          Color.lerp(
            a.itemSelectedBackgroundColor,
            b.itemSelectedBackgroundColor,
            t,
          ) ??
          a.itemSelectedBackgroundColor,
      itemTextStyle:
          TextStyle.lerp(a.itemTextStyle, b.itemTextStyle, t) ??
          a.itemTextStyle,
      itemSelectedTextStyle:
          TextStyle.lerp(a.itemSelectedTextStyle, b.itemSelectedTextStyle, t) ??
          a.itemSelectedTextStyle,
      groupLabelStyle:
          TextStyle.lerp(a.groupLabelStyle, b.groupLabelStyle, t) ??
          a.groupLabelStyle,
      iconColor: Color.lerp(a.iconColor, b.iconColor, t) ?? a.iconColor,
      selectedIconColor:
          Color.lerp(a.selectedIconColor, b.selectedIconColor, t) ??
          a.selectedIconColor,
      expandedWidth:
          lerpDouble(a.expandedWidth, b.expandedWidth, t) ?? a.expandedWidth,
      collapsedWidth:
          lerpDouble(a.collapsedWidth, b.collapsedWidth, t) ?? a.collapsedWidth,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      itemPadding:
          EdgeInsetsGeometry.lerp(a.itemPadding, b.itemPadding, t) ??
          a.itemPadding,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TrSidebarStyle &&
        other.backgroundColor == backgroundColor &&
        other.borderColor == borderColor &&
        other.itemSelectedBackgroundColor == itemSelectedBackgroundColor &&
        other.itemTextStyle == itemTextStyle &&
        other.itemSelectedTextStyle == itemSelectedTextStyle &&
        other.groupLabelStyle == groupLabelStyle &&
        other.iconColor == iconColor &&
        other.selectedIconColor == selectedIconColor &&
        other.expandedWidth == expandedWidth &&
        other.collapsedWidth == collapsedWidth &&
        other.padding == padding &&
        other.itemPadding == itemPadding &&
        other.borderRadius == borderRadius;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderColor,
    itemSelectedBackgroundColor,
    itemTextStyle,
    itemSelectedTextStyle,
    groupLabelStyle,
    iconColor,
    selectedIconColor,
    expandedWidth,
    collapsedWidth,
    padding,
    itemPadding,
    borderRadius,
  );
}
