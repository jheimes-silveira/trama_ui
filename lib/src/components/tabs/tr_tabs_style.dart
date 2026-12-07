import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Estilização visual para [TrTabs].
@immutable
final class TrTabsStyle {
  /// Cria um [TrTabsStyle].
  const TrTabsStyle({
    required this.tabBarBackgroundColor,
    required this.indicatorColor,
    required this.selectedLabelStyle,
    required this.unselectedLabelStyle,
    required this.disabledLabelStyle,
    required this.tabPadding,
    required this.tabBarPadding,
    required this.contentSpacing,
    required this.borderRadius,
    required this.indicatorBorderRadius,
    required this.indicatorDuration,
  });

  /// Deriva a estilização padrão a partir de [theme].
  factory TrTabsStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrTabsStyle(
      tabBarBackgroundColor: colors.surfaceVariant,
      indicatorColor: colors.surface,
      selectedLabelStyle: theme.typography.labelMedium.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: theme.typography.labelMedium.copyWith(
        color: colors.onSurfaceVariant,
      ),
      disabledLabelStyle: theme.typography.labelMedium.copyWith(
        color: colors.disabled,
      ),
      tabPadding: EdgeInsets.symmetric(
        horizontal: theme.spacing.md,
        vertical: theme.spacing.xs,
      ),
      tabBarPadding: EdgeInsets.all(theme.spacing.xxs),
      contentSpacing: theme.spacing.md,
      borderRadius: theme.borderRadius.md,
      indicatorBorderRadius: theme.borderRadius.sm,
      indicatorDuration: const Duration(milliseconds: 180),
    );
  }

  final Color tabBarBackgroundColor;
  final Color indicatorColor;
  final TextStyle selectedLabelStyle;
  final TextStyle unselectedLabelStyle;
  final TextStyle disabledLabelStyle;
  final EdgeInsetsGeometry tabPadding;
  final EdgeInsetsGeometry tabBarPadding;
  final double contentSpacing;
  final BorderRadiusGeometry borderRadius;
  final BorderRadiusGeometry indicatorBorderRadius;
  final Duration indicatorDuration;

  /// Retorna uma cópia com propriedades substituídas seletivamente.
  TrTabsStyle copyWith({
    Color? tabBarBackgroundColor,
    Color? indicatorColor,
    TextStyle? selectedLabelStyle,
    TextStyle? unselectedLabelStyle,
    TextStyle? disabledLabelStyle,
    EdgeInsetsGeometry? tabPadding,
    EdgeInsetsGeometry? tabBarPadding,
    double? contentSpacing,
    BorderRadiusGeometry? borderRadius,
    BorderRadiusGeometry? indicatorBorderRadius,
    Duration? indicatorDuration,
  }) {
    return TrTabsStyle(
      tabBarBackgroundColor:
          tabBarBackgroundColor ?? this.tabBarBackgroundColor,
      indicatorColor: indicatorColor ?? this.indicatorColor,
      selectedLabelStyle: selectedLabelStyle ?? this.selectedLabelStyle,
      unselectedLabelStyle: unselectedLabelStyle ?? this.unselectedLabelStyle,
      disabledLabelStyle: disabledLabelStyle ?? this.disabledLabelStyle,
      tabPadding: tabPadding ?? this.tabPadding,
      tabBarPadding: tabBarPadding ?? this.tabBarPadding,
      contentSpacing: contentSpacing ?? this.contentSpacing,
      borderRadius: borderRadius ?? this.borderRadius,
      indicatorBorderRadius:
          indicatorBorderRadius ?? this.indicatorBorderRadius,
      indicatorDuration: indicatorDuration ?? this.indicatorDuration,
    );
  }

  /// Interpola linearmente entre dois [TrTabsStyle]s.
  static TrTabsStyle lerp(TrTabsStyle a, TrTabsStyle b, double t) {
    return TrTabsStyle(
      tabBarBackgroundColor:
          Color.lerp(a.tabBarBackgroundColor, b.tabBarBackgroundColor, t) ??
          a.tabBarBackgroundColor,
      indicatorColor:
          Color.lerp(a.indicatorColor, b.indicatorColor, t) ?? a.indicatorColor,
      selectedLabelStyle:
          TextStyle.lerp(a.selectedLabelStyle, b.selectedLabelStyle, t) ??
          a.selectedLabelStyle,
      unselectedLabelStyle:
          TextStyle.lerp(a.unselectedLabelStyle, b.unselectedLabelStyle, t) ??
          a.unselectedLabelStyle,
      disabledLabelStyle:
          TextStyle.lerp(a.disabledLabelStyle, b.disabledLabelStyle, t) ??
          a.disabledLabelStyle,
      tabPadding:
          EdgeInsetsGeometry.lerp(a.tabPadding, b.tabPadding, t) ??
          a.tabPadding,
      tabBarPadding:
          EdgeInsetsGeometry.lerp(a.tabBarPadding, b.tabBarPadding, t) ??
          a.tabBarPadding,
      contentSpacing:
          lerpDouble(a.contentSpacing, b.contentSpacing, t) ?? a.contentSpacing,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      indicatorBorderRadius:
          BorderRadiusGeometry.lerp(
            a.indicatorBorderRadius,
            b.indicatorBorderRadius,
            t,
          ) ??
          a.indicatorBorderRadius,
      indicatorDuration: t < 0.5 ? a.indicatorDuration : b.indicatorDuration,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TrTabsStyle &&
        other.tabBarBackgroundColor == tabBarBackgroundColor &&
        other.indicatorColor == indicatorColor &&
        other.selectedLabelStyle == selectedLabelStyle &&
        other.unselectedLabelStyle == unselectedLabelStyle &&
        other.disabledLabelStyle == disabledLabelStyle &&
        other.tabPadding == tabPadding &&
        other.tabBarPadding == tabBarPadding &&
        other.contentSpacing == contentSpacing &&
        other.borderRadius == borderRadius &&
        other.indicatorBorderRadius == indicatorBorderRadius &&
        other.indicatorDuration == indicatorDuration;
  }

  @override
  int get hashCode => Object.hash(
    tabBarBackgroundColor,
    indicatorColor,
    selectedLabelStyle,
    unselectedLabelStyle,
    disabledLabelStyle,
    tabPadding,
    tabBarPadding,
    contentSpacing,
    borderRadius,
    indicatorBorderRadius,
    indicatorDuration,
  );
}
