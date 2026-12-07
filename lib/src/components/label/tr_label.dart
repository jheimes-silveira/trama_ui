import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/label/tr_label_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Orientação de layout para [TrLabel].
enum TrLabelAxis {
  /// Posiciona o controle de formulário em linha ao lado do rótulo, descrição e erro.
  horizontal,

  /// Posiciona o rótulo acima do controle de formulário, com descrição e erro abaixo.
  vertical,
}

/// Estado visual para [TrLabel].
enum TrLabelState {
  /// Estado interativo padrão.
  normal,

  /// Estado de erro de validação destacando o rótulo e a mensagem de erro.
  error,

  /// Estado desabilitado esmaecendo o texto do rótulo e da descrição.
  disabled,
}

/// Primitiva de rótulo de campo de formulário que combina [label], [description]
/// opcional, mensagem [error] opcional e o controle de formulário [child].
///
/// Reutilizada em componentes de formulário (`TrCheckbox`, `TrRadio`, `TrSwitch`,
/// `TrSlider`, `TrOtpField`, campos de texto e seletores).
class TrLabel extends StatelessWidget {
  /// Cria um [TrLabel].
  const TrLabel({
    required this.child,
    this.axis = TrLabelAxis.vertical,
    this.state = TrLabelState.normal,
    this.label,
    this.description,
    this.error,
    this.style,
    this.expands = false,
    super.key,
  });

  /// Direção do layout (`vertical` para entradas, `horizontal` para alternadores/caixas de seleção).
  final TrLabelAxis axis;

  /// Estado visual (`normal`, `error` ou `disabled`).
  final TrLabelState state;

  /// Widget de rótulo principal que descreve o controle de formulário.
  final Widget? label;

  /// Texto auxiliar secundário que fornece contexto adicional.
  final Widget? description;

  /// Mensagem de erro de validação renderizada quando presente.
  final Widget? error;

  /// O controle de formulário envolvido por este rótulo.
  final Widget child;

  /// Sobrescrita opcional de estilo visual. Usa [TrLabelStyle.inherit] por padrão.
  final TrLabelStyle? style;

  /// Indica se o contêiner do rótulo se expande para preencher a largura horizontal disponível.
  final bool expands;

  TrLabelState get _effectiveState {
    if (state == TrLabelState.disabled) {
      return TrLabelState.disabled;
    }
    if (state == TrLabelState.error || error != null) {
      return TrLabelState.error;
    }
    return TrLabelState.normal;
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrLabelStyle.inherit(theme);
    final resolvedState = _effectiveState;

    final labelStyle = switch (resolvedState) {
      TrLabelState.normal => effectiveStyle.labelTextStyle,
      TrLabelState.error => effectiveStyle.labelTextStyle.copyWith(
        color: effectiveStyle.errorTextStyle.color,
      ),
      TrLabelState.disabled => effectiveStyle.disabledLabelTextStyle,
    };

    final descriptionStyle = switch (resolvedState) {
      TrLabelState.normal || TrLabelState.error =>
        effectiveStyle.descriptionTextStyle,
      TrLabelState.disabled => effectiveStyle.disabledDescriptionTextStyle,
    };

    final Widget? styledLabel = label == null
        ? null
        : DefaultTextStyle.merge(style: labelStyle, child: label!);

    final Widget? styledDescription = description == null
        ? null
        : DefaultTextStyle.merge(style: descriptionStyle, child: description!);

    final Widget? styledError =
        error == null || resolvedState == TrLabelState.disabled
            ? null
            : DefaultTextStyle.merge(
                style: effectiveStyle.errorTextStyle,
                child: Semantics(liveRegion: true, child: error!),
              );

    return switch (axis) {
      TrLabelAxis.vertical => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
            expands ? CrossAxisAlignment.stretch : CrossAxisAlignment.start,
        children: <Widget>[
          if (styledLabel != null) ...<Widget>[
            styledLabel,
            SizedBox(height: effectiveStyle.childSpacing),
          ],
          child,
          if (styledDescription != null) ...<Widget>[
            SizedBox(height: effectiveStyle.labelSpacing),
            styledDescription,
          ],
          if (styledError != null) ...<Widget>[
            SizedBox(height: effectiveStyle.labelSpacing),
            styledError,
          ],
        ],
      ),
      TrLabelAxis.horizontal => Row(
        mainAxisSize: expands ? MainAxisSize.max : MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          child,
          if (styledLabel != null ||
              styledDescription != null ||
              styledError != null) ...<Widget>[
            SizedBox(width: effectiveStyle.horizontalSpacing),
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  ?styledLabel,
                  if (styledDescription != null) ...<Widget>[
                    if (styledLabel != null)
                      SizedBox(height: effectiveStyle.labelSpacing),
                    styledDescription,
                  ],
                  if (styledError != null) ...<Widget>[
                    if (styledLabel != null || styledDescription != null)
                      SizedBox(height: effectiveStyle.labelSpacing),
                    styledError,
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    };
  }
}
