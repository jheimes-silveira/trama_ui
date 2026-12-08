import 'dart:ui' show lerpDouble;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Variantes semânticas suportadas por [TrToast] e [showTrToast].
enum TrToastVariant {
  /// Toast de superfície neutra usando `TrColors.surface` / `outline`.
  default_,

  /// Toast de confirmação positiva usando `TrColors.successContainer` / `success`.
  success,

  /// Toast de atenção usando `TrColors.warningContainer` / `warning`.
  warning,

  /// Toast crítico/de erro usando `TrColors.errorContainer` / `error`.
  destructive,
}

/// Configuração visual, de alinhamento e de temporização para [TrToast] e [TrToaster].
@immutable
final class TrToastStyle {
  /// Cria um [TrToastStyle].
  const TrToastStyle({
    required this.backgroundColor,
    required this.borderColor,
    required this.iconColor,
    required this.borderRadius,
    required this.shadows,
    required this.padding,
    required this.margin,
    required this.titleTextStyle,
    required this.descriptionTextStyle,
    required this.stackSpacing,
    required this.iconSpacing,
    required this.titleSpacing,
    this.borderWidth = 1.0,
    this.iconSize = 20.0,
    this.maxWidth = 380.0,
    this.alignment = AlignmentDirectional.bottomEnd,
    this.transitionDuration = const Duration(milliseconds: 220),
    this.transitionCurve = Curves.easeOutCubic,
    this.defaultDuration = const Duration(seconds: 4),
  }) : assert(borderWidth >= 0.0, 'borderWidth must not be negative'),
       assert(iconSize >= 0.0, 'iconSize must not be negative'),
       assert(maxWidth > 0.0, 'maxWidth must be positive'),
       assert(stackSpacing >= 0.0, 'stackSpacing must not be negative'),
       assert(iconSpacing >= 0.0, 'iconSpacing must not be negative'),
       assert(titleSpacing >= 0.0, 'titleSpacing must not be negative');

  /// Deriva um [TrToastStyle] a partir de [theme] para a [variant] fornecida.
  factory TrToastStyle.inherit(
    TrTheme theme, {
    TrToastVariant variant = TrToastVariant.default_,
  }) {
    final colors = theme.colors;
    final (
      Color backgroundColor,
      Color borderColor,
      Color iconColor,
      Color titleColor,
      Color descriptionColor,
    ) = switch (variant) {
      TrToastVariant.default_ => (
        colors.surface,
        colors.outline,
        colors.primary,
        colors.onSurface,
        colors.onSurfaceVariant,
      ),
      TrToastVariant.success => (
        colors.successContainer,
        colors.success,
        colors.onSuccessContainer,
        colors.onSuccessContainer,
        colors.onSuccessContainer,
      ),
      TrToastVariant.warning => (
        colors.warningContainer,
        colors.warning,
        colors.onWarningContainer,
        colors.onWarningContainer,
        colors.onWarningContainer,
      ),
      TrToastVariant.destructive => (
        colors.errorContainer,
        colors.error,
        colors.onErrorContainer,
        colors.onErrorContainer,
        colors.onErrorContainer,
      ),
    };

    return TrToastStyle(
      backgroundColor: backgroundColor,
      borderColor: borderColor,
      borderWidth: theme.borderWidth,
      iconColor: iconColor,
      borderRadius: theme.borderRadius.md,
      shadows: <BoxShadow>[theme.shadows.md],
      padding: EdgeInsets.symmetric(
        horizontal: theme.spacing.md,
        vertical: theme.spacing.sm,
      ),
      margin: EdgeInsets.all(theme.spacing.md),
      titleTextStyle: theme.typography.titleSmall.copyWith(color: titleColor),
      descriptionTextStyle: theme.typography.bodySmall.copyWith(
        color: descriptionColor,
      ),
      stackSpacing: theme.spacing.xs,
      iconSpacing: theme.spacing.sm,
      titleSpacing: theme.spacing.xxs,
    );
  }

  /// Cor de preenchimento do contêiner.
  final Color backgroundColor;

  /// Cor do traço da borda.
  final Color borderColor;

  /// Espessura do traço da borda em pixels lógicos.
  final double borderWidth;

  /// Cor de primeiro plano do ícone semântico inicial.
  final Color iconColor;

  /// Tamanho aplicado ao ícone inicial padrão.
  final double iconSize;

  /// Raio externo dos cantos do contêiner do toast.
  final BorderRadiusGeometry borderRadius;

  /// Sombras de elevação aplicadas a cada cartão de toast.
  final List<BoxShadow> shadows;

  /// Preenchimento interno ao redor do conteúdo do toast.
  final EdgeInsetsGeometry padding;

  /// Margem externa de segurança dentro da viewport do [TrToaster].
  final EdgeInsetsGeometry margin;

  /// Largura máxima de um único cartão de toast.
  final double maxWidth;

  /// Espaçamento vertical entre cartões de toast empilhados.
  final double stackSpacing;

  /// Espaçamento horizontal entre ícone, conteúdo e sufixo/botão de fechar final.
  final double iconSpacing;

  /// Espaçamento vertical entre [TrToast.title] e [TrToast.description].
  final double titleSpacing;

