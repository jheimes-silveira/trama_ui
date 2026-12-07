import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/divider/divider.dart';
import 'package:trama_ui/src/components/item_group/tr_item_group_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Agrupa uma lista de itens dentro de um contêiner de superfície com borda,
/// inserindo automaticamente `N - 1` [TrDivider]s entre `N` filhos e
/// renderizando zero divisores quando vazio ou com apenas um filho.
class TrItemGroup extends StatelessWidget {
  /// Cria um [TrItemGroup].
  const TrItemGroup({
    required this.children,
    this.style,
    this.label,
    this.description,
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

  /// Itens ordenados renderizados dentro do contêiner do grupo.
  final List<Widget> children;

  /// Sobrescrita opcional de estilo. Usa [TrItemGroupStyle.inherit] por padrão.
  final TrItemGroupStyle? style;

  /// Rótulo opcional renderizado acima do contêiner agrupado.
  final Widget? label;

  /// Texto auxiliar opcional renderizado abaixo do contêiner agrupado.
  final Widget? description;

  /// Indica se [TrDivider]s são inseridos entre filhos adjacentes.
  final bool showDividers;

  /// Altura máxima opcional da viewport que habilita rolagem sob demanda via
  /// [ListView.separated].
  final double? maxHeight;

  /// Controlador de rolagem opcional usado quando [maxHeight] é definido.
  final ScrollController? scrollController;

  /// Física de rolagem opcional usada quando [maxHeight] é definido.
  final ScrollPhysics? physics;

  /// Rótulo acessível opcional que descreve o grupo de itens.
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrItemGroupStyle.inherit(theme);
    final textDirection =
        Directionality.maybeOf(context) ?? TextDirection.ltr;
    final resolvedRadius = effectiveStyle.borderRadius.resolve(textDirection);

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
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: effectiveStyle.backgroundColor,
          borderRadius: resolvedRadius,
          border: effectiveStyle.borderWidth > 0 && children.isNotEmpty
              ? Border.all(
                  color: effectiveStyle.borderColor,
                  width: effectiveStyle.borderWidth,
                )
              : null,
        ),
        child: ClipRRect(
          borderRadius: resolvedRadius,
          child: groupContent,
        ),
      ),
    );

    final Widget result = (label == null && description == null)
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
              if (description != null) ...<Widget>[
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
