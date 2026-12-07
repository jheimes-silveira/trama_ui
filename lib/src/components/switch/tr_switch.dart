import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/label/label.dart';
import 'package:trama_ui/src/components/switch/tr_switch_style.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Um controle de alternância (switch) com composição opcional de [TrLabel],
/// [Semantics] acessível e interação completa por teclado/ponteiro via [TrTappable].
class TrSwitch extends StatelessWidget {
  /// Cria um [TrSwitch].
  const TrSwitch({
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

  /// Se o switch está atualmente ligado.
  final bool value;

  /// Chamado quando o usuário alterna o switch.
  ///
  /// Ignorado quando [enabled] é `false`.
  final ValueChanged<bool>? onChanged;

  /// Se o switch aceita interação do usuário.
  final bool enabled;

  /// Widget de rótulo opcional exibido ao lado do switch.
  final Widget? label;

  /// Texto auxiliar opcional exibido abaixo de [label].
  final Widget? description;

  /// Widget de erro de validação opcional exibido abaixo de [description].
  final Widget? error;

  /// Sobrescrita opcional de estilo visual. O padrão é [TrSwitchStyle.inherit].
  final TrSwitchStyle? style;

  /// [FocusNode] externo opcional.
  final FocusNode? focusNode;

  /// Se este switch solicita foco automaticamente ao ser montado.
  final bool autofocus;

  /// Rótulo de acessibilidade opcional anunciado por leitores de tela.
  final String? semanticsLabel;

  bool get _isInteractive => enabled && onChanged != null;

  void _handleToggle() {
    if (!_isInteractive) return;
    onChanged?.call(!value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrSwitchStyle.inherit(theme);
    final disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final hasError = error != null && enabled;
    final duration =
        disableAnimations ? Duration.zero : effectiveStyle.animationDuration;

    final trackColor = !enabled
        ? (value
              ? effectiveStyle.disabledActiveTrackColor
              : effectiveStyle.disabledInactiveTrackColor)
        : (value
              ? effectiveStyle.activeTrackColor
              : effectiveStyle.inactiveTrackColor);

    final thumbColor = enabled
        ? effectiveStyle.thumbColor
        : effectiveStyle.disabledThumbColor;

    final track = AnimatedContainer(
      duration: duration,
      width: effectiveStyle.trackWidth,
      height: effectiveStyle.trackHeight,
      padding: EdgeInsets.all(effectiveStyle.trackPadding),
      decoration: BoxDecoration(
        color: trackColor,
        borderRadius: theme.borderRadius.full,
      ),
      child: AnimatedAlign(
        duration: duration,
        curve: Curves.easeOutCubic,
        alignment: value ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          width: effectiveStyle.thumbSize,
          height: effectiveStyle.thumbSize,
          decoration: BoxDecoration(
            color: thumbColor,
            shape: BoxShape.circle,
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
            child: track,
          )
        : track;

    return Semantics(
      toggled: value,
      enabled: _isInteractive,
      label: semanticsLabel,
      child: TrTappable(
        style: effectiveStyle.tappableStyle,
        borderRadius: theme.borderRadius.full,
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

/// Um wrapper [FormField] que integra [TrSwitch] com o [Form] do Flutter.
class TrSwitchFormField extends FormField<bool> {
  /// Cria um [TrSwitchFormField].
  TrSwitchFormField({
    bool initialValue = false,
    super.onSaved,
    super.validator,
    super.autovalidateMode,
    super.enabled = true,
    ValueChanged<bool>? onChanged,
    Widget? label,
    Widget? description,
    TrSwitchStyle? style,
    FocusNode? focusNode,
    bool autofocus = false,
    String? semanticsLabel,
    super.key,
  }) : super(
         initialValue: initialValue,
         builder: (FormFieldState<bool> field) {
           return TrSwitch(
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
