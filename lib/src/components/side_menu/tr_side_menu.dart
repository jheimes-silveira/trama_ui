import 'package:trama_ui/trama_ui.dart';
import 'package:flutter/material.dart';

/// Wrapper em torno do SideMenu do easy_sidemenu com tematização do Trama UI.
@Deprecated(
  'Use TrSidebar instead. Will be removed in a future major version.',
)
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
  late ValueNotifier<SideMenuDisplayMode> _displayModeNotifier;

  @override
  void initState() {
    super.initState();
    _displayModeNotifier = ValueNotifier(SideMenuDisplayMode.open);
  }

  @override
  void dispose() {
    _displayModeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SideMenu(
      controller: widget.controller,
      showToggle: widget.showToggle,
      onDisplayModeChanged: (mode) {
        setState(() {
          _isExpanded = mode == SideMenuDisplayMode.open;
        });
        _displayModeNotifier.value = mode;
        widget.onDisplayModeChanged?.call(mode);
      },
      theme: _buildTheme(ds),
      title: widget.title,
      footer: widget.footer,
      items: widget.items,
    );
  }

  SideMenuThemeData _buildTheme(TrTheme ds) {
    final colors = ds.colors;
    return SideMenuThemeData(
      displayMode: _isExpanded
          ? SideMenuDisplayMode.open
          : SideMenuDisplayMode.compact,
      openWidth: widget.openWidth,
      compactWidth: widget.compactWidth,
      menuDecoration: BoxDecoration(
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
      backgroundColor: colors.background,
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
      padding: EdgeInsets.only(
        left: isExpanded ? 16 : 0,
        top: 12,
        bottom: 4,
      ),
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
          padding: EdgeInsets.symmetric(
            horizontal: isExpanded ? 12 : 0,
          ),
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
