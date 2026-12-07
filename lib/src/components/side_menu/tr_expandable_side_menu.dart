import 'package:trama_ui/trama_ui.dart';
import 'package:flutter/material.dart';

/// Menu lateral expansível/recolhível do Trama UI.
///
/// Este componente fornece um menu com categorias recolhíveis,
/// semelhante ao padrão de design system governamental.
@Deprecated(
  'Use TrSidebar instead. Will be removed in a future major version.',
)
class TrExpandableSideMenu extends StatefulWidget {
  const TrExpandableSideMenu({
    required this.sections,
    required this.selectedId,
    required this.onItemSelected,
    super.key,
    this.collapsedByDefault = false,
    this.title,
    this.footer,
    this.header,
  });

  /// Lista de seções do menu com itens expansíveis.
  final List<TrMenuSection> sections;

  /// ID do item atualmente selecionado.
  final String selectedId;

  /// Callback invocado quando um item é selecionado.
  final ValueChanged<String> onItemSelected;

  /// Se `true`, todas as seções iniciam recolhidas por padrão.
  final bool collapsedByDefault;

  /// Widget de título opcional exibido no topo do menu.
  final Widget? title;

  /// Widget de rodapé opcional exibido na base do menu.
  final Widget? footer;

  /// Widget de cabeçalho opcional (exibido abaixo do título).
  final Widget? header;

  @override
  State<TrExpandableSideMenu> createState() => _DSExpandableSideMenuState();
}

class _DSExpandableSideMenuState extends State<TrExpandableSideMenu> {
  late Set<String> _expandedSections;

  @override
  void initState() {
    super.initState();
    _expandedSections = {};

    if (!widget.collapsedByDefault) {
      _expandedSections = widget.sections.map((s) => s.id).toSet();
    }
  }

  @override
  void didUpdateWidget(TrExpandableSideMenu oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.collapsedByDefault != oldWidget.collapsedByDefault) {
      _expandedSections = {};
      if (!widget.collapsedByDefault) {
        _expandedSections = widget.sections.map((s) => s.id).toSet();
      }
    }
  }

  void _toggleSection(String sectionId) {
    setState(() {
      if (_expandedSections.contains(sectionId)) {
        _expandedSections.remove(sectionId);
      } else {
        _expandedSections.add(sectionId);
      }
    });
  }

  void _selectItem(String itemId) {
    widget.onItemSelected(itemId);
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final isMenuCollapsed = widget.collapsedByDefault;

    return Column(
      children: [
        if (widget.title != null) widget.title!,
        if (widget.header != null) widget.header!,
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
            children: widget.sections.map((section) {
              final isExpanded = _expandedSections.contains(section.id);
              return _SectionWidget(
                section: section,
                isExpanded: isExpanded,
                selectedId: widget.selectedId,
                onToggle: () => _toggleSection(section.id),
                onItemSelected: _selectItem,
                ds: ds,
                isMenuCollapsed: isMenuCollapsed,
              );
            }).toList(),
          ),
        ),
        if (widget.footer != null) widget.footer!,
      ],
    );
  }
}

/// Classe auxiliar para gerenciar as cores do menu com contraste adequado em ambos os temas.
class _MenuColors {
  _MenuColors({required this.ds, required this.isDark});
  final TrTheme ds;
  final bool isDark;

  // Cores de fundo
  Color get background => ds.colors.surface;
  Color get backgroundVariant => ds.colors.surfaceVariant;

  // Cores de texto
  Color get textPrimary => ds.colors.onSurface;
  Color get textSecondary => ds.colors.onSurfaceVariant;
  Color get textDisabled => ds.colors.disabled;

  // Cores de destaque
  Color get accent => ds.colors.primary;
  Color get accentLight => ds.colors.primaryContainer;

  // Cores de seleção
  Color get selectedBackground => isDark
      ? ds.colors.primary.withValues(alpha: 0.15)
      : ds.colors.primaryContainer;
  Color get selectedText => ds.colors.primary;
  Color get selectedIcon => ds.colors.primary;

  // Cores de hover/foco
  Color get hoverBackground => ds.colors.onSurface.withValues(alpha: 0.08);
  Color get hoverText => ds.colors.primary;

  // Cores do cabeçalho de seção
  Color get sectionText => ds.colors.onSurfaceVariant;
  Color get sectionIcon => ds.colors.onSurfaceVariant;

  // Cores de divisor/borda
  Color get divider => ds.colors.outlineVariant;
}

class _SectionWidget extends StatelessWidget {
  const _SectionWidget({
    required this.section,
    required this.isExpanded,
    required this.selectedId,
    required this.onToggle,
    required this.onItemSelected,
    required this.ds,
    required this.isMenuCollapsed,
  });

