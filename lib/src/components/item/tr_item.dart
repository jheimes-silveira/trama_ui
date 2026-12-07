import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/_internal/internal.dart';
import 'package:trama_ui/src/components/item/tr_item_style.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Item fundamental de lista/menu que exibe [prefix], [title], [subtitle]
/// opcional, [details] e [suffix], suportando interação por ponteiro e teclado
/// via [TrTappable].
class TrItem extends StatelessWidget {
  /// Cria um [TrItem].
  const TrItem({
    required this.title,
    this.subtitle,
    this.details,
    this.prefix,
    this.suffix,
    this.onPress,
    this.onLongPress,
    this.enabled = true,
    this.selected = false,
    this.style,
    this.semanticsLabel,
    this.autofocus = false,
    this.focusNode,
    super.key,
  });

  /// Widget de rótulo principal.
  final Widget title;

  /// Linha secundária opcional exibida abaixo de [title].
  final Widget? subtitle;

  /// Widget opcional de metadados à direita renderizado antes de [suffix].
  final Widget? details;

  /// Widget opcional de ícone/avatar inicial.
  final Widget? prefix;

  /// Widget opcional de ícone/controle final.
  final Widget? suffix;

  /// Callback invocado ao tocar ou ativar pelo teclado (`Enter`/`Space`).
  final VoidCallback? onPress;

  /// Callback invocado em pressionamento longo.
  final VoidCallback? onLongPress;

  /// Indica se este item aceita interação do usuário.
  final bool enabled;

  /// Indica se este item está marcado como selecionado.
  final bool selected;

  /// Sobrescrita opcional de estilo. Usa [TrItemStyle.inherit] por padrão.
  final TrItemStyle? style;

  /// Rótulo acessível explícito opcional.
  final String? semanticsLabel;

  /// Indica se este item solicita foco automaticamente ao ser montado.
  final bool autofocus;

  /// [FocusNode] externo opcional repassado para [TrTappable].
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrItemStyle.inherit(theme);
    final isInteractive = onPress != null || onLongPress != null;

    if (!isInteractive) {
      final states = buildTrWidgetStates(
        selected: selected,
        disabled: !enabled,
      );
      return Semantics(
        container: true,
        enabled: enabled,
        selected: selected,
        label: semanticsLabel,
        child: _buildBody(effectiveStyle, states),
      );
    }

    return TrTappable(
      enabled: enabled,
      selected: selected,
      onPress: enabled ? onPress : null,
      onLongPress: enabled ? onLongPress : null,
      semanticsLabel: semanticsLabel,
      autofocus: autofocus,
      focusNode: focusNode,
      style: effectiveStyle.tappableStyle,
      borderRadius: effectiveStyle.borderRadius,
      builder: (context, states, _) => _buildBody(effectiveStyle, states),
    );
  }

  Widget _buildBody(TrItemStyle effectiveStyle, Set<WidgetState> states) {
    final background = effectiveStyle.resolveBackgroundColor(states);
    final foreground = effectiveStyle.resolveForegroundColor(states);
    final isDisabled = states.isDisabled;

    final titleStyle = effectiveStyle.titleTextStyle.copyWith(
      color: foreground,
    );
    final subtitleStyle = isDisabled
        ? effectiveStyle.subtitleTextStyle.copyWith(
            color: effectiveStyle.disabledForegroundColor,
          )
        : (states.isSelected
              ? effectiveStyle.subtitleTextStyle.copyWith(color: foreground)
              : effectiveStyle.subtitleTextStyle);
    final detailsStyle = isDisabled
        ? effectiveStyle.detailsTextStyle.copyWith(
            color: effectiveStyle.disabledForegroundColor,
          )
        : (states.isSelected
              ? effectiveStyle.detailsTextStyle.copyWith(color: foreground)
              : effectiveStyle.detailsTextStyle);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: effectiveStyle.borderRadius,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: effectiveStyle.minHeight),
        child: Padding(
          padding: effectiveStyle.padding,
          child: IconTheme.merge(
            data: IconThemeData(
              color: foreground,
              size: effectiveStyle.iconSize,
            ),
            child: Row(
              children: <Widget>[
                if (prefix != null) ...<Widget>[
                  prefix!,
                  SizedBox(width: effectiveStyle.prefixSpacing),
                ],
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      DefaultTextStyle.merge(
                        style: titleStyle,
                        child: title,
                      ),
                      if (subtitle != null) ...<Widget>[
                        SizedBox(height: effectiveStyle.subtitleSpacing),
                        DefaultTextStyle.merge(
                          style: subtitleStyle,
                          child: subtitle!,
                        ),
                      ],
                    ],
                  ),
                ),
                if (details != null) ...<Widget>[
                  SizedBox(width: effectiveStyle.suffixSpacing),
                  Flexible(
                    fit: FlexFit.loose,
                    child: DefaultTextStyle.merge(
                      style: detailsStyle,
                      child: details!,
                    ),
                  ),
                ],
                if (suffix != null) ...<Widget>[
                  SizedBox(width: effectiveStyle.suffixSpacing),
                  suffix!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
