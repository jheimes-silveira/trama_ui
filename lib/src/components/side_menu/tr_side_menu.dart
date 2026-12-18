import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/iconography/iconography.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:trama_ui/src/tokens/tr_colors.dart';

/// Modo de exibição do menu lateral.
enum SideMenuDisplayMode { auto, open, compact }

/// Controlador nativo e leve de página ativa para [TrSideMenu].
class SideMenuController extends ChangeNotifier {
  SideMenuController({int initialPage = 0}) : _currentIndex = initialPage;

  int _currentIndex;

  /// Índice da página atualmente selecionada.
  int get currentIndex => _currentIndex;

  /// Altera a página ativa para [index].
  void changePage(int index) {
    if (_currentIndex == index) return;
    _currentIndex = index;
    notifyListeners();
  }

  /// Alias de [changePage] mantido para compatibilidade.
  void goTo(int index) => changePage(index);
}

/// Definição de item para [TrSideMenu].
class SideMenuItem {
  const SideMenuItem({
    this.key,
    this.title,
    this.icon,
    this.iconWidget,
    this.badge,
    this.trailing,
    this.onTap,
    this.builder,
  });

  final Key? key;
  final String? title;
  final Icon? icon;
  final Widget? iconWidget;
  final Widget? badge;
  final Widget? trailing;
  final void Function(int index, SideMenuController controller)? onTap;
  final Widget Function(BuildContext context, SideMenuDisplayMode displayMode)?
  builder;
}

/// Wrapper de menu lateral nativo com tematização do Trama UI.
@Deprecated('Use TrSidebar instead. Will be removed in a future major version.')
class TrSideMenu extends StatefulWidget {
  const TrSideMenu({
    required this.controller,
    required this.items,
    super.key,
    this.title,
    this.footer,
    this.showToggle = true,
    this.onDisplayModeChanged,
    this.openWidth = 220,
    this.compactWidth = 70,
  });

  final SideMenuController controller;
  final List<SideMenuItem> items;
  final Widget? title;
  final Widget? footer;
  final bool showToggle;
  final ValueChanged<SideMenuDisplayMode>? onDisplayModeChanged;
  final double openWidth;
  final double compactWidth;

  @override
  State<TrSideMenu> createState() => _DSSideMenuState();
}

