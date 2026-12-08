import 'package:flutter/material.dart';
import 'package:trama_ui/src/components/checkbox/tr_checkbox_style.dart';
import 'package:trama_ui/src/components/label/label.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Controle de caixa de seleção booleano com composição opcional de [TrLabel],
/// [Semantics] acessível e interação completa por teclado/ponteiro via [TrTappable].
class TrCheckbox extends StatelessWidget {
  /// Cria um [TrCheckbox].
  const TrCheckbox({
    required this.value,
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

  /// Se a caixa de seleção está atualmente marcada.
  final bool value;

  /// Chamado quando o usuário alterna a caixa de seleção.
  ///
  /// Ignorado quando [enabled] é `false`.
  final ValueChanged<bool>? onChanged;

  /// Se a caixa de seleção aceita interação do usuário.
  final bool enabled;

  /// Widget de rótulo opcional exibido ao lado da caixa de seleção.
  final Widget? label;

  /// Texto auxiliar opcional exibido abaixo de [label].
  final Widget? description;

  /// Widget opcional de erro de validação exibido abaixo de [description].
  final Widget? error;

  /// Sobrescrita opcional de estilo visual. O padrão é [TrCheckboxStyle.inherit].
  final TrCheckboxStyle? style;

  /// [FocusNode] externo opcional.
  final FocusNode? focusNode;

  /// Se esta caixa de seleção solicita foco automaticamente ao ser montada.
  final bool autofocus;

  /// Rótulo acessível opcional anunciado por leitores de tela.
  final String? semanticsLabel;

  bool get _isInteractive => enabled && onChanged != null;

  void _handleToggle() {
    if (!_isInteractive) return;
    onChanged?.call(!value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrCheckboxStyle.inherit(theme);
    final disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final hasError = error != null && enabled;

    final backgroundColor = !enabled
        ? (value
              ? effectiveStyle.disabledCheckedBackgroundColor
              : effectiveStyle.disabledUncheckedBackgroundColor)
        : (value
              ? effectiveStyle.checkedBackgroundColor
              : effectiveStyle.uncheckedBackgroundColor);

    final borderColor = !enabled
        ? effectiveStyle.disabledBorderColor
        : hasError
            ? effectiveStyle.errorBorderColor
            : value
                ? effectiveStyle.checkedBorderColor
                : effectiveStyle.borderColor;

    final checkColor = enabled
        ? effectiveStyle.checkColor
        : effectiveStyle.disabledCheckColor;

    final box = AnimatedContainer(
      duration: disableAnimations
          ? Duration.zero
          : effectiveStyle.animationDuration,
      width: effectiveStyle.size,
      height: effectiveStyle.size,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: effectiveStyle.borderRadius,
        border: effectiveStyle.borderWidth > 0
            ? Border.all(
                color: borderColor,
                width: effectiveStyle.borderWidth,
              )
            : null,
      ),
      child: value
          ? Center(
              child: Icon(
                Icons.check,
                size: effectiveStyle.size * 0.72,
                color: checkColor,
              ),
            )
          : null,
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
            child: box,
          )
        : box;

    return Semantics(
      checked: value,
      enabled: _isInteractive,
      label: semanticsLabel,
      child: TrTappable(
        style: effectiveStyle.tappableStyle,
        borderRadius: effectiveStyle.borderRadius,
        focusNode: focusNode,
        autofocus: autofocus,
        enabled: _isInteractive,
        onPress: _isInteractive ? _handleToggle : null,
        semanticsButton: false,
        builder: (context, states, _) => control,
      ),
    );
  }
}

/// Wrapper de [FormField] que integra [TrCheckbox] ao [Form] do Flutter.
class TrCheckboxFormField extends FormField<bool> {
  /// Cria um [TrCheckboxFormField].
  TrCheckboxFormField({
    bool initialValue = false,
    super.onSaved,
    super.validator,
    super.autovalidateMode,
    super.enabled = true,
    ValueChanged<bool>? onChanged,
    Widget? label,
    Widget? description,
    TrCheckboxStyle? style,
    FocusNode? focusNode,
    bool autofocus = false,
    String? semanticsLabel,
    super.key,
  }) : super(
         initialValue: initialValue,
         builder: (FormFieldState<bool> field) {
           return TrCheckbox(
             value: field.value ?? false,
             enabled: enabled,
             label: label,
             description: description,
             error: field.errorText != null ? Text(field.errorText!) : null,
             style: style,
             focusNode: focusNode,
             autofocus: autofocus,
             semanticsLabel: semanticsLabel,
             onChanged: enabled
                 ? (next) {
                     field.didChange(next);
                     onChanged?.call(next);
                   }
                 : null,
           );
         },
       );
}
