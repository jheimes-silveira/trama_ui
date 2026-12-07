import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/_internal/internal.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/components/tile/tr_tile_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Escopo herdado que indica se um [TrTile] está sendo renderizado dentro de
/// um contêiner agrupado como `TrTileGroup`.
class TrTileGroupScope extends InheritedWidget {
  /// Cria um [TrTileGroupScope].
  const TrTileGroupScope({
    required this.grouped,
    required super.child,
    super.key,
  });

  /// Se os widgets [TrTile] descendentes devem suprimir sua própria borda externa.
  final bool grouped;

  /// Retorna se o [TrTileGroupScope] ancestral mais próximo marca os tiles como
  /// agrupados.
  static bool isGrouped(BuildContext context) {
    return context
            .dependOnInheritedWidgetOfExactType<TrTileGroupScope>()
            ?.grouped ??
        false;
  }

  @override
  bool updateShouldNotify(TrTileGroupScope oldWidget) =>
      grouped != oldWidget.grouped;
}

/// Tile de lista interativo que exibe [prefix], [title], [subtitle] opcional,
/// [details] e [suffix], construído sobre [TrTappable] com suporte completo
/// a teclado e [Semantics].
class TrTile extends StatelessWidget {
  /// Cria um [TrTile].
  const TrTile({
    required this.title,
    this.subtitle,
    this.details,
    this.prefix,
    this.suffix,
    this.onPress,
    this.onLongPress,
    this.enabled = true,
    this.selected = false,
    this.checked,
    this.style,
    this.semanticsLabel,
    this.autofocus = false,
    this.focusNode,
    super.key,
  });

  /// Widget de rótulo primário.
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

  /// Callback invocado em pressão longa.
  final VoidCallback? onLongPress;

  /// Se este tile aceita interação do usuário.
  final bool enabled;

  /// Se este tile está marcado como selecionado.
  final bool selected;

  /// Estado semântico opcional de marcado (usado por grupos de tiles selecionáveis).
  final bool? checked;

  /// Sobrescrita opcional de estilo. O padrão é [TrTileStyle.inherit].
  final TrTileStyle? style;

  /// Rótulo explícito opcional de acessibilidade.
  final String? semanticsLabel;

  /// Se este tile solicita foco automaticamente ao ser montado.
  final bool autofocus;

  /// [FocusNode] externo opcional encaminhado para [TrTappable].
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrTileStyle.inherit(theme);
    final grouped = TrTileGroupScope.isGrouped(context);
    final isInteractive = onPress != null || onLongPress != null;
    final effectiveBorderRadius = grouped
        ? BorderRadius.zero
        : effectiveStyle.borderRadius;

    Widget content;
    if (!isInteractive) {
      final states = buildTrWidgetStates(
        selected: selected,
        disabled: !enabled,
      );
      content = Semantics(
        container: true,
        enabled: enabled,
        selected: selected,
        checked: checked,
        label: semanticsLabel,
        child: _buildBody(effectiveStyle, states, grouped),
      );
    } else {
      content = TrTappable(
        enabled: enabled,
        selected: selected,
        onPress: enabled ? onPress : null,
        onLongPress: enabled ? onLongPress : null,
        semanticsLabel: semanticsLabel,
        autofocus: autofocus,
        focusNode: focusNode,
        style: effectiveStyle.tappableStyle,
        borderRadius: effectiveBorderRadius,
        builder: (context, states, _) =>
            _buildBody(effectiveStyle, states, grouped),
      );

      if (checked != null) {
        content = Semantics(checked: checked, child: content);
      }
    }

    return content;
  }

  Widget _buildBody(
    TrTileStyle effectiveStyle,
    Set<WidgetState> states,
    bool grouped,
  ) {
    final background = effectiveStyle.resolveBackgroundColor(states);
    final foreground = effectiveStyle.resolveForegroundColor(states);
    final borderColor = effectiveStyle.resolveBorderColor(states);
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
        borderRadius: grouped ? BorderRadius.zero : effectiveStyle.borderRadius,
        border: !grouped && effectiveStyle.borderWidth > 0
            ? Border.all(color: borderColor, width: effectiveStyle.borderWidth)
            : null,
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
                      DefaultTextStyle.merge(style: titleStyle, child: title),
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
                  DefaultTextStyle.merge(style: detailsStyle, child: details!),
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
