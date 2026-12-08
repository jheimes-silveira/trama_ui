import 'package:flutter/material.dart';
import 'package:trama_ui/src/components/header/tr_header_style.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icon_data.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Botão de ação projetado para prefixos e sufixos de [TrHeader].
class TrHeaderAction extends StatelessWidget {
  /// Cria um [TrHeaderAction].
  const TrHeaderAction({
    required this.icon,
    required this.onPress,
    this.semanticsLabel,
    super.key,
  });

  /// Cria uma ação padrão de voltar usando [TrIcons.arrowBack].
  const TrHeaderAction.back({
    required this.onPress,
    this.semanticsLabel = 'Voltar',
    super.key,
  }) : icon = TrIcons.arrowBack;

  /// Ícone renderizado dentro do botão de ação.
  final TrIconData icon;

  /// Callback invocado ao pressionar.
  final VoidCallback? onPress;

  /// Rótulo de acessibilidade anunciado para esta ação.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    return Semantics(
      button: true,
      enabled: onPress != null,
      label: semanticsLabel,
      child: TrTappable(
        onPress: onPress,
        child: Padding(
          padding: EdgeInsets.all(theme.spacing.xs),
          child: TrIcon(
            icon,
            size: 20,
            color: onPress != null
                ? theme.colors.onSurface
                : theme.colors.disabled,
          ),
        ),
      ),
    );
  }
}

/// Cabeçalho de navegação superior com suporte a layouts raiz (título alinhado
/// à esquerda + sufixos) e aninhado (título centralizado + prefixos + sufixos).
class TrHeader extends StatelessWidget implements PreferredSizeWidget {
  /// Cria um [TrHeader] raiz.
  const TrHeader({
    required this.title,
    this.suffixes = const <Widget>[],
    this.style,
    this.safeAreaTop = false,
    super.key,
  }) : prefixes = const <Widget>[],
       _isNested = false;

  /// Cria um [TrHeader] aninhado com ações de prefixo e sufixo.
  const TrHeader.nested({
    required this.title,
    this.prefixes = const <Widget>[],
    this.suffixes = const <Widget>[],
    this.style,
    this.safeAreaTop = false,
    super.key,
  }) : _isNested = true;

  /// Widget de título exibido no cabeçalho.
  final Widget title;

  /// Widgets de ação iniciais (usados por [TrHeader.nested]).
  final List<Widget> prefixes;

  /// Widgets de ação finais.
  final List<Widget> suffixes;

  /// Sobrescrita opcional de estilo. Usa [TrHeaderStyle.inherit] por padrão.
  final TrHeaderStyle? style;

  /// Indica se o espaçamento superior de área segura do sistema é aplicado.
  final bool safeAreaTop;

  final bool _isNested;

  @override
  Size get preferredSize => Size.fromHeight(style?.minHeight ?? 56);

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrHeaderStyle.inherit(theme);

    return Semantics(
      header: true,
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: effectiveStyle.backgroundColor,
          border: theme.borderWidth > 0
              ? Border(
                  bottom: BorderSide(
                    color: effectiveStyle.borderColor,
                    width: theme.borderWidth,
                  ),
                )
              : null,
        ),
        child: SafeArea(
          top: safeAreaTop,
          bottom: false,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: effectiveStyle.minHeight),
            child: Padding(
              padding: effectiveStyle.padding,
              child: _isNested
                  ? _buildNestedContent(effectiveStyle)
                  : _buildRootContent(effectiveStyle),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRootContent(TrHeaderStyle effectiveStyle) {
    return Row(
      children: [
        Expanded(
          child: DefaultTextStyle(
            style: effectiveStyle.rootTitleStyle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            child: title,
          ),
        ),
        if (suffixes.isNotEmpty) ...[
          SizedBox(width: effectiveStyle.actionSpacing),
          _ActionRow(
            actions: suffixes,
            spacing: effectiveStyle.actionSpacing,
          ),
        ],
      ],
    );
  }

  Widget _buildNestedContent(TrHeaderStyle effectiveStyle) {
    return Row(
      children: [
        if (prefixes.isNotEmpty) ...[
          _ActionRow(
            actions: prefixes,
            spacing: effectiveStyle.actionSpacing,
          ),
          SizedBox(width: effectiveStyle.actionSpacing),
        ],
        Expanded(
          child: Center(
            child: DefaultTextStyle(
              style: effectiveStyle.nestedTitleStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              child: title,
            ),
          ),
        ),
        if (suffixes.isNotEmpty) ...[
          SizedBox(width: effectiveStyle.actionSpacing),
          _ActionRow(
            actions: suffixes,
            spacing: effectiveStyle.actionSpacing,
          ),
        ],
      ],
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.actions,
    required this.spacing,
  });

  final List<Widget> actions;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < actions.length; i++) ...[
          if (i > 0) SizedBox(width: spacing),
          actions[i],
        ],
      ],
    );
  }
}
