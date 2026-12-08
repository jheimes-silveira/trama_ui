import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/label/label.dart';
import 'package:trama_ui/src/components/radio/tr_radio_style.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Controle de botão de rádio mutuamente exclusivo para selecionar um único valor [T]
/// de um grupo, com composição opcional de [TrLabel] e [Semantics] acessível.
class TrRadio<T> extends StatelessWidget {
  /// Cria um [TrRadio].
  const TrRadio({
    required this.value,
    required this.groupValue,
    this.onChanged,
    this.enabled = true,
    this.label,
    this.description,
    this.error,
    this.style,
    this.focusNode,
    this.autofocus = false,
    this.semanticsLabel,
    super.key,
  });

  /// O valor representado por esta opção de rádio.
  final T value;

  /// O valor atualmente selecionado para o grupo de rádio.
  final T? groupValue;

  /// Chamado com [value] quando esta opção é selecionada.
  ///
  /// Ignorado quando [enabled] é `false`.
  final ValueChanged<T>? onChanged;

  /// Indica se esta opção de rádio aceita interação do usuário.
  final bool enabled;

  /// Widget de rótulo opcional exibido ao lado do círculo de rádio.
  final Widget? label;

  /// Texto auxiliar opcional exibido abaixo de [label].
  final Widget? description;

  /// Widget de erro de validação opcional exibido abaixo de [description].
  final Widget? error;

  /// Substituição opcional de estilo visual. Por padrão usa [TrRadioStyle.inherit].
  final TrRadioStyle? style;

  /// [FocusNode] externo opcional.
  final FocusNode? focusNode;

  /// Indica se este botão de rádio solicita foco automaticamente ao ser montado.
  final bool autofocus;

  /// Rótulo acessível opcional anunciado por leitores de tela.
  final String? semanticsLabel;

  bool get _isSelected => value == groupValue;

  bool get _isInteractive => enabled && onChanged != null;

  void _handleSelect() {
    if (!_isInteractive) return;
    if (!_isSelected) {
      onChanged?.call(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrRadioStyle.inherit(theme);
    final disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final hasError = error != null && enabled;
    final selected = _isSelected;

    final backgroundColor = enabled
        ? effectiveStyle.backgroundColor
        : effectiveStyle.disabledBackgroundColor;

    final borderColor = !enabled
        ? effectiveStyle.disabledBorderColor
        : hasError
            ? effectiveStyle.errorBorderColor
            : selected
                ? effectiveStyle.selectedBorderColor
                : effectiveStyle.unselectedBorderColor;

    final dotColor = enabled
        ? effectiveStyle.dotColor
        : effectiveStyle.disabledDotColor;

    final circle = AnimatedContainer(
      duration: disableAnimations
          ? Duration.zero
          : effectiveStyle.animationDuration,
      width: effectiveStyle.size,
      height: effectiveStyle.size,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: effectiveStyle.borderWidth > 0
            ? Border.all(
                color: borderColor,
                width: effectiveStyle.borderWidth,
              )
            : null,
      ),
      child: Center(
        child: AnimatedScale(
          scale: selected ? 1.0 : 0.0,
          duration: disableAnimations
              ? Duration.zero
              : effectiveStyle.animationDuration,
          child: Container(
            width: effectiveStyle.dotSize,
            height: effectiveStyle.dotSize,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );

    final control = label != null || description != null || error != null
        ? TrLabel(
            axis: TrLabelAxis.horizontal,
            state: !enabled
                ? TrLabelState.disabled
                : hasError
                    ? TrLabelState.error
                    : TrLabelState.normal,
            label: label,
            description: description,
            error: error,
            style: effectiveStyle.labelStyle,
            child: circle,
          )
        : circle;

    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      enabled: _isInteractive,
      label: semanticsLabel,
      child: TrTappable(
        style: effectiveStyle.tappableStyle,
        borderRadius: theme.borderRadius.full,
        focusNode: focusNode,
        autofocus: autofocus,
        enabled: _isInteractive,
        selected: selected,
        onPress: _isInteractive ? _handleSelect : null,
        semanticsButton: false,
        builder: (context, states, _) => control,
      ),
    );
  }
}
