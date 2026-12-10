import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/tappable/tr_tappable_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Variante visual para [TrButton].
enum TrButtonVariant {
  /// Botão preenchido de ação primária com alta ênfase.
  primary,

  /// Botão preenchido de ação secundária com ênfase média.
  secondary,

  /// Botão de ação destrutiva / perigosa.
  destructive,

  /// Botão com contorno, fundo transparente e borda visível.
  outline,

  /// Botão ghost minimalista com superfície discreta ao passar o mouse/pressionar.
  ghost,

  /// Botão apenas de texto sem borda e com preenchimento horizontal mínimo.
  text,
}

/// Configuração de estilo visual e de layout para [TrButton].
@immutable
final class TrButtonStyle {
  /// Cria um [TrButtonStyle].
  const TrButtonStyle({
    required this.backgroundColor,
    required this.hoverBackgroundColor,
    required this.pressedBackgroundColor,
    required this.disabledBackgroundColor,
    required this.foregroundColor,
    required this.disabledForegroundColor,
    required this.borderColor,
    required this.disabledBorderColor,
    required this.borderRadius,
    required this.padding,
    required this.iconPadding,
    required this.textStyle,
    required this.tappableStyle,
    this.borderWidth = 1.0,
    this.contentSpacing = 8.0,
    this.minHeight = 44.0,
    this.iconSize = 18.0,
    this.progressSize = 18.0,
    this.progressStrokeWidth = 2.2,
  }) : assert(borderWidth >= 0.0, 'borderWidth must be non-negative'),
       assert(contentSpacing >= 0.0, 'contentSpacing must be non-negative'),
       assert(minHeight > 0.0, 'minHeight must be positive'),
       assert(iconSize > 0.0, 'iconSize must be positive'),
       assert(progressSize > 0.0, 'progressSize must be positive'),
       assert(
         progressStrokeWidth > 0.0,
         'progressStrokeWidth must be positive',
       );

