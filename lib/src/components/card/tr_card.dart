import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/card/tr_card_style.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Contêiner de superfície que agrupa informações relacionadas com [image],
/// [title], [subtitle] e corpo [child] opcionais, além de [onTap] interativo via [TrTappable].
class TrCard extends StatelessWidget {
  /// Cria um [TrCard].
  ///
  /// Pelo menos um entre [title], [subtitle], [image] ou [child] deve ser não nulo.
  const TrCard({
    this.title,
    this.subtitle,
    this.image,
    this.child,
    this.onTap,
    this.padding,
    this.elevation,
    this.style,
    this.semanticsLabel,
    super.key,
  }) : assert(
         title != null || subtitle != null || image != null || child != null,
         'TrCard requires at least one of title, subtitle, image, or child.',
       );

  /// Cria um [TrCard] não estruturado envolvendo [child] diretamente.
  const TrCard.raw({
    required Widget this.child,
    this.onTap,
    this.padding,
    this.elevation,
    this.style,
    this.semanticsLabel,
    super.key,
  }) : title = null,
       subtitle = null,
       image = null;

  /// Título principal opcional renderizado no topo do corpo do card.
  final Widget? title;

  /// Texto complementar opcional renderizado abaixo de [title].
  final Widget? subtitle;

  /// Mídia/imagem de cabeçalho opcional sem margens exibida acima do conteúdo com preenchimento.
  final Widget? image;

  /// Conteúdo principal do corpo opcional renderizado abaixo do cabeçalho/imagem.
  final Widget? child;

  /// Callback de toque opcional que torna o card inteiro interativo por teclado e
  /// ponteiro através de [TrTappable].
  final VoidCallback? onTap;

  /// Preenchimento interno opcional que sobrescreve [TrCardStyle.padding].
  final EdgeInsetsGeometry? padding;

  /// Sobrescrita opcional de elevação; passar `0` suprime as sombras.
  final double? elevation;

  /// Sobrescrita opcional de estilo. O padrão é [TrCardStyle.inherit].
  final TrCardStyle? style;

  /// Rótulo acessível opcional que descreve o card.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrCardStyle.inherit(theme);
    final effectivePadding = padding ?? effectiveStyle.padding;
    final textDirection = Directionality.maybeOf(context) ?? TextDirection.ltr;
    final resolvedRadius = effectiveStyle.borderRadius.resolve(textDirection);

    final hasHeader = title != null || subtitle != null;
    final hasBodySection = hasHeader || child != null;

    final Widget? paddedBody = hasBodySection
        ? Padding(
            padding: effectivePadding,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (title != null)
                  DefaultTextStyle.merge(
                    style: effectiveStyle.titleTextStyle,
                    child: title!,
                  ),
                if (title != null && subtitle != null)
                  SizedBox(height: effectiveStyle.titleSpacing),
                if (subtitle != null)
                  DefaultTextStyle.merge(
                    style: effectiveStyle.subtitleTextStyle,
                    child: subtitle!,
                  ),
                if (hasHeader && child != null)
                  SizedBox(height: effectiveStyle.contentSpacing),
                ?child,
              ],
            ),
          )
        : null;

    final Widget content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[?image, ?paddedBody],
    );

    final shadows = elevation == 0.0
        ? const <BoxShadow>[]
        : effectiveStyle.shadows;

    Widget buildSurface(Color backgroundColor) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: resolvedRadius,
          boxShadow: shadows,
          border: effectiveStyle.borderWidth > 0
              ? Border.all(
                  color: effectiveStyle.borderColor,
                  width: effectiveStyle.borderWidth,
                )
              : null,
        ),
        child: ClipRRect(
          borderRadius: resolvedRadius,
          // Material intermediário: permite que ListTile/InkWell filhos
          // pintem fundo e ink splashes sobre a superfície do card (o
          // DecoratedBox colorido acima esconderia esses efeitos).
          child: Material(color: Colors.transparent, child: content),
        ),
      );
    }

    if (onTap != null) {
      return TrTappable(
        onPress: onTap,
        style: effectiveStyle.tappableStyle,
        borderRadius: resolvedRadius,
        semanticsLabel: semanticsLabel,
        builder: (context, states, _) {
          final overlay = effectiveStyle.tappableStyle.overlayColor.resolve(
            states,
          );
          final surfaceColor = overlay.a > 0
              ? Color.alphaBlend(overlay, effectiveStyle.backgroundColor)
              : effectiveStyle.backgroundColor;
          return buildSurface(surfaceColor);
        },
      );
    }

    final decorated = buildSurface(effectiveStyle.backgroundColor);

    if (semanticsLabel != null) {
      return Semantics(
        container: true,
        label: semanticsLabel,
        child: decorated,
      );
    }

    return decorated;
  }
}