class _DSSideMenuState extends State<TrSideMenu> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final colors = ds.colors;
    final mode = _isExpanded
        ? SideMenuDisplayMode.open
        : SideMenuDisplayMode.compact;
    final width = _isExpanded ? widget.openWidth : widget.compactWidth;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: width,
      decoration: BoxDecoration(
        color: colors.background,
        border: ds.borderWidth > 0
            ? Border(
                right: BorderSide(
                  color: colors.outlineVariant.withValues(alpha: 0.5),
                  width: ds.borderWidth,
                ),
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.title != null)
            Padding(padding: const EdgeInsets.all(12), child: widget.title!),
          Expanded(
            child: AnimatedBuilder(
              animation: widget.controller,
              builder: (context, _) {
                return ListView(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  children: [
                    for (var i = 0; i < widget.items.length; i++)
                      _buildItem(context, ds, widget.items[i], i, mode),
                  ],
                );
              },
            ),
          ),
          if (widget.footer != null)
            Padding(padding: const EdgeInsets.all(12), child: widget.footer!),
          if (widget.showToggle) _buildToggle(colors),
        ],
      ),
    );
  }

  Widget _buildToggle(TrColors colors) {
    return Align(
      alignment: _isExpanded ? Alignment.centerRight : Alignment.center,
      child: IconButton(
        onPressed: _toggle,
        tooltip: _isExpanded ? 'Recolher menu' : 'Expandir menu',
        icon: Icon(
          _isExpanded ? Icons.chevron_left : Icons.chevron_right,
          color: colors.onSurfaceVariant,
        ),
      ),
    );
  }

  void _toggle() {
    setState(() => _isExpanded = !_isExpanded);
    widget.onDisplayModeChanged?.call(
      _isExpanded ? SideMenuDisplayMode.open : SideMenuDisplayMode.compact,
    );
  }

  Widget _buildItem(
    BuildContext context,
    TrTheme ds,
    SideMenuItem item,
    int index,
    SideMenuDisplayMode mode,
  ) {
    // Itens com builder (inclui TrSideMenuSectionItem, TrSideMenuSpacerItem
    // e TrSideMenuMenuItem) são responsáveis pelo próprio conteúdo e toque.
    final builder = item.builder;
    if (builder != null) {
      return builder(context, mode);
    }
    return _buildPlainItem(ds, item, index, mode);
  }

  Widget _buildPlainItem(
    TrTheme ds,
    SideMenuItem item,
    int index,
    SideMenuDisplayMode mode,
  ) {
    final colors = ds.colors;
    final isExpanded = mode == SideMenuDisplayMode.open;
    final isSelected = widget.controller.currentIndex == index;
    final iconColor = isSelected ? colors.primary : colors.onSurfaceVariant;

    Widget icon =
        item.iconWidget ??
        (item.icon != null
            ? Icon(item.icon!.icon, size: 20, color: iconColor)
            : const SizedBox.shrink());
    if (item.badge != null) {
      icon = Stack(
        clipBehavior: Clip.none,
        children: [
          icon,
          Positioned(top: -6, right: -12, child: item.badge!),
        ],
      );
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => item.onTap?.call(index, widget.controller),
        borderRadius: ds.borderRadius.sm,
        child: Container(
          height: 44,
          padding: EdgeInsets.symmetric(horizontal: isExpanded ? 12 : 0),
          decoration: BoxDecoration(
            color: isSelected
                ? colors.primary.withValues(alpha: 0.15)
                : Colors.transparent,
            borderRadius: ds.borderRadius.sm,
          ),
          child: Row(
            mainAxisAlignment: isExpanded
                ? MainAxisAlignment.start
                : MainAxisAlignment.center,
            children: [
              icon,
              if (isExpanded) ...[
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item.title ?? '',
                    style: TextStyle(
                      color: isSelected ? colors.primary : colors.onSurface,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                      fontSize: 14,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (item.trailing != null) item.trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Item de cabeçalho de seção para o menu lateral.
class TrSideMenuSectionItem extends SideMenuItem {
  TrSideMenuSectionItem({
    required String label,
    required TrColors colors,
    super.key,
  }) : super(
         builder: (context, displayMode) {
           return _SectionItemContent(
             label: label,
             colors: colors,
             displayMode: displayMode,
           );
         },
       );
}

class _SectionItemContent extends StatelessWidget {
  const _SectionItemContent({
    required this.label,
    required this.colors,
    required this.displayMode,
  });

  final String label;
  final TrColors colors;
  final SideMenuDisplayMode displayMode;

  @override
  Widget build(BuildContext context) {
    final isExpanded = displayMode == SideMenuDisplayMode.open;
    return _buildContent(isExpanded);
  }

  Widget _buildContent(bool isExpanded) {
    return Padding(
      padding: EdgeInsets.only(left: isExpanded ? 16 : 0, top: 12, bottom: 4),
      child: Text(
        label,
        style: TextStyle(
          color: colors.onSurfaceVariant,
          fontWeight: FontWeight.bold,
          fontSize: 10,
          letterSpacing: 0.8,
        ),
        textAlign: isExpanded ? TextAlign.left : TextAlign.center,
      ),
    );
  }
}

/// Item espaçador para o menu lateral.
class TrSideMenuSpacerItem extends SideMenuItem {
  TrSideMenuSpacerItem({super.key})
    : super(
        builder: (context, displayMode) {
          return const SizedBox(height: 16);
        },
      );
}

/// Item de menu com ícone, rótulo e badge opcional.
class TrSideMenuMenuItem extends SideMenuItem {
  TrSideMenuMenuItem({
    required TrIconData icon,
    required String label,
    required int targetIndex,
    required SideMenuController controller,
    required TrColors colors,
    super.key,
    String? badge,
    VoidCallback? onTap,
  }) : super(
         builder: (context, displayMode) {
           return _DSSideMenuItemContent(
             icon: icon,
             label: label,
             badge: badge,
             targetIndex: targetIndex,
             controller: controller,
             colors: colors,
             onTap: onTap,
             displayMode: displayMode,
           );
         },
       );
}

class _DSSideMenuItemContent extends StatelessWidget {
  const _DSSideMenuItemContent({
    required this.icon,
    required this.label,
    required this.targetIndex,
    required this.controller,
    required this.colors,
    required this.displayMode,
    this.badge,
    this.onTap,
  });

  final TrIconData icon;
  final String label;
  final String? badge;
  final int targetIndex;
  final SideMenuController controller;
  final TrColors colors;
  final VoidCallback? onTap;
  final SideMenuDisplayMode displayMode;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final isSelected = controller.currentIndex == targetIndex;
    final isExpanded = displayMode == SideMenuDisplayMode.open;
    return _buildContent(ds, isSelected, isExpanded);
  }

  Widget _buildContent(TrTheme ds, bool isSelected, bool isExpanded) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          controller.goTo(targetIndex);
          onTap?.call();
        },
        borderRadius: ds.borderRadius.sm,
        child: Container(
          height: 44,
          padding: EdgeInsets.symmetric(horizontal: isExpanded ? 12 : 0),
          decoration: BoxDecoration(
            color: isSelected
                ? colors.primary.withValues(alpha: 0.15)
                : Colors.transparent,
            borderRadius: ds.borderRadius.sm,
          ),
          child: Row(
            mainAxisAlignment: isExpanded
                ? MainAxisAlignment.start
                : MainAxisAlignment.center,
            children: [
              TrIcon(
                icon,
                size: 20,
                color: isSelected ? colors.primary : colors.onSurfaceVariant,
              ),
              if (isExpanded) ...[
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      color: isSelected ? colors.primary : colors.onSurface,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                      fontSize: 14,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (badge != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: colors.error,
                      borderRadius: ds.borderRadius.md,
                    ),
                    child: Text(
                      badge!,
                      style: TextStyle(
                        color: colors.onError,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
