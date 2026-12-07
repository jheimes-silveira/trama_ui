import 'package:flutter/material.dart';
import 'package:trama_ui/src/components/breadcrumb/tr_breadcrumb_style.dart';
import 'package:trama_ui/src/components/popover/popover.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Uma única entrada dentro de [TrBreadcrumb].
@immutable
final class TrBreadcrumbItem {
  /// Cria um item de breadcrumb padrão.
  const TrBreadcrumbItem({
    required this.child,
    this.current = false,
    this.onPress,
    this.semanticsLabel,
  }) : collapsedItems = null;

  /// Cria um item de breadcrumb recolhido (`...`) que abre um [TrPopover]
  /// contendo [items].
  const TrBreadcrumbItem.collapsed({
    required List<TrBreadcrumbItem> items,
    this.semanticsLabel,
  }) : child = const Text('...'),
       current = false,
       onPress = null,
       collapsedItems = items;

  /// Conteúdo visível deste item.
  final Widget child;

  /// Se este item representa a localização ativa/atual.
  final bool current;

  /// Callback opcional invocado quando o item é pressionado.
  final VoidCallback? onPress;

  /// Sobrescrita opcional do rótulo de acessibilidade.
  final String? semanticsLabel;

  /// Itens ocultos exibidos dentro de um [TrPopover] quando recolhido.
  final List<TrBreadcrumbItem>? collapsedItems;

  /// Se este item é um acionador de popover recolhido.
  bool get isCollapsed => collapsedItems != null;
}

/// Trilha hierárquica de breadcrumb com suporte a separadores personalizados,
/// itens intermediários recolhidos via [TrPopover] e callbacks por item.
class TrBreadcrumb extends StatelessWidget {
  /// Cria um [TrBreadcrumb].
  const TrBreadcrumb({
    required this.children,
    this.divider,
    this.style,
    super.key,
  });

  /// Itens de breadcrumb ordenados da raiz até a localização atual.
  final List<TrBreadcrumbItem> children;

  /// Widget separador personalizado opcional colocado entre os itens.
  final Widget? divider;

  /// Sobrescrita opcional de estilo. O padrão é [TrBreadcrumbStyle.inherit].
  final TrBreadcrumbStyle? style;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrBreadcrumbStyle.inherit(theme);
    final effectiveDivider =
        divider ??
        TrIcon(
          TrIcons.chevronRight,
          size: effectiveStyle.separatorSize,
          color: effectiveStyle.separatorColor,
        );

    return Semantics(
      container: true,
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: effectiveStyle.separatorSpacing,
        runSpacing: effectiveStyle.separatorSpacing,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              ExcludeSemantics(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: effectiveStyle.separatorSpacing / 2,
                  ),
                  child: effectiveDivider,
                ),
              ),
            _TrBreadcrumbItemWidget(
              item: children[i],
              isLast: i == children.length - 1,
              style: effectiveStyle,
            ),
          ],
        ],
      ),
    );
  }
}

class _TrBreadcrumbItemWidget extends StatelessWidget {
  const _TrBreadcrumbItemWidget({
    required this.item,
    required this.isLast,
    required this.style,
  });

  final TrBreadcrumbItem item;
  final bool isLast;
  final TrBreadcrumbStyle style;

  @override
  Widget build(BuildContext context) {
    if (item.isCollapsed) {
      final hidden = item.collapsedItems!;
      return TrPopover(
        popoverBuilder: (context, controller) {
          return IntrinsicWidth(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final hiddenItem in hidden)
                  TrTappable(
                    onPress: hiddenItem.onPress == null
                        ? null
                        : () {
                            controller.hide();
                            hiddenItem.onPress!();
                          },
                    child: Padding(
                      padding: style.itemPadding,
                      child: DefaultTextStyle(
                        style: style.itemTextStyle,
                        child: hiddenItem.child,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
        builder: (context, controller, child) {
          return Semantics(
            button: true,
            label: item.semanticsLabel ?? 'Mais itens de navegação',
            child: TrTappable(
              onPress: controller.toggle,
              child: Padding(
                padding: style.itemPadding,
                child: DefaultTextStyle(
                  style: style.itemTextStyle,
                  child: item.child,
                ),
              ),
            ),
          );
        },
      );
    }

    final isCurrent = item.current || (isLast && item.onPress == null);
    final textStyle = isCurrent
        ? style.currentItemTextStyle
        : style.itemTextStyle;

    final content = Padding(
      padding: style.itemPadding,
      child: DefaultTextStyle(
        style: textStyle,
        child: item.child,
      ),
    );

    if (item.onPress == null || isCurrent) {
      return Semantics(
        label: item.semanticsLabel,
        selected: isCurrent,
        child: content,
      );
    }

    return Semantics(
      button: true,
      label: item.semanticsLabel,
      child: TrTappable(
        onPress: item.onPress,
        child: content,
      ),
    );
  }
}
