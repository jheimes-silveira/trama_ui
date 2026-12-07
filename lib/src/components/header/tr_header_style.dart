import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Estilização visual para [TrHeader].
@immutable
final class TrHeaderStyle {
  /// Cria um [TrHeaderStyle].
  const TrHeaderStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.rootTitleStyle,
    required this.nestedTitleStyle,
    required this.actionColor,
    required this.padding,
    required this.actionSpacing,
    required this.minHeight,
  });

  /// Deriva a estilização padrão a partir de [theme].
  factory TrHeaderStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrHeaderStyle(
      backgroundColor: colors.surface,
      borderColor: colors.outlineVariant,
      rootTitleStyle: theme.typography.titleLarge.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      nestedTitleStyle: theme.typography.titleMedium.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      actionColor: colors.onSurface,
      padding: EdgeInsets.symmetric(
        horizontal: theme.spacing.md,
        vertical: theme.spacing.sm,
      ),
      actionSpacing: theme.spacing.xs,
      minHeight: 56,
    );
  }

  final Color backgroundColor;
  final Color borderColor;
  final TextStyle rootTitleStyle;
  final TextStyle nestedTitleStyle;
  final Color actionColor;
  final EdgeInsetsGeometry padding;
  final double actionSpacing;
  final double minHeight;

  /// Retorna uma cópia com propriedades substituídas seletivamente.
  TrHeaderStyle copyWith({
    Color? backgroundColor,
    Color? borderColor,
    TextStyle? rootTitleStyle,
    TextStyle? nestedTitleStyle,
    Color? actionColor,
    EdgeInsetsGeometry? padding,
    double? actionSpacing,
    double? minHeight,
  }) {
    return TrHeaderStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      rootTitleStyle: rootTitleStyle ?? this.rootTitleStyle,
      nestedTitleStyle: nestedTitleStyle ?? this.nestedTitleStyle,
      actionColor: actionColor ?? this.actionColor,
      padding: padding ?? this.padding,
      actionSpacing: actionSpacing ?? this.actionSpacing,
      minHeight: minHeight ?? this.minHeight,
    );
  }

  /// Interpola linearmente entre dois [TrHeaderStyle].
  static TrHeaderStyle lerp(TrHeaderStyle a, TrHeaderStyle b, double t) {
    return TrHeaderStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      borderColor: Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      rootTitleStyle:
          TextStyle.lerp(a.rootTitleStyle, b.rootTitleStyle, t) ??
          a.rootTitleStyle,
      nestedTitleStyle:
          TextStyle.lerp(a.nestedTitleStyle, b.nestedTitleStyle, t) ??
          a.nestedTitleStyle,
      actionColor: Color.lerp(a.actionColor, b.actionColor, t) ?? a.actionColor,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      actionSpacing:
          lerpDouble(a.actionSpacing, b.actionSpacing, t) ?? a.actionSpacing,
      minHeight: lerpDouble(a.minHeight, b.minHeight, t) ?? a.minHeight,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TrHeaderStyle &&
        other.backgroundColor == backgroundColor &&
        other.borderColor == borderColor &&
        other.rootTitleStyle == rootTitleStyle &&
        other.nestedTitleStyle == nestedTitleStyle &&
        other.actionColor == actionColor &&
        other.padding == padding &&
        other.actionSpacing == actionSpacing &&
        other.minHeight == minHeight;
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderColor,
    rootTitleStyle,
    nestedTitleStyle,
    actionColor,
    padding,
    actionSpacing,
    minHeight,
  );
}
