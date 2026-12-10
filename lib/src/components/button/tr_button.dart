import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/button/tr_button_style.dart';
import 'package:trama_ui/src/components/progress/progress.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Botão interativo canônico com suporte a variantes semânticas [TrButtonVariant],
/// widgets opcionais à esquerda/direita, modo apenas ícone ([TrButton.icon]) e
/// estado [isLoading] integrado usando [TrProgress].
class TrButton extends StatelessWidget {
  /// Cria um [TrButton].
  ///
  /// Pelo menos [label] ou [child] deve ser fornecido.
  const TrButton({
    this.label,
    this.child,
    this.onPressed,
    this.onLongPress,
    this.variant = TrButtonVariant.primary,
    this.prefix,
    this.suffix,
    this.icon,
    this.isLoading = false,
    this.enabled = true,
    this.height,
    this.style,
    this.focusNode,
    this.autofocus = false,
    this.semanticsLabel,
    this.mainAxisSize = MainAxisSize.min,
    super.key,
  }) : _isIconOnly = false,
       assert(
         label != null || child != null,
         'Either label or child must be provided to TrButton',
       );

  /// Cria um [TrButton] compacto apenas com ícone.
  const TrButton.icon({
    required Widget this.child,
    this.onPressed,
    this.onLongPress,
    this.variant = TrButtonVariant.outline,
    this.isLoading = false,
    this.enabled = true,
    this.height,
    this.style,
    this.focusNode,
    this.autofocus = false,
    this.semanticsLabel,
    super.key,
  }) : label = null,
       prefix = null,
       suffix = null,
       icon = null,
       mainAxisSize = MainAxisSize.min,
       _isIconOnly = true;

  /// Rótulo de texto opcional renderizado dentro do botão.
  final String? label;

  /// Widget filho personalizado opcional renderizado dentro do botão.
  final Widget? child;

  /// Callback invocado quando o botão é tocado ou ativado via teclado.
  ///
  /// Bloqueado automaticamente enquanto [isLoading] for `true` ou [enabled] for `false`.
  final VoidCallback? onPressed;

  /// Callback opcional invocado ao pressionar e segurar.
  ///
  /// Bloqueado automaticamente enquanto [isLoading] for `true` ou [enabled] for `false`.
  final VoidCallback? onLongPress;

  /// Variante visual semântica (`primary`, `secondary`, `destructive`, `outline`,
  /// `ghost`, `text`).
  final TrButtonVariant variant;

  /// Widget opcional exibido antes do rótulo/filho principal.
  final Widget? prefix;

  /// Widget opcional exibido após o rótulo/filho principal.
  final Widget? suffix;

  /// Alias opcional para ícone inicial mantido por conveniência junto a [prefix].
  final Widget? icon;

  /// Quando `true`, exibe um indicador circular [TrProgress] e bloqueia
  /// [onPressed] e [onLongPress].
  final bool isLoading;

  /// Se o botão é interativo.
  final bool enabled;

  /// Sobrescrita explícita opcional de altura.
  final double? height;

  /// Sobrescrita opcional de estilo visual. O padrão é [TrButtonStyle.inherit].
  final TrButtonStyle? style;

  /// [FocusNode] externo opcional.
  final FocusNode? focusNode;

  /// Se este botão solicita foco automaticamente ao ser montado.
  final bool autofocus;

  /// Rótulo acessível opcional anunciado por leitores de tela.
  final String? semanticsLabel;

  /// Comportamento de dimensionamento horizontal da linha de conteúdo do botão.
  final MainAxisSize mainAxisSize;

  final bool _isIconOnly;

  bool get _isInteractive =>
      enabled && !isLoading && (onPressed != null || onLongPress != null);

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle =
        style ?? TrButtonStyle.inherit(theme, variant: variant);
    final effectiveHeight = height ?? effectiveStyle.minHeight;
    final leading = prefix ?? icon;

    return TrTappable(
      style: effectiveStyle.tappableStyle,
      borderRadius: effectiveStyle.borderRadius,
      focusNode: focusNode,
      autofocus: autofocus,
      enabled: _isInteractive,
      onPress: _isInteractive ? onPressed : null,
      onLongPress: _isInteractive ? onLongPress : null,
      semanticsButton: true,
      semanticsLabel: semanticsLabel ?? label,
      builder: (context, states, _) {
        final isDisabledVisual =
            !enabled ||
            (onPressed == null && onLongPress == null && !isLoading);
        final backgroundColor = isDisabledVisual
            ? effectiveStyle.disabledBackgroundColor
            : states.contains(WidgetState.pressed)
            ? effectiveStyle.pressedBackgroundColor
            : states.contains(WidgetState.hovered)
            ? effectiveStyle.hoverBackgroundColor
            : effectiveStyle.backgroundColor;

        final foregroundColor = isDisabledVisual
            ? effectiveStyle.disabledForegroundColor
            : effectiveStyle.foregroundColor;

        final borderColor = isDisabledVisual
            ? effectiveStyle.disabledBorderColor
            : effectiveStyle.borderColor;

        final Widget content;
        if (isLoading) {
          content = TrProgress.circular(
            size: effectiveStyle.progressSize,
            strokeWidth: effectiveStyle.progressStrokeWidth,
            style: TrProgressStyle.inherit(theme).copyWith(
              fillColor: foregroundColor,
              trackColor: foregroundColor.withValues(alpha: 0.25),
            ),
          );
        } else if (_isIconOnly) {
          content = child!;
        } else {
          content = Row(
            mainAxisSize: mainAxisSize,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (leading != null) ...<Widget>[
                leading,
                SizedBox(width: effectiveStyle.contentSpacing),
              ],
              if (child != null)
                Flexible(child: child!)
              else
                Flexible(
                  child: Text(
                    label!,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              if (suffix != null) ...<Widget>[
                SizedBox(width: effectiveStyle.contentSpacing),
                suffix!,
              ],
            ],
          );
        }

        return ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: effectiveHeight,
            minWidth: _isIconOnly ? effectiveHeight : 0.0,
          ),
          child: DecoratedBox(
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
            child: Padding(
              padding: _isIconOnly
                  ? effectiveStyle.iconPadding
                  : effectiveStyle.padding,
              child: Center(
                widthFactor: mainAxisSize == MainAxisSize.min ? 1.0 : null,
                heightFactor: 1.0,
                child: IconTheme.merge(
                  data: IconThemeData(
                    color: foregroundColor,
                    size: effectiveStyle.iconSize,
                  ),
                  child: DefaultTextStyle.merge(
                    style: effectiveStyle.textStyle.copyWith(
                      color: foregroundColor,
                    ),
                    child: content,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
