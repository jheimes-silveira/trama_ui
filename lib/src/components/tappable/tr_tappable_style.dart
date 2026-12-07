import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/_internal/internal.dart';
import 'package:trama_ui/src/components/focused_outline/focused_outline.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Configuração visual, de cursor e de feedback para [TrTappable].
@immutable
final class TrTappableStyle {
  /// Cria um [TrTappableStyle].
  const TrTappableStyle({
    required this.cursor,
    required this.overlayColor,
    required this.borderRadius,
    required this.focusedOutlineStyle,
    this.pressedScale = 0.97,
    this.pressedEnterDuration = const Duration(milliseconds: 100),
    this.pressedExitDuration = const Duration(milliseconds: 150),
  }) : assert(
         pressedScale > 0.0 && pressedScale <= 1.0,
         'pressedScale must be in (0.0, 1.0]',
       );

  /// Deriva um [TrTappableStyle] a partir de [theme].
  factory TrTappableStyle.inherit(TrTheme theme) {
    return TrTappableStyle(
      cursor: trWidgetStateProperty<MouseCursor>(
        defaultValue: SystemMouseCursors.click,
        disabled: SystemMouseCursors.basic,
      ),
      overlayColor: trWidgetStateProperty<Color>(
        defaultValue: const Color(0x00000000),
        hovered: theme.colors.highlightColor,
        pressed: theme.colors.splashColor,
      ),
      borderRadius: theme.borderRadius.sm,
      focusedOutlineStyle: TrFocusedOutlineStyle.inherit(theme),
    );
  }

  /// Cursor do mouse resolvido entre os [WidgetState]s.
  final WidgetStateProperty<MouseCursor> cursor;

  /// Cor de destaque de fundo resolvida entre os [WidgetState]s quando nenhum
  /// `builder` personalizado é fornecido.
  final WidgetStateProperty<Color> overlayColor;

  /// Raio de borda usado para a sobreposição de hover/pressão e fallback do contorno de foco.
  final BorderRadiusGeometry borderRadius;

  /// Estilo passado ao [TrFocusedOutline] integrado.
  final TrFocusedOutlineStyle focusedOutlineStyle;

  /// Fator de escala aplicado ao pressionar em tappables animados.
  final double pressedScale;

  /// Duração da transição ao entrar no estado pressionado.
  final Duration pressedEnterDuration;

  /// Duração da transição ao sair do estado pressionado.
  final Duration pressedExitDuration;

  /// Retorna uma cópia deste estilo com os campos fornecidos substituídos.
  TrTappableStyle copyWith({
    WidgetStateProperty<MouseCursor>? cursor,
    WidgetStateProperty<Color>? overlayColor,
    BorderRadiusGeometry? borderRadius,
    TrFocusedOutlineStyle? focusedOutlineStyle,
    double? pressedScale,
    Duration? pressedEnterDuration,
    Duration? pressedExitDuration,
  }) {
    return TrTappableStyle(
      cursor: cursor ?? this.cursor,
      overlayColor: overlayColor ?? this.overlayColor,
      borderRadius: borderRadius ?? this.borderRadius,
      focusedOutlineStyle: focusedOutlineStyle ?? this.focusedOutlineStyle,
      pressedScale: pressedScale ?? this.pressedScale,
      pressedEnterDuration: pressedEnterDuration ?? this.pressedEnterDuration,
      pressedExitDuration: pressedExitDuration ?? this.pressedExitDuration,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is TrTappableStyle &&
            other.cursor == cursor &&
            other.overlayColor == overlayColor &&
            other.borderRadius == borderRadius &&
            other.focusedOutlineStyle == focusedOutlineStyle &&
            other.pressedScale == pressedScale &&
            other.pressedEnterDuration == pressedEnterDuration &&
            other.pressedExitDuration == pressedExitDuration);
  }

  @override
  int get hashCode => Object.hash(
    cursor,
    overlayColor,
    borderRadius,
    focusedOutlineStyle,
    pressedScale,
    pressedEnterDuration,
    pressedExitDuration,
  );
}