  /// Deriva um [TrButtonStyle] a partir de [theme] para a [variant] informada.
  factory TrButtonStyle.inherit(
    TrTheme theme, {
    TrButtonVariant variant = TrButtonVariant.primary,
  }) {
    final colors = theme.colors;
    final typography = theme.typography;
    final spacing = theme.spacing;
    final radius = theme.borderRadius.sm;
    final baseTextStyle = typography.labelLarge.copyWith(
      fontWeight: FontWeight.w600,
    );
    final tappable = TrTappableStyle.inherit(theme)
        .copyWith(borderRadius: radius);

    final disabledBg = colors.surfaceContainerHighest;
    final disabledFg = colors.disabled;
    final disabledBorder = colors.outlineVariant;

    return switch (variant) {
      TrButtonVariant.primary => TrButtonStyle(
        backgroundColor: colors.primary,
        hoverBackgroundColor: colors.primary.withValues(alpha: 0.90),
        pressedBackgroundColor: colors.primary.withValues(alpha: 0.80),
        disabledBackgroundColor: disabledBg,
        foregroundColor: colors.onPrimary,
        disabledForegroundColor: disabledFg,
        borderColor: Colors.transparent,
        disabledBorderColor: Colors.transparent,
        borderWidth: 0.0,
        borderRadius: radius,
        padding: EdgeInsets.symmetric(
          horizontal: spacing.lg,
          vertical: spacing.sm,
        ),
        iconPadding: EdgeInsets.all(spacing.sm + 2),
        contentSpacing: spacing.xs + 2,
        textStyle: baseTextStyle.copyWith(color: colors.onPrimary),
        tappableStyle: tappable,
      ),
      TrButtonVariant.secondary => TrButtonStyle(
        backgroundColor: colors.secondaryContainer,
        hoverBackgroundColor: colors.secondaryContainer.withValues(alpha: 0.85),
        pressedBackgroundColor: colors.secondaryContainer.withValues(
          alpha: 0.72,
        ),
        disabledBackgroundColor: disabledBg,
        foregroundColor: colors.onSecondaryContainer,
        disabledForegroundColor: disabledFg,
        borderColor: Colors.transparent,
        disabledBorderColor: Colors.transparent,
        borderWidth: 0.0,
        borderRadius: radius,
        padding: EdgeInsets.symmetric(
          horizontal: spacing.lg,
          vertical: spacing.sm,
        ),
        iconPadding: EdgeInsets.all(spacing.sm + 2),
        contentSpacing: spacing.xs + 2,
        textStyle: baseTextStyle.copyWith(color: colors.onSecondaryContainer),
        tappableStyle: tappable,
      ),
      TrButtonVariant.destructive => TrButtonStyle(
        backgroundColor: colors.error,
        hoverBackgroundColor: colors.error.withValues(alpha: 0.90),
        pressedBackgroundColor: colors.error.withValues(alpha: 0.80),
        disabledBackgroundColor: disabledBg,
        foregroundColor: colors.onError,
        disabledForegroundColor: disabledFg,
        borderColor: Colors.transparent,
        disabledBorderColor: Colors.transparent,
        borderWidth: 0.0,
        borderRadius: radius,
        padding: EdgeInsets.symmetric(
          horizontal: spacing.lg,
          vertical: spacing.sm,
        ),
        iconPadding: EdgeInsets.all(spacing.sm + 2),
        contentSpacing: spacing.xs + 2,
        textStyle: baseTextStyle.copyWith(color: colors.onError),
        tappableStyle: tappable,
      ),
      TrButtonVariant.outline => TrButtonStyle(
        backgroundColor: Colors.transparent,
        hoverBackgroundColor: colors.surfaceVariant,
        pressedBackgroundColor: colors.surfaceContainerHighest,
        disabledBackgroundColor: Colors.transparent,
        foregroundColor: colors.onSurface,
        disabledForegroundColor: disabledFg,
        borderColor: colors.outline,
        disabledBorderColor: disabledBorder,
        borderWidth: theme.borderWidth,
        borderRadius: radius,
        padding: EdgeInsets.symmetric(
          horizontal: spacing.lg,
          vertical: spacing.sm,
        ),
        iconPadding: EdgeInsets.all(spacing.sm + 2),
        contentSpacing: spacing.xs + 2,
        textStyle: baseTextStyle.copyWith(color: colors.onSurface),
        tappableStyle: tappable,
      ),
      TrButtonVariant.ghost => TrButtonStyle(
        backgroundColor: Colors.transparent,
        hoverBackgroundColor: colors.surfaceVariant,
        pressedBackgroundColor: colors.surfaceContainerHighest,
        disabledBackgroundColor: Colors.transparent,
        foregroundColor: colors.onSurface,
        disabledForegroundColor: disabledFg,
        borderColor: Colors.transparent,
        disabledBorderColor: Colors.transparent,
        borderWidth: 0.0,
        borderRadius: radius,
        padding: EdgeInsets.symmetric(
          horizontal: spacing.md,
          vertical: spacing.sm,
        ),
        iconPadding: EdgeInsets.all(spacing.sm + 2),
        contentSpacing: spacing.xs + 2,
        textStyle: baseTextStyle.copyWith(color: colors.onSurface),
        tappableStyle: tappable,
      ),
      TrButtonVariant.text => TrButtonStyle(
        backgroundColor: Colors.transparent,
        hoverBackgroundColor: colors.primary.withValues(alpha: 0.08),
        pressedBackgroundColor: colors.primary.withValues(alpha: 0.14),
        disabledBackgroundColor: Colors.transparent,
        foregroundColor: colors.primary,
        disabledForegroundColor: disabledFg,
        borderColor: Colors.transparent,
        disabledBorderColor: Colors.transparent,
        borderWidth: 0.0,
        borderRadius: radius,
        padding: EdgeInsets.symmetric(
          horizontal: spacing.md,
          vertical: spacing.sm,
        ),
        iconPadding: EdgeInsets.all(spacing.sm + 2),
        contentSpacing: spacing.xs + 2,
        textStyle: baseTextStyle.copyWith(color: colors.primary),
        tappableStyle: tappable,
      ),
    };
  }

