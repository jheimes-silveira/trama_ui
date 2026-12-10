import 'dart:ui' show lerpDouble;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração de estilo visual para [TrLabel].
@immutable
final class TrLabelStyle {
  /// Cria um [TrLabelStyle].
  const TrLabelStyle({
    required this.labelTextStyle,
    required this.descriptionTextStyle,
    required this.errorTextStyle,
    required this.disabledLabelTextStyle,
    required this.disabledDescriptionTextStyle,
    this.labelSpacing = 4.0,
    this.childSpacing = 8.0,
    this.horizontalSpacing = 12.0,
  }) : assert(labelSpacing >= 0.0, 'labelSpacing must be non-negative'),
       assert(childSpacing >= 0.0, 'childSpacing must be non-negative'),
       assert(
         horizontalSpacing >= 0.0,
         'horizontalSpacing must be non-negative',
       );

  /// Deriva um [TrLabelStyle] a partir de [theme].
  factory TrLabelStyle.inherit(TrTheme theme) {
    final colors = theme.colors;
    final typography = theme.typography;
    return TrLabelStyle(
      labelTextStyle: typography.labelLarge.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
      ),
      descriptionTextStyle: typography.bodySmall.copyWith(
        color: colors.onSurfaceVariant,
      ),
      errorTextStyle: typography.bodySmall.copyWith(
        color: colors.error,
        fontWeight: FontWeight.w500,
      ),
      disabledLabelTextStyle: typography.labelLarge.copyWith(
        color: colors.disabled,
        fontWeight: FontWeight.w600,
      ),
      disabledDescriptionTextStyle: typography.bodySmall.copyWith(
        color: colors.disabled,
      ),
      labelSpacing: theme.spacing.xs,
      childSpacing: theme.spacing.sm,
      horizontalSpacing: theme.spacing.sm + theme.spacing.xs,
    );
  }

  /// Estilo de texto aplicado ao rótulo no estado normal.
  final TextStyle labelTextStyle;

  /// Estilo de texto aplicado à descrição no estado normal.
  final TextStyle descriptionTextStyle;

  /// Estilo de texto aplicado à mensagem de erro (e ao rótulo em estado de erro).
  final TextStyle errorTextStyle;

  /// Estilo de texto aplicado ao rótulo quando desabilitado.
  final TextStyle disabledLabelTextStyle;

  /// Estilo de texto aplicado à descrição quando desabilitado.
  final TextStyle disabledDescriptionTextStyle;

  /// Espaçamento vertical entre os textos de rótulo, descrição e erro.
  final double labelSpacing;

  /// Espaçamento vertical entre rótulo/descrição e o filho no layout vertical.
  final double childSpacing;

  /// Espaçamento horizontal entre o controle e sua coluna de texto no layout horizontal.
  final double horizontalSpacing;

  /// Retorna uma cópia deste estilo com os campos informados substituídos.
  TrLabelStyle copyWith({
    TextStyle? labelTextStyle,
    TextStyle? descriptionTextStyle,
    TextStyle? errorTextStyle,
    TextStyle? disabledLabelTextStyle,
    TextStyle? disabledDescriptionTextStyle,
    double? labelSpacing,
    double? childSpacing,
    double? horizontalSpacing,
  }) {
    return TrLabelStyle(
      labelTextStyle: labelTextStyle ?? this.labelTextStyle,
      descriptionTextStyle: descriptionTextStyle ?? this.descriptionTextStyle,
      errorTextStyle: errorTextStyle ?? this.errorTextStyle,
      disabledLabelTextStyle:
          disabledLabelTextStyle ?? this.disabledLabelTextStyle,
      disabledDescriptionTextStyle:
          disabledDescriptionTextStyle ?? this.disabledDescriptionTextStyle,
      labelSpacing: labelSpacing ?? this.labelSpacing,
      childSpacing: childSpacing ?? this.childSpacing,
      horizontalSpacing: horizontalSpacing ?? this.horizontalSpacing,
    );
  }

  /// Interpola linearmente entre duas instâncias de [TrLabelStyle].
  static TrLabelStyle lerp(TrLabelStyle a, TrLabelStyle b, double t) {
    return TrLabelStyle(
      labelTextStyle:
          TextStyle.lerp(a.labelTextStyle, b.labelTextStyle, t) ??
          a.labelTextStyle,
      descriptionTextStyle:
          TextStyle.lerp(a.descriptionTextStyle, b.descriptionTextStyle, t) ??
          a.descriptionTextStyle,
      errorTextStyle:
          TextStyle.lerp(a.errorTextStyle, b.errorTextStyle, t) ??
          a.errorTextStyle,
      disabledLabelTextStyle:
          TextStyle.lerp(
            a.disabledLabelTextStyle,
            b.disabledLabelTextStyle,
            t,
          ) ??
          a.disabledLabelTextStyle,
      disabledDescriptionTextStyle:
          TextStyle.lerp(
            a.disabledDescriptionTextStyle,
            b.disabledDescriptionTextStyle,
            t,
          ) ??
          a.disabledDescriptionTextStyle,
      labelSpacing:
          lerpDouble(a.labelSpacing, b.labelSpacing, t) ?? a.labelSpacing,
      childSpacing:
          lerpDouble(a.childSpacing, b.childSpacing, t) ?? a.childSpacing,
      horizontalSpacing:
          lerpDouble(a.horizontalSpacing, b.horizontalSpacing, t) ??
          a.horizontalSpacing,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrLabelStyle &&
            other.labelTextStyle == labelTextStyle &&
            other.descriptionTextStyle == descriptionTextStyle &&
            other.errorTextStyle == errorTextStyle &&
            other.disabledLabelTextStyle == disabledLabelTextStyle &&
            other.disabledDescriptionTextStyle ==
                disabledDescriptionTextStyle &&
            other.labelSpacing == labelSpacing &&
            other.childSpacing == childSpacing &&
            other.horizontalSpacing == horizontalSpacing);
  }

  @override
  int get hashCode => Object.hash(
    labelTextStyle,
    descriptionTextStyle,
    errorTextStyle,
    disabledLabelTextStyle,
    disabledDescriptionTextStyle,
    labelSpacing,
    childSpacing,
    horizontalSpacing,
  );
}