  final TrMenuSection section;
  final bool isExpanded;
  final String selectedId;
  final VoidCallback onToggle;
  final ValueChanged<String> onItemSelected;
  final TrTheme ds;
  final bool isMenuCollapsed;

  @override
  Widget build(BuildContext context) {
    final hasSelectedChild = _hasSelectedChild(section);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = _MenuColors(ds: ds, isDark: isDark);

    if (isMenuCollapsed) {
      return _SectionItems(
        items: section.items,
        selectedId: selectedId,
        onItemSelected: onItemSelected,
        ds: ds,
        isMenuCollapsed: true,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(
          title: section.title,
          icon: section.icon,
          isExpanded: isExpanded,
          hasActiveChild: hasSelectedChild,
          onTap: onToggle,
          colors: colors,
        ),
        AnimatedCrossFade(
          firstChild: const SizedBox.shrink(),
          secondChild: _SectionItems(
            items: section.items,
            selectedId: selectedId,
            onItemSelected: onItemSelected,
            ds: ds,
            isMenuCollapsed: false,
          ),
          crossFadeState: isExpanded
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 150),
        ),
      ],
    );
  }

  bool _hasSelectedChild(TrMenuSection section) {
    for (final item in section.items) {
      if (item.id == selectedId) return true;
      if (item.children.isNotEmpty) {
        for (final child in item.children) {
          if (child.id == selectedId) return true;
        }
      }
    }
    return false;
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.isExpanded,
    required this.hasActiveChild,
    required this.onTap,
    required this.colors,
    this.icon,
  });

  final String title;
  final TrIconData? icon;
  final bool isExpanded;
  final bool hasActiveChild;
  final VoidCallback onTap;
  final _MenuColors colors;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: colors.ds.spacing.md,
            vertical: colors.ds.spacing.xs,
          ),
          child: Row(
            children: [
              if (icon != null) ...[
                TrIcon(
                  icon!,
                  size: 16,
                  color: hasActiveChild ? colors.accent : colors.sectionIcon,
                ),
                SizedBox(width: colors.ds.spacing.xs),
              ],
              Expanded(
                child: Text(
                  title.toUpperCase(),
                  style: colors.ds.typography.labelSmall.copyWith(
                    color: hasActiveChild ? colors.accent : colors.sectionText,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                ),
              ),
              TrIcon(
                isExpanded ? TrIcons.caretUp : TrIcons.caretDown,
                size: 14,
                color: colors.sectionIcon,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionItems extends StatelessWidget {
  const _SectionItems({
    required this.items,
    required this.selectedId,
    required this.onItemSelected,
    required this.ds,
    required this.isMenuCollapsed,
  });

  final List<TrMenuItem> items;
  final String selectedId;
  final ValueChanged<String> onItemSelected;
  final TrTheme ds;
  final bool isMenuCollapsed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: items.map((item) {
        return _MenuItemWidget(
          item: item,
          selectedId: selectedId,
          depth: 0,
          onItemSelected: onItemSelected,
          ds: ds,
          isMenuCollapsed: isMenuCollapsed,
        );
      }).toList(),
    );
  }
}

class _MenuItemWidget extends StatefulWidget {
  const _MenuItemWidget({
    required this.item,
    required this.selectedId,
    required this.depth,
    required this.onItemSelected,
    required this.ds,
    required this.isMenuCollapsed,
  });

  final TrMenuItem item;
  final String selectedId;
  final int depth;
  final ValueChanged<String> onItemSelected;
  final TrTheme ds;
  final bool isMenuCollapsed;

  @override
  State<_MenuItemWidget> createState() => _MenuItemWidgetState();
}

class _MenuItemWidgetState extends State<_MenuItemWidget> {
  bool _isExpanded = false;
  bool _isHovered = false;

  bool get _isSelected => widget.item.id == widget.selectedId;
  bool get _hasSelectedChild {
    for (final child in widget.item.children) {
      if (child.id == widget.selectedId) return true;
    }
    return false;
  }

  @override
  void didUpdateWidget(_MenuItemWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_hasSelectedChild && !_isExpanded) {
      setState(() => _isExpanded = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isMenuCollapsed && widget.depth > 0) {
      return const SizedBox.shrink();
    }

    final hasChildren = widget.item.children.isNotEmpty;
    final leftPadding =
        widget.ds.spacing.sm + (widget.depth * widget.ds.spacing.sm);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = _MenuColors(ds: widget.ds, isDark: isDark);

    // Determina a cor de fundo com base no estado
    Color backgroundColor;
    final showAsSelected =
        _isSelected || (widget.isMenuCollapsed && _hasSelectedChild);
    if (showAsSelected) {
      backgroundColor = colors.selectedBackground;
    } else if (_hasSelectedChild) {
      backgroundColor = colors.hoverBackground;
    } else if (_isHovered) {
      backgroundColor = colors.hoverBackground;
    } else {
      backgroundColor = Colors.transparent;
    }

    // Determina as cores de texto e ícone com base no estado
    Color textColor;
    Color iconColor;
    if (showAsSelected) {
      textColor = colors.selectedText;
      iconColor = colors.selectedIcon;
    } else if (_hasSelectedChild) {
      textColor = colors.hoverText;
      iconColor = colors.accent;
    } else if (_isHovered) {
      textColor = colors.hoverText;
      iconColor = colors.accent;
    } else {
      textColor = colors.textPrimary;
      iconColor = colors.textSecondary;
    }

    Widget itemContent = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: hasChildren
            ? (widget.isMenuCollapsed
                  ? null
                  : () => setState(() => _isExpanded = !_isExpanded))
            : () => widget.onItemSelected(widget.item.id),
        borderRadius: widget.ds.borderRadius.sm,
        child: Container(
          height: 40,
          padding: EdgeInsets.symmetric(
            horizontal: widget.isMenuCollapsed ? 0 : leftPadding,
            vertical: widget.ds.spacing.xxs,
          ),
          margin: EdgeInsets.symmetric(
            horizontal: widget.ds.spacing.xs,
          ),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: widget.ds.borderRadius.sm,
          ),
          child: Row(
            mainAxisAlignment: widget.isMenuCollapsed
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: [
              if (widget.item.icon != null) ...[
                TrIcon(
                  showAsSelected
                      ? (widget.item.selectedIcon ?? widget.item.icon!)
                      : widget.item.icon!,
                  size: 18,
                  color: iconColor,
                ),
              ],
              if (!widget.isMenuCollapsed) ...[
                if (widget.item.icon != null)
                  SizedBox(width: widget.ds.spacing.sm),
                Expanded(
                  child: Text(
                    widget.item.title,
                    style: widget.ds.typography.bodyMedium.copyWith(
                      color: textColor,
                      fontWeight: _isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                      fontSize: 13,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (widget.item.badge != null) ...[
                  SizedBox(width: widget.ds.spacing.xxs),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: widget.ds.spacing.xxs + 2,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: widget.ds.colors.error,
                      borderRadius: widget.ds.borderRadius.xs,
                    ),
                    child: Text(
                      widget.item.badge!,
                      style: widget.ds.typography.labelSmall.copyWith(
                        color: widget.ds.colors.onError,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
                if (hasChildren) ...[
                  SizedBox(width: widget.ds.spacing.xxs),
                  TrIcon(
                    _isExpanded ? TrIcons.caretUp : TrIcons.caretDown,
                    size: 12,
                    color: iconColor,
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );

    if (widget.isMenuCollapsed) {
      itemContent = Tooltip(
        message: widget.item.title,
        preferBelow: false,
        child: itemContent,
      );
    }

    return Column(
      children: [
        MouseRegion(
          onEnter: (_) => setState(() => _isHovered = true),
          onExit: (_) => setState(() => _isHovered = false),
          child: itemContent,
        ),
        if (hasChildren && !widget.isMenuCollapsed)
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Column(
              children: widget.item.children.map((child) {
                return _MenuItemWidget(
                  item: child,
                  selectedId: widget.selectedId,
                  depth: widget.depth + 1,
                  onItemSelected: widget.onItemSelected,
                  ds: widget.ds,
                  isMenuCollapsed: widget.isMenuCollapsed,
                );
              }).toList(),
            ),
            crossFadeState: _isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 150),
          ),
      ],
    );
  }
}

/// Representa uma seção de menu com um ID para gerenciamento de estado de expansão/recolhimento.
class TrMenuSection {
  const TrMenuSection({
    required this.id,
    required this.title,
    this.icon,
    this.items = const [],
  });
  final String id;
  final String title;
  final TrIconData? icon;
  final List<TrMenuItem> items;
}

/// Representa um item de menu com filhos opcionais para menus aninhados.
class TrMenuItem {
  const TrMenuItem({
    required this.id,
    required this.title,
    this.icon,
    this.selectedIcon,
    this.badge,
    this.children = const [],
  });
  final String id;
  final String title;
  final TrIconData? icon;
  final TrIconData? selectedIcon;
  final String? badge;
  final List<TrMenuItem> children;

  bool get hasChildren => children.isNotEmpty;
}