  /// Cor de preenchimento de fundo no estado habilitado padrão.
  final Color backgroundColor;

  /// Cor de preenchimento de fundo ao passar o mouse.
  final Color hoverBackgroundColor;

  /// Cor de preenchimento de fundo quando pressionado.
  final Color pressedBackgroundColor;

  /// Cor de preenchimento de fundo quando desabilitado.
  final Color disabledBackgroundColor;

  /// Cor do texto, ícone e indicador de carregamento quando habilitado.
  final Color foregroundColor;

  /// Cor do texto, ícone e indicador de carregamento quando desabilitado.
  final Color disabledForegroundColor;

  /// Cor da borda quando habilitado.
  final Color borderColor;

  /// Cor da borda quando desabilitado.
  final Color disabledBorderColor;

  /// Espessura do traço da borda do botão.
  final double borderWidth;

  /// Raio de borda da superfície do botão.
  final BorderRadiusGeometry borderRadius;

  /// Preenchimento interno para botões padrão.
  final EdgeInsetsGeometry padding;

  /// Preenchimento interno para botões apenas de ícone (`TrButton.icon`).
  final EdgeInsetsGeometry iconPadding;

  /// Espaçamento entre os widgets prefix, conteúdo e suffix.
  final double contentSpacing;

  /// Altura mínima do botão em pixels lógicos.
  final double minHeight;

  /// Estilo de texto aplicado ao rótulo do botão.
  final TextStyle textStyle;

  /// Tamanho padrão do ícone dentro do botão.
  final double iconSize;

  /// Diâmetro do indicador [TrProgress.circular] de carregamento.
  final double progressSize;

  /// Espessura do traço do indicador [TrProgress.circular] de carregamento.
  final double progressStrokeWidth;

