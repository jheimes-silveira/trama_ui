import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/bottom_navigation_bar/tr_bottom_navigation_bar_style.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icon_data.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Item de destino para [TrBottomNavigationBar].
@immutable
final class TrBottomNavigationBarItem {
  /// Cria um [TrBottomNavigationBarItem].
  const TrBottomNavigationBarItem({
    required this.icon,
    required this.label,
    this.activeIcon,
    this.semanticsLabel,
    this.enabled = true,
  });

  /// Ícone exibido quando o destino não está selecionado.
  final TrIconData icon;

  /// Ícone opcional exibido quando o destino está selecionado.
  final TrIconData? activeIcon;

  /// Rótulo visível do destino.
  final String label;

  /// Sobrescrita opcional do rótulo de acessibilidade.
  final String? semanticsLabel;

  /// Se este destino pode ser selecionado.
  final bool enabled;
}

/// Barra de navegação inferior adaptada ao [TrTheme] com suporte a safe area,
/// renderização de [TrIcon], feedback de estado selecionado e [Semantics].
class TrBottomNavigationBar extends StatelessWidget {
  /// Cria uma [TrBottomNavigationBar].
  const TrBottomNavigationBar({
    required this.children,
    required this.index,
    this.onChange,
    this.style,
    this.safeAreaBottom = true,
    super.key,
  }) : assert(
         children.length >= 2,
         'TrBottomNavigationBar requires at least 2 items.',
       ),
       assert(
         index >= 0 && index < children.length,
         'TrBottomNavigationBar index must be within children bounds.',
       );

  /// Destinos renderizados ao longo da barra de navegação.
  final List<TrBottomNavigationBarItem> children;

  /// Índice do destino atualmente selecionado.
  final int index;

  /// Chamado quando o usuário seleciona um destino.
  final ValueChanged<int>? onChange;

  /// Sobrescrita opcional de estilo. O padrão é [TrBottomNavigationBarStyle.inherit].
  final TrBottomNavigationBarStyle? style;

  /// Se o preenchimento inferior de safe area do sistema é aplicado.
  final bool safeAreaBottom;

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = style ?? TrBottomNavigationBarStyle.inherit(theme);

    return Semantics(
      container: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: effectiveStyle.backgroundColor,
          border: theme.borderWidth > 0
              ? Border(
                  top: BorderSide(
                    color: effectiveStyle.borderColor,
                    width: theme.borderWidth,
                  ),
                )
              : null,
        ),
        child: SafeArea(
          top: false,
          bottom: safeAreaBottom,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: effectiveStyle.minHeight),
            child: Padding(
              padding: effectiveStyle.padding,
              child: Row(
                children: [
                  for (var i = 0; i < children.length; i++)
                    Expanded(
                      child: _TrBottomNavigationBarItemTile(
                        item: children[i],
                        selected: i == index,
                        style: effectiveStyle,
                        onTap: children[i].enabled && onChange != null
                            ? () => onChange!(i)
                            : null,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TrBottomNavigationBarItemTile extends StatelessWidget {
  const _TrBottomNavigationBarItemTile({
    required this.item,
    required this.selected,
    required this.style,
    required this.onTap,
  });

  final TrBottomNavigationBarItem item;
  final bool selected;
  final TrBottomNavigationBarStyle style;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final iconColor = selected
        ? style.selectedIconColor
        : style.unselectedIconColor;
    final labelStyle = selected
        ? style.selectedLabelStyle
        : style.unselectedLabelStyle;

    return Semantics(
      button: true,
      selected: selected,
      enabled: item.enabled && onTap != null,
      label: item.semanticsLabel ?? item.label,
      child: TrTappable(
        onPress: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: style.itemPadding,
          decoration: BoxDecoration(
            color: selected ? style.selectedIndicatorColor : Colors.transparent,
            borderRadius: style.borderRadius,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TrIcon(
                selected ? (item.activeIcon ?? item.icon) : item.icon,
                size: style.iconSize,
                color: iconColor,
              ),
              SizedBox(height: style.itemSpacing),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: labelStyle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
