import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/badge/tr_badge_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Pílula compacta de status/categoria que exibe um rótulo e ícones opcionais
/// à esquerda ou à direita estilizados com [TrTheme].
class TrBadge extends StatelessWidget {
  /// Cria um [TrBadge].
  const TrBadge({
    required this.child,
    this.variant = TrBadgeVariant.primary,
    this.style,
    this.leading,
    this.trailing,
    this.semanticsLabel,
    super.key,
  });

  /// Cria um [TrBadge] com [TrBadgeVariant.secondary].
  const TrBadge.secondary({
    required this.child,
    this.style,
    this.leading,
    this.trailing,
    this.semanticsLabel,
    super.key,
  }) : variant = TrBadgeVariant.secondary;

  /// Cria um [TrBadge] com [TrBadgeVariant.destructive].
  const TrBadge.destructive({
    required this.child,
    this.style,
    this.leading,
    this.trailing,
    this.semanticsLabel,
    super.key,
  }) : variant = TrBadgeVariant.destructive;

  /// Cria um [TrBadge] com [TrBadgeVariant.outline].
  const TrBadge.outline({
    required this.child,
    this.style,
    this.leading,
    this.trailing,
    this.semanticsLabel,
    super.key,
  }) : variant = TrBadgeVariant.outline;

  /// Conteúdo principal (normalmente um `Text` curto) exibido dentro do badge.
  final Widget child;

  /// Variante semântica que controla os tokens de fundo, borda e primeiro plano.
  final TrBadgeVariant variant;

  /// Sobrescrita opcional de estilo. O padrão é [TrBadgeStyle.inherit].
  final TrBadgeStyle? style;

  /// Widget opcional de ícone/indicador à esquerda.
  final Widget? leading;

  /// Widget opcional de ícone/indicador à direita.
  final Widget? trailing;

  /// Rótulo acessível explícito opcional para leitores de tela.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle =
        style ?? TrBadgeStyle.inherit(theme, variant: variant);

    return Semantics(
      container: true,
      label: semanticsLabel,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: effectiveStyle.backgroundColor,
          borderRadius: effectiveStyle.borderRadius,
          border: effectiveStyle.borderWidth > 0
              ? Border.all(
                  color: effectiveStyle.borderColor,
                  width: effectiveStyle.borderWidth,
                )
              : null,
        ),
        child: Padding(
          padding: effectiveStyle.padding,
          child: DefaultTextStyle.merge(
            style: effectiveStyle.textStyle,
            child: IconTheme.merge(
              data: IconThemeData(
                color: effectiveStyle.foregroundColor,
                size: effectiveStyle.iconSize,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (leading != null) ...<Widget>[
                    leading!,
                    SizedBox(width: effectiveStyle.spacing),
                  ],
                  Flexible(child: child),
                  if (trailing != null) ...<Widget>[
                    SizedBox(width: effectiveStyle.spacing),
                    trailing!,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