  /// Estilo de texto aplicado a [TrToast.title].
  final TextStyle titleTextStyle;

  /// Estilo de texto aplicado a [TrToast.description].
  final TextStyle descriptionTextStyle;

  /// Alinhamento padrão da viewport onde os toasts são ancorados.
  final AlignmentGeometry alignment;

  /// Duração da transição de entrada e saída.
  final Duration transitionDuration;

  /// Curva da transição de entrada e saída.
  final Curve transitionCurve;

  /// Duração padrão de fechamento automático quando omitida em `showTrToast`.
  final Duration defaultDuration;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrToastStyle copyWith({
    Color? backgroundColor,
    Color? borderColor,
    double? borderWidth,
    Color? iconColor,
    double? iconSize,
    BorderRadiusGeometry? borderRadius,
    List<BoxShadow>? shadows,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? margin,
    double? maxWidth,
    double? stackSpacing,
    double? iconSpacing,
    double? titleSpacing,
    TextStyle? titleTextStyle,
    TextStyle? descriptionTextStyle,
    AlignmentGeometry? alignment,
    Duration? transitionDuration,
    Curve? transitionCurve,
    Duration? defaultDuration,
  }) {
    return TrToastStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      iconColor: iconColor ?? this.iconColor,
      iconSize: iconSize ?? this.iconSize,
      borderRadius: borderRadius ?? this.borderRadius,
      shadows: shadows ?? this.shadows,
      padding: padding ?? this.padding,
      margin: margin ?? this.margin,
      maxWidth: maxWidth ?? this.maxWidth,
      stackSpacing: stackSpacing ?? this.stackSpacing,
      iconSpacing: iconSpacing ?? this.iconSpacing,
      titleSpacing: titleSpacing ?? this.titleSpacing,
      titleTextStyle: titleTextStyle ?? this.titleTextStyle,
      descriptionTextStyle: descriptionTextStyle ?? this.descriptionTextStyle,
      alignment: alignment ?? this.alignment,
      transitionDuration: transitionDuration ?? this.transitionDuration,
      transitionCurve: transitionCurve ?? this.transitionCurve,
      defaultDuration: defaultDuration ?? this.defaultDuration,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrToastStyle].
  static TrToastStyle lerp(TrToastStyle a, TrToastStyle b, double t) {
    return TrToastStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      borderColor:
          Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      borderWidth:
          lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
      iconColor: Color.lerp(a.iconColor, b.iconColor, t) ?? a.iconColor,
      iconSize: lerpDouble(a.iconSize, b.iconSize, t) ?? a.iconSize,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      shadows: BoxShadow.lerpList(a.shadows, b.shadows, t) ?? a.shadows,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      margin: EdgeInsetsGeometry.lerp(a.margin, b.margin, t) ?? a.margin,
      maxWidth: lerpDouble(a.maxWidth, b.maxWidth, t) ?? a.maxWidth,
      stackSpacing:
          lerpDouble(a.stackSpacing, b.stackSpacing, t) ?? a.stackSpacing,
      iconSpacing:
          lerpDouble(a.iconSpacing, b.iconSpacing, t) ?? a.iconSpacing,
      titleSpacing:
          lerpDouble(a.titleSpacing, b.titleSpacing, t) ?? a.titleSpacing,
      titleTextStyle:
          TextStyle.lerp(a.titleTextStyle, b.titleTextStyle, t) ??
          a.titleTextStyle,
      descriptionTextStyle:
          TextStyle.lerp(a.descriptionTextStyle, b.descriptionTextStyle, t) ??
          a.descriptionTextStyle,
      alignment:
          AlignmentGeometry.lerp(a.alignment, b.alignment, t) ?? a.alignment,
      transitionDuration: t < 0.5
          ? a.transitionDuration
          : b.transitionDuration,
      transitionCurve: t < 0.5 ? a.transitionCurve : b.transitionCurve,
      defaultDuration: t < 0.5 ? a.defaultDuration : b.defaultDuration,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrToastStyle &&
            other.backgroundColor == backgroundColor &&
            other.borderColor == borderColor &&
            other.borderWidth == borderWidth &&
            other.iconColor == iconColor &&
            other.iconSize == iconSize &&
            other.borderRadius == borderRadius &&
            listEquals(other.shadows, shadows) &&
            other.padding == padding &&
            other.margin == margin &&
            other.maxWidth == maxWidth &&
            other.stackSpacing == stackSpacing &&
            other.iconSpacing == iconSpacing &&
            other.titleSpacing == titleSpacing &&
            other.titleTextStyle == titleTextStyle &&
            other.descriptionTextStyle == descriptionTextStyle &&
            other.alignment == alignment &&
            other.transitionDuration == transitionDuration &&
            other.transitionCurve == transitionCurve &&
            other.defaultDuration == defaultDuration);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    borderColor,
    borderWidth,
    iconColor,
    iconSize,
    borderRadius,
    Object.hashAll(shadows),
    padding,
    margin,
    maxWidth,
    stackSpacing,
    iconSpacing,
    titleSpacing,
    titleTextStyle,
    descriptionTextStyle,
    alignment,
    transitionDuration,
    transitionCurve,
    defaultDuration,
  );
}
