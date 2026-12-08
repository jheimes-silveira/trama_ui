import 'dart:ui' show lerpDouble;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração visual e de animação para [TrDialog] e [showTrDialog].
@immutable
final class TrDialogStyle {
  /// Cria um [TrDialogStyle].
  const TrDialogStyle({
    required this.backgroundColor,
    required this.barrierColor,
    required this.borderColor,
    required this.borderRadius,
    required this.shadows,
    required this.insetPadding,
    required this.contentPadding,
    required this.titleTextStyle,
    required this.bodyTextStyle,
    required this.titleSpacing,
    required this.actionsSpacing,
    required this.actionGap,
    this.borderWidth = 1.0,
    this.maxWidth = 420.0,
    this.transitionDuration = const Duration(milliseconds: 200),
    this.transitionCurve = Curves.easeOutCubic,
  }) : assert(borderWidth >= 0.0, 'borderWidth must not be negative'),
       assert(maxWidth > 0.0, 'maxWidth must be positive'),
       assert(titleSpacing >= 0.0, 'titleSpacing must not be negative'),
       assert(actionsSpacing >= 0.0, 'actionsSpacing must not be negative'),
       assert(actionGap >= 0.0, 'actionGap must not be negative');

  /// Deriva um [TrDialogStyle] a partir de [theme].
  factory TrDialogStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrDialogStyle(
      backgroundColor: colors.surface,
      barrierColor: colors.scrim.withValues(alpha: 0.55),
      borderColor: colors.outlineVariant,
      borderWidth: theme.borderWidth,
      borderRadius: theme.borderRadius.md,
      shadows: <BoxShadow>[theme.shadows.lg],
      insetPadding: EdgeInsets.symmetric(
        horizontal: theme.spacing.md,
        vertical: theme.spacing.lg,
      ),
      contentPadding: EdgeInsets.all(theme.spacing.lg),
      titleTextStyle: theme.typography.titleLarge.copyWith(
        color: colors.onSurface,
      ),
      bodyTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.onSurfaceVariant,
      ),
      titleSpacing: theme.spacing.xs,
      actionsSpacing: theme.spacing.lg,
      actionGap: theme.spacing.sm,
    );
  }

  /// Cor de fundo da superfície do contêiner do diálogo.
  final Color backgroundColor;

  /// Cor do scrim desenhado atrás do diálogo modal.
  final Color barrierColor;

  /// Cor da borda ao redor da superfície do diálogo.
  final Color borderColor;

  /// Espessura da borda em pixels lógicos.
  final double borderWidth;

  /// Raio de canto do contêiner do diálogo.
  final BorderRadiusGeometry borderRadius;

  /// Sombras de elevação aplicadas à superfície do diálogo.
  final List<BoxShadow> shadows;

  /// Espaçamento mínimo entre as bordas da viewport e a superfície do diálogo.
  final EdgeInsetsGeometry insetPadding;

  /// Espaçamento interno ao redor do título, corpo e ações do diálogo.
  final EdgeInsetsGeometry contentPadding;

  /// Largura máxima padrão da superfície do diálogo.
  final double maxWidth;

  /// Espaçamento vertical entre [TrDialog.title] e [TrDialog.body].
  final double titleSpacing;

  /// Espaçamento vertical acima da barra de ações.
  final double actionsSpacing;

  /// Espaço entre os widgets de ação dentro da barra de ações.
  final double actionGap;

  /// Estilo de texto aplicado a [TrDialog.title].
  final TextStyle titleTextStyle;

  /// Estilo de texto aplicado a [TrDialog.body].
  final TextStyle bodyTextStyle;

  /// Duração da transição de entrada e saída para [showTrDialog].
  final Duration transitionDuration;

  /// Curva da transição de entrada e saída para [showTrDialog].
  final Curve transitionCurve;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrDialogStyle copyWith({
    Color? backgroundColor,
    Color? barrierColor,
    Color? borderColor,
    double? borderWidth,
    BorderRadiusGeometry? borderRadius,
    List<BoxShadow>? shadows,
    EdgeInsetsGeometry? insetPadding,
    EdgeInsetsGeometry? contentPadding,
    double? maxWidth,
    double? titleSpacing,
    double? actionsSpacing,
    double? actionGap,
    TextStyle? titleTextStyle,
    TextStyle? bodyTextStyle,
    Duration? transitionDuration,
    Curve? transitionCurve,
  }) {
    return TrDialogStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      barrierColor: barrierColor ?? this.barrierColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      shadows: shadows ?? this.shadows,
      insetPadding: insetPadding ?? this.insetPadding,
      contentPadding: contentPadding ?? this.contentPadding,
      maxWidth: maxWidth ?? this.maxWidth,
      titleSpacing: titleSpacing ?? this.titleSpacing,
      actionsSpacing: actionsSpacing ?? this.actionsSpacing,
      actionGap: actionGap ?? this.actionGap,
      titleTextStyle: titleTextStyle ?? this.titleTextStyle,
      bodyTextStyle: bodyTextStyle ?? this.bodyTextStyle,
      transitionDuration: transitionDuration ?? this.transitionDuration,
      transitionCurve: transitionCurve ?? this.transitionCurve,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrDialogStyle].
  static TrDialogStyle lerp(TrDialogStyle a, TrDialogStyle b, double t) {
    return TrDialogStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      barrierColor:
          Color.lerp(a.barrierColor, b.barrierColor, t) ?? a.barrierColor,
      borderColor:
          Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      borderWidth:
          lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      shadows: BoxShadow.lerpList(a.shadows, b.shadows, t) ?? a.shadows,
      insetPadding:
          EdgeInsetsGeometry.lerp(a.insetPadding, b.insetPadding, t) ??
          a.insetPadding,
      contentPadding:
          EdgeInsetsGeometry.lerp(a.contentPadding, b.contentPadding, t) ??
          a.contentPadding,
      maxWidth: lerpDouble(a.maxWidth, b.maxWidth, t) ?? a.maxWidth,
      titleSpacing:
          lerpDouble(a.titleSpacing, b.titleSpacing, t) ?? a.titleSpacing,
      actionsSpacing:
          lerpDouble(a.actionsSpacing, b.actionsSpacing, t) ?? a.actionsSpacing,
      actionGap: lerpDouble(a.actionGap, b.actionGap, t) ?? a.actionGap,
      titleTextStyle:
          TextStyle.lerp(a.titleTextStyle, b.titleTextStyle, t) ??
          a.titleTextStyle,
      bodyTextStyle:
          TextStyle.lerp(a.bodyTextStyle, b.bodyTextStyle, t) ??
          a.bodyTextStyle,
      transitionDuration: t < 0.5
          ? a.transitionDuration
          : b.transitionDuration,
      transitionCurve: t < 0.5 ? a.transitionCurve : b.transitionCurve,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrDialogStyle &&
            other.backgroundColor == backgroundColor &&
            other.barrierColor == barrierColor &&
            other.borderColor == borderColor &&
            other.borderWidth == borderWidth &&
            other.borderRadius == borderRadius &&
            listEquals(other.shadows, shadows) &&
            other.insetPadding == insetPadding &&
            other.contentPadding == contentPadding &&
            other.maxWidth == maxWidth &&
            other.titleSpacing == titleSpacing &&
            other.actionsSpacing == actionsSpacing &&
            other.actionGap == actionGap &&
            other.titleTextStyle == titleTextStyle &&
            other.bodyTextStyle == bodyTextStyle &&
            other.transitionDuration == transitionDuration &&
            other.transitionCurve == transitionCurve);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    barrierColor,
    borderColor,
    borderWidth,
    borderRadius,
    Object.hashAll(shadows),
    insetPadding,
    contentPadding,
    maxWidth,
    titleSpacing,
    actionsSpacing,
    actionGap,
    titleTextStyle,
    bodyTextStyle,
    transitionDuration,
    transitionCurve,
  );
}
