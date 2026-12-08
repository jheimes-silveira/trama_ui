import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/label/tr_label_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Tokens de estilização visual para [TrTextField].
///
/// Resolvido dinamicamente a partir de [TrTheme] via [TrTextFieldStyle.inherit],
/// com sobrescritas por instância via [copyWith] e interpolação suave via [lerp].
@immutable
class TrTextFieldStyle {
  /// Cria um [TrTextFieldStyle].
  const TrTextFieldStyle({
    required this.fillColor,
    required this.disabledFillColor,
    required this.borderColor,
    required this.focusedBorderColor,
    required this.errorBorderColor,
    required this.disabledBorderColor,
    required this.borderRadius,
    required this.borderWidth,
    required this.focusedBorderWidth,
    required this.contentPadding,
    required this.textStyle,
    required this.hintTextStyle,
    required this.disabledTextStyle,
    required this.cursorColor,
    required this.iconColor,
    required this.disabledIconColor,
    required this.labelStyle,
  });

  /// Deriva um [TrTextFieldStyle] a partir de [theme].
  factory TrTextFieldStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    return TrTextFieldStyle(
      fillColor: colors.surface,
      disabledFillColor: colors.surfaceVariant.withValues(alpha: 0.5),
      borderColor: colors.outline,
      focusedBorderColor: colors.primary,
      errorBorderColor: colors.error,
      disabledBorderColor: colors.outlineVariant,
      borderRadius: theme.borderRadius.md,
      borderWidth: theme.borderWidth,
      focusedBorderWidth:
          theme.borderWidth > 0 ? theme.borderWidth * 1.5 : 1.5,
      contentPadding: EdgeInsets.symmetric(
        horizontal: theme.spacing.sm,
        vertical: theme.spacing.sm,
      ),
      textStyle: theme.typography.bodyMedium.copyWith(color: colors.onSurface),
      hintTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.onSurfaceVariant,
      ),
      disabledTextStyle: theme.typography.bodyMedium.copyWith(
        color: colors.onSurfaceVariant.withValues(alpha: 0.6),
      ),
      cursorColor: colors.primary,
      iconColor: colors.onSurfaceVariant,
      disabledIconColor: colors.onSurfaceVariant.withValues(alpha: 0.4),
      labelStyle: TrLabelStyle.inherit(theme),
    );
  }

  /// Cor de preenchimento de fundo no estado habilitado.
  final Color fillColor;

  /// Cor de preenchimento de fundo no estado desabilitado.
  final Color disabledFillColor;

  /// Cor da borda no estado habilitado padrão.
  final Color borderColor;

  /// Cor da borda quando a entrada está com foco.
  final Color focusedBorderColor;

  /// Cor da borda quando a entrada apresenta um erro.
  final Color errorBorderColor;

  /// Cor da borda quando desabilitado.
  final Color disabledBorderColor;

  /// Raio dos cantos da borda da entrada.
  final BorderRadius borderRadius;

  /// Espessura do traço da borda no estado de repouso.
  final double borderWidth;

  /// Espessura do traço da borda no estado focado.
  final double focusedBorderWidth;

  /// Preenchimento interno ao redor do texto editável.
  final EdgeInsetsGeometry contentPadding;

  /// Estilo de texto para o conteúdo editável.
  final TextStyle textStyle;

  /// Estilo de texto para o placeholder/hint.
  final TextStyle hintTextStyle;

  /// Estilo de texto quando desabilitado.
  final TextStyle disabledTextStyle;

  /// Cor do cursor de texto.
  final Color cursorColor;

  /// Cor dos ícones de prefixo/sufixo/limpar/visibilidade.
  final Color iconColor;

  /// Cor dos ícones quando desabilitado.
  final Color disabledIconColor;

  /// Estilização para o wrapper [TrLabel] integrado.
  final TrLabelStyle labelStyle;

  /// Retorna uma cópia com propriedades substituídas seletivamente.
  TrTextFieldStyle copyWith({
    Color? fillColor,
    Color? disabledFillColor,
    Color? borderColor,
    Color? focusedBorderColor,
    Color? errorBorderColor,
    Color? disabledBorderColor,
    BorderRadius? borderRadius,
    double? borderWidth,
    double? focusedBorderWidth,
    EdgeInsetsGeometry? contentPadding,
    TextStyle? textStyle,
    TextStyle? hintTextStyle,
    TextStyle? disabledTextStyle,
    Color? cursorColor,
    Color? iconColor,
    Color? disabledIconColor,
    TrLabelStyle? labelStyle,
  }) {
    return TrTextFieldStyle(
      fillColor: fillColor ?? this.fillColor,
      disabledFillColor: disabledFillColor ?? this.disabledFillColor,
      borderColor: borderColor ?? this.borderColor,
      focusedBorderColor: focusedBorderColor ?? this.focusedBorderColor,
      errorBorderColor: errorBorderColor ?? this.errorBorderColor,
      disabledBorderColor: disabledBorderColor ?? this.disabledBorderColor,
      borderRadius: borderRadius ?? this.borderRadius,
      borderWidth: borderWidth ?? this.borderWidth,
      focusedBorderWidth: focusedBorderWidth ?? this.focusedBorderWidth,
      contentPadding: contentPadding ?? this.contentPadding,
      textStyle: textStyle ?? this.textStyle,
      hintTextStyle: hintTextStyle ?? this.hintTextStyle,
      disabledTextStyle: disabledTextStyle ?? this.disabledTextStyle,
      cursorColor: cursorColor ?? this.cursorColor,
      iconColor: iconColor ?? this.iconColor,
      disabledIconColor: disabledIconColor ?? this.disabledIconColor,
      labelStyle: labelStyle ?? this.labelStyle,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrTextFieldStyle].
  static TrTextFieldStyle lerp(
    TrTextFieldStyle a,
    TrTextFieldStyle b,
    double t,
  ) {
    return TrTextFieldStyle(
      fillColor: Color.lerp(a.fillColor, b.fillColor, t) ?? b.fillColor,
      disabledFillColor:
          Color.lerp(a.disabledFillColor, b.disabledFillColor, t) ??
          b.disabledFillColor,
      borderColor: Color.lerp(a.borderColor, b.borderColor, t) ?? b.borderColor,
      focusedBorderColor:
          Color.lerp(a.focusedBorderColor, b.focusedBorderColor, t) ??
          b.focusedBorderColor,
      errorBorderColor:
          Color.lerp(a.errorBorderColor, b.errorBorderColor, t) ??
          b.errorBorderColor,
      disabledBorderColor:
          Color.lerp(a.disabledBorderColor, b.disabledBorderColor, t) ??
          b.disabledBorderColor,
      borderRadius:
          BorderRadius.lerp(a.borderRadius, b.borderRadius, t) ??
          b.borderRadius,
      borderWidth: lerpDouble(a.borderWidth, b.borderWidth, t) ?? b.borderWidth,
      focusedBorderWidth:
          lerpDouble(a.focusedBorderWidth, b.focusedBorderWidth, t) ??
          b.focusedBorderWidth,
      contentPadding:
          EdgeInsetsGeometry.lerp(a.contentPadding, b.contentPadding, t) ??
          b.contentPadding,
      textStyle: TextStyle.lerp(a.textStyle, b.textStyle, t) ?? b.textStyle,
      hintTextStyle:
          TextStyle.lerp(a.hintTextStyle, b.hintTextStyle, t) ??
          b.hintTextStyle,
      disabledTextStyle:
          TextStyle.lerp(a.disabledTextStyle, b.disabledTextStyle, t) ??
          b.disabledTextStyle,
      cursorColor: Color.lerp(a.cursorColor, b.cursorColor, t) ?? b.cursorColor,
      iconColor: Color.lerp(a.iconColor, b.iconColor, t) ?? b.iconColor,
      disabledIconColor:
          Color.lerp(a.disabledIconColor, b.disabledIconColor, t) ??
          b.disabledIconColor,
      labelStyle: TrLabelStyle.lerp(a.labelStyle, b.labelStyle, t),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrTextFieldStyle &&
            other.fillColor == fillColor &&
            other.disabledFillColor == disabledFillColor &&
            other.borderColor == borderColor &&
            other.focusedBorderColor == focusedBorderColor &&
            other.errorBorderColor == errorBorderColor &&
            other.disabledBorderColor == disabledBorderColor &&
            other.borderRadius == borderRadius &&
            other.borderWidth == borderWidth &&
            other.focusedBorderWidth == focusedBorderWidth &&
            other.contentPadding == contentPadding &&
            other.textStyle == textStyle &&
            other.hintTextStyle == hintTextStyle &&
            other.disabledTextStyle == disabledTextStyle &&
            other.cursorColor == cursorColor &&
            other.iconColor == iconColor &&
            other.disabledIconColor == disabledIconColor &&
            other.labelStyle == labelStyle);
  }

  @override
  int get hashCode => Object.hash(
    fillColor,
    disabledFillColor,
    borderColor,
    focusedBorderColor,
    errorBorderColor,
    disabledBorderColor,
    borderRadius,
    borderWidth,
    focusedBorderWidth,
    contentPadding,
    textStyle,
    hintTextStyle,
    disabledTextStyle,
    cursorColor,
    iconColor,
    disabledIconColor,
    labelStyle,
  );
}