  /// [TrTappableStyle] subjacente usado para o anel de foco e o cursor.
  final TrTappableStyle tappableStyle;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrButtonStyle copyWith({
    Color? backgroundColor,
    Color? hoverBackgroundColor,
    Color? pressedBackgroundColor,
    Color? disabledBackgroundColor,
    Color? foregroundColor,
    Color? disabledForegroundColor,
    Color? borderColor,
    Color? disabledBorderColor,
    double? borderWidth,
    BorderRadiusGeometry? borderRadius,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? iconPadding,
    double? contentSpacing,
    double? minHeight,
    TextStyle? textStyle,
    double? iconSize,
    double? progressSize,
    double? progressStrokeWidth,
    TrTappableStyle? tappableStyle,
  }) {
    return TrButtonStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      hoverBackgroundColor: hoverBackgroundColor ?? this.hoverBackgroundColor,
      pressedBackgroundColor:
          pressedBackgroundColor ?? this.pressedBackgroundColor,
      disabledBackgroundColor:
          disabledBackgroundColor ?? this.disabledBackgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
      disabledForegroundColor:
          disabledForegroundColor ?? this.disabledForegroundColor,
      borderColor: borderColor ?? this.borderColor,
      disabledBorderColor: disabledBorderColor ?? this.disabledBorderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      iconPadding: iconPadding ?? this.iconPadding,
      contentSpacing: contentSpacing ?? this.contentSpacing,
      minHeight: minHeight ?? this.minHeight,
      textStyle: textStyle ?? this.textStyle,
      iconSize: iconSize ?? this.iconSize,
      progressSize: progressSize ?? this.progressSize,
      progressStrokeWidth: progressStrokeWidth ?? this.progressStrokeWidth,
      tappableStyle: tappableStyle ?? this.tappableStyle,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrButtonStyle].
  static TrButtonStyle lerp(TrButtonStyle a, TrButtonStyle b, double t) {
    return TrButtonStyle(
      backgroundColor:
          Color.lerp(a.backgroundColor, b.backgroundColor, t) ??
          a.backgroundColor,
      hoverBackgroundColor:
          Color.lerp(a.hoverBackgroundColor, b.hoverBackgroundColor, t) ??
          a.hoverBackgroundColor,
      pressedBackgroundColor:
          Color.lerp(a.pressedBackgroundColor, b.pressedBackgroundColor, t) ??
          a.pressedBackgroundColor,
      disabledBackgroundColor:
          Color.lerp(a.disabledBackgroundColor, b.disabledBackgroundColor, t) ??
          a.disabledBackgroundColor,
      foregroundColor:
          Color.lerp(a.foregroundColor, b.foregroundColor, t) ??
          a.foregroundColor,
      disabledForegroundColor:
          Color.lerp(a.disabledForegroundColor, b.disabledForegroundColor, t) ??
          a.disabledForegroundColor,
      borderColor: Color.lerp(a.borderColor, b.borderColor, t) ?? a.borderColor,
      disabledBorderColor:
          Color.lerp(a.disabledBorderColor, b.disabledBorderColor, t) ??
          a.disabledBorderColor,
      borderWidth: lerpDouble(a.borderWidth, b.borderWidth, t) ?? a.borderWidth,
      borderRadius:
          BorderRadiusGeometry.lerp(a.borderRadius, b.borderRadius, t) ??
          a.borderRadius,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t) ?? a.padding,
      iconPadding:
          EdgeInsetsGeometry.lerp(a.iconPadding, b.iconPadding, t) ??
          a.iconPadding,
      contentSpacing:
          lerpDouble(a.contentSpacing, b.contentSpacing, t) ?? a.contentSpacing,
      minHeight: lerpDouble(a.minHeight, b.minHeight, t) ?? a.minHeight,
      textStyle: TextStyle.lerp(a.textStyle, b.textStyle, t) ?? a.textStyle,
      iconSize: lerpDouble(a.iconSize, b.iconSize, t) ?? a.iconSize,
      progressSize:
          lerpDouble(a.progressSize, b.progressSize, t) ?? a.progressSize,
      progressStrokeWidth:
          lerpDouble(a.progressStrokeWidth, b.progressStrokeWidth, t) ??
          a.progressStrokeWidth,
      tappableStyle: t < 0.5 ? a.tappableStyle : b.tappableStyle,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrButtonStyle &&
            other.backgroundColor == backgroundColor &&
            other.hoverBackgroundColor == hoverBackgroundColor &&
            other.pressedBackgroundColor == pressedBackgroundColor &&
            other.disabledBackgroundColor == disabledBackgroundColor &&
            other.foregroundColor == foregroundColor &&
            other.disabledForegroundColor == disabledForegroundColor &&
            other.borderColor == borderColor &&
            other.disabledBorderColor == disabledBorderColor &&
            other.borderWidth == borderWidth &&
            other.borderRadius == borderRadius &&
            other.padding == padding &&
            other.iconPadding == iconPadding &&
            other.contentSpacing == contentSpacing &&
            other.minHeight == minHeight &&
            other.textStyle == textStyle &&
            other.iconSize == iconSize &&
            other.progressSize == progressSize &&
            other.progressStrokeWidth == progressStrokeWidth &&
            other.tappableStyle == tappableStyle);
  }

  @override
  int get hashCode => Object.hash(
    backgroundColor,
    hoverBackgroundColor,
    pressedBackgroundColor,
    disabledBackgroundColor,
    foregroundColor,
    disabledForegroundColor,
    borderColor,
    disabledBorderColor,
    borderWidth,
    borderRadius,
    padding,
    iconPadding,
    contentSpacing,
    minHeight,
    textStyle,
    iconSize,
    progressSize,
    progressStrokeWidth,
    tappableStyle,
  );
}
