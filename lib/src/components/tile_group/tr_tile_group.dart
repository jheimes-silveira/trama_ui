import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/divider/divider.dart';
import 'package:trama_ui/src/components/tile/tile.dart';
import 'package:trama_ui/src/components/tile_group/tr_tile_group_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Agrupa uma lista de tiles dentro de um contêiner de superfície com borda,
/// inserindo automaticamente `N - 1` [TrDivider]s entre `N` filhos e renderizando
/// zero divisores quando vazio ou contendo apenas um filho.
class TrTileGroup extends StatelessWidget {
  /// Cria um [TrTileGroup].
  const TrTileGroup({
    required this.children,
    this.style,
    this.label,
    this.description,
    this.error,
    this.showDividers = true,
    this.maxHeight,
    this.scrollController,
    this.physics,
    this.semanticsLabel,
    super.key,
  }) : assert(
         maxHeight == null || maxHeight > 0.0,
         'maxHeight must be strictly positive when specified',
       );

  /// Tiles ordenados renderizados dentro do contêiner do grupo.
  final List<Widget> children;

  /// Sobrescrita opcional de estilo. O padrão é [TrTileGroupStyle.inherit].
  final TrTileGroupStyle? style;

  /// Rótulo opcional renderizado acima do contêiner agrupado.
  final Widget? label;

  /// Texto auxiliar opcional renderizado abaixo do contêiner agrupado.
  final Widget? description;

  /// Mensagem de erro opcional renderizada abaixo do contêiner agrupado.
  final Widget? error;

  /// Se [TrDivider]s são inseridos entre filhos adjacentes.
  final bool showDividers;

  /// Altura máxima opcional da viewport que habilita rolagem preguiçosa via
  /// [ListView.separated].
  final double? maxHeight;

  /// Controlador de rolagem opcional usado quando [maxHeight] está definido.
  final ScrollController? scrollController;

  /// Física de rolagem opcional usada quando [maxHeight] está definido.
  final ScrollPhysics? physics;

  /// Rótulo de acessibilidade opcional descrevendo o grupo de tiles.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrTileGroupStyle.inherit(theme);
    final textDirection = Directionality.maybeOf(context) ?? TextDirection.ltr;
    final resolvedRadius = effectiveStyle.borderRadius.resolve(textDirection);
    final hasError = error != null;

    final Widget groupContent;
    if (children.isEmpty) {
      groupContent = const SizedBox.shrink();
    } else if (maxHeight != null) {
      groupContent = ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight!),
        child: ListView.separated(
          controller: scrollController,
          physics: physics,
          shrinkWrap: true,
          padding: effectiveStyle.padding,
          itemCount: children.length,
          itemBuilder: (context, index) => children[index],
          separatorBuilder: (context, index) => showDividers
              ? TrDivider(style: effectiveStyle.dividerStyle)
              : const SizedBox.shrink(),
        ),
      );
    } else {
      groupContent = Padding(
        padding: effectiveStyle.padding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            for (var i = 0; i < children.length; i++) ...<Widget>[
              children[i],
              if (showDividers && i < children.length - 1)
                TrDivider(style: effectiveStyle.dividerStyle),
            ],
          ],
        ),
      );
    }

    final Widget container = FocusTraversalGroup(
      child: TrTileGroupScope(
        grouped: true,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: effectiveStyle.backgroundColor,
            borderRadius: resolvedRadius,
            border: effectiveStyle.borderWidth > 0 && children.isNotEmpty
                ? Border.all(
                    color: hasError
                        ? effectiveStyle.errorBorderColor
                        : effectiveStyle.borderColor,
                    width: effectiveStyle.borderWidth,
                  )
                : null,
          ),
          child: ClipRRect(borderRadius: resolvedRadius, child: groupContent),
        ),
      ),
    );

    final Widget result = (label == null && description == null && !hasError)
        ? container
        : Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              if (label != null) ...<Widget>[
                DefaultTextStyle.merge(
                  style: effectiveStyle.labelTextStyle,
                  child: label!,
                ),
                SizedBox(height: effectiveStyle.headerSpacing),
              ],
              container,
              if (hasError) ...<Widget>[
                SizedBox(height: effectiveStyle.footerSpacing),
                DefaultTextStyle.merge(
                  style: effectiveStyle.errorTextStyle,
                  child: error!,
                ),
              ] else if (description != null) ...<Widget>[
                SizedBox(height: effectiveStyle.footerSpacing),
                DefaultTextStyle.merge(
                  style: effectiveStyle.descriptionTextStyle,
                  child: description!,
                ),
              ],
            ],
          );

    if (semanticsLabel != null) {
      return Semantics(
        container: true,
        label: semanticsLabel,
        child: result,
      );
    }

    return result;
  }
}
