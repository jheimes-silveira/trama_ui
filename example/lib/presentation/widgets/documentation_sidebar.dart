import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../data/models/menu_model.dart';

/// Filters [sections] using a case-insensitive [query].
///
/// - Empty or whitespace-only queries return [sections] unchanged.
/// - Matching a section's title or id preserves the section with all of its
///   (flattened) items.
/// - Otherwise, only items whose title or id match [query] are retained, and
///   sections with no matching items are omitted.
List<MenuSectionModel> filterMenuSections(
  List<MenuSectionModel> sections,
  String query,
) {
  final normalizedQuery = query.trim().toLowerCase();
  if (normalizedQuery.isEmpty) {
    return sections;
  }

  final filtered = <MenuSectionModel>[];
  for (final section in sections) {
    final flattenedItems = _flattenMenuItems(section.items);
    if (flattenedItems.isEmpty) {
      continue;
    }

    final sectionMatches =
        section.title.toLowerCase().contains(normalizedQuery) ||
        section.id.toLowerCase().contains(normalizedQuery);

    if (sectionMatches) {
      filtered.add(
        MenuSectionModel(
          id: section.id,
          title: section.title,
          icon: section.icon,
          items: flattenedItems,
        ),
      );
      continue;
    }

    final matchingItems = flattenedItems
        .where(
          (item) =>
              item.title.toLowerCase().contains(normalizedQuery) ||
              item.id.toLowerCase().contains(normalizedQuery),
        )
        .toList(growable: false);

    if (matchingItems.isNotEmpty) {
      filtered.add(
        MenuSectionModel(
          id: section.id,
          title: section.title,
          icon: section.icon,
          items: matchingItems,
        ),
      );
    }
  }

  return filtered;
}

List<MenuItemModel> _flattenMenuItems(List<MenuItemModel> items) {
  final result = <MenuItemModel>[];
  for (final item in items) {
    result.add(item);
    if (item.children.isNotEmpty) {
      result.addAll(_flattenMenuItems(item.children));
    }
  }
  return result;
}

/// Barra lateral de navegação da documentação construída sobre [TrSidebar],
/// com visual limpo e busca em tempo real.
class DocumentationSidebar extends StatefulWidget {
  /// Cria uma [DocumentationSidebar].
  const DocumentationSidebar({
    required this.sections,
    required this.selectedId,
    required this.onItemSelected,
    this.controller,
    this.searchController,
    this.searchFocusNode,
    this.onSearchChanged,
    this.isCompact = false,
    super.key,
  });

  /// Menu sections displayed as collapsible [TrSidebarGroup]s.
  final List<MenuSectionModel> sections;

  /// Identifier of the currently active menu item.
  final String selectedId;

  /// Callback invoked with the tapped item's id.
  final ValueChanged<String> onItemSelected;

  /// Optional external sidebar controller.
  final TrSidebarController? controller;

  /// Optional external controller for the inline search input.
  final TextEditingController? searchController;

  /// Optional external focus node for the inline search input.
  final FocusNode? searchFocusNode;

  /// Optional callback notified whenever the search text changes.
  final ValueChanged<String>? onSearchChanged;

  /// When `true` (e.g. inside Mobile Drawer), increases touch targets and
  /// hides desktop-only keyboard shortcut hints.
  final bool isCompact;

  @override
  State<DocumentationSidebar> createState() => _DocumentationSidebarState();
}

class _DocumentationSidebarState extends State<DocumentationSidebar> {
  TextEditingController? _internalSearchController;
  FocusNode? _internalSearchFocusNode;
  String _lastQuery = '';

  TextEditingController get _effectiveSearchController =>
      widget.searchController ??
      (_internalSearchController ??= TextEditingController());

  FocusNode get _effectiveSearchFocusNode =>
      widget.searchFocusNode ?? (_internalSearchFocusNode ??= FocusNode());

  @override
  void initState() {
    super.initState();
    _lastQuery = _effectiveSearchController.text;
    _effectiveSearchController.addListener(_handleSearchChanged);
  }

  @override
  void didUpdateWidget(covariant DocumentationSidebar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.searchController != oldWidget.searchController) {
      final previous = oldWidget.searchController ?? _internalSearchController;
      previous?.removeListener(_handleSearchChanged);
      if (widget.searchController != null) {
        _internalSearchController?.dispose();
        _internalSearchController = null;
      }
      _lastQuery = _effectiveSearchController.text;
      _effectiveSearchController.addListener(_handleSearchChanged);
    }

    if (widget.searchFocusNode != oldWidget.searchFocusNode &&
        widget.searchFocusNode != null) {
      _internalSearchFocusNode?.dispose();
      _internalSearchFocusNode = null;
    }
  }

  @override
  void dispose() {
    _effectiveSearchController.removeListener(_handleSearchChanged);
    _internalSearchController?.dispose();
    _internalSearchFocusNode?.dispose();
    super.dispose();
  }

  void _handleSearchChanged() {
    final current = _effectiveSearchController.text;
    if (current == _lastQuery) {
      return;
    }
    _lastQuery = current;
    widget.onSearchChanged?.call(current);
    if (mounted) {
      setState(() {});
    }
  }

  void _clearSearch() {
    _effectiveSearchController.clear();
  }

  TrSidebarStyle _buildSidebarStyle(TrTheme ds) {
    final colors = ds.colors;
    return TrSidebarStyle.inherit(ds).copyWith(
      backgroundColor: colors.surface,
      borderColor: colors.outlineVariant.withValues(alpha: 0.5),
      itemSelectedBackgroundColor: colors.primary.withValues(alpha: 0.08),
      itemTextStyle: ds.typography.bodySmall.copyWith(
        color: colors.onSurfaceVariant,
      ),
      itemSelectedTextStyle: ds.typography.bodySmall.copyWith(
        color: colors.primary,
        fontWeight: FontWeight.w600,
      ),
      groupLabelStyle: ds.typography.labelSmall.copyWith(
        color: colors.onSurface,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
      iconColor: colors.onSurfaceVariant.withValues(alpha: 0.8),
      selectedIconColor: colors.primary,
      expandedWidth: 260,
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.sm,
        vertical: ds.spacing.sm,
      ),
      itemPadding: EdgeInsets.symmetric(
        horizontal: ds.spacing.sm,
        vertical: widget.isCompact ? ds.spacing.sm : ds.spacing.xs,
      ),
      borderRadius: ds.borderRadius.sm,
    );
  }

  List<TrSidebarGroup> _buildGroups(List<MenuSectionModel> sections) {
    return sections
        .map(
          (section) => TrSidebarGroup(
            id: section.id,
            label: section.title,
            children: _flattenMenuItems(section.items)
                .map(
                  (item) => TrSidebarItem(
                    id: item.id,
                    label: item.title,
                    icon: item.id == widget.selectedId
                        ? (item.selectedIcon ?? item.icon)
                        : item.icon,
                  ),
                )
                .toList(growable: false),
          ),
        )
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final query = _effectiveSearchController.text;
    final filteredSections = filterMenuSections(widget.sections, query);
    final groups = _buildGroups(filteredSections);
    final showEmptyState = query.trim().isNotEmpty && groups.isEmpty;

    return TrSidebar(
      controller: widget.controller,
      searchEnabled: false,
      mobilePresentationEnabled: false,
      currentDestinationId: widget.selectedId,
      onDestinationSelected: widget.onItemSelected,
      style: _buildSidebarStyle(ds),
      header: _SidebarHeader(
        searchController: _effectiveSearchController,
        searchFocusNode: _effectiveSearchFocusNode,
        hasQuery: query.isNotEmpty,
        showEmptyState: showEmptyState,
        isCompactMode: widget.isCompact,
        onClearSearch: _clearSearch,
      ),
      groups: groups,
    );
  }
}

class _SidebarHeader extends StatelessWidget {
  const _SidebarHeader({
    required this.searchController,
    required this.searchFocusNode,
    required this.hasQuery,
    required this.showEmptyState,
    required this.isCompactMode,
    required this.onClearSearch,
  });

  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final bool hasQuery;
  final bool showEmptyState;
  final bool isCompactMode;
  final VoidCallback onClearSearch;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final colors = ds.colors;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 140;

        if (isCompact) {
          return Center(
            child: _BrandBadge(colors: colors, radius: ds.borderRadius.sm),
          );
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ds.spacing.xs,
                vertical: ds.spacing.xs,
              ),
              child: Row(
                children: [
                  _BrandBadge(colors: colors, radius: ds.borderRadius.sm),
                  SizedBox(width: ds.spacing.sm),
                  Expanded(
                    child: Text(
                      'Trama UI',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ds.typography.titleSmall.copyWith(
                        color: colors.onSurface,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: ds.spacing.sm),
            _InlineSearchField(
              controller: searchController,
              focusNode: searchFocusNode,
              hasQuery: hasQuery,
              isCompact: isCompactMode,
              onClear: onClearSearch,
            ),
            if (showEmptyState) ...[
              SizedBox(height: ds.spacing.md),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ds.spacing.xs,
                  vertical: ds.spacing.sm,
                ),
                child: Text(
                  'Nenhum item encontrado',
                  textAlign: TextAlign.center,
                  style: ds.typography.bodySmall.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _BrandBadge extends StatelessWidget {
  const _BrandBadge({required this.colors, required this.radius});

  final TrColors colors;
  final BorderRadius radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: colors.primary.withValues(alpha: 0.12),
        borderRadius: radius,
        border: Border.all(color: colors.primary.withValues(alpha: 0.24)),
      ),
      alignment: Alignment.center,
      child: TrIcon(TrIcons.cube, size: 14, color: colors.primary),
    );
  }
}

class _InlineSearchField extends StatelessWidget {
  const _InlineSearchField({
    required this.controller,
    required this.focusNode,
    required this.hasQuery,
    required this.isCompact,
    required this.onClear,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final bool hasQuery;
  final bool isCompact;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final colors = ds.colors;
    final fieldHeight = isCompact ? 44.0 : 40.0;
    final clearButtonSize = isCompact ? 44.0 : 32.0;

    return ListenableBuilder(
      listenable: focusNode,
      builder: (context, _) {
        final hasFocus = focusNode.hasFocus;
        return Container(
          height: fieldHeight,
          padding: EdgeInsets.only(left: ds.spacing.sm, right: ds.spacing.xxs),
          decoration: BoxDecoration(
            color: colors.surfaceContainerHighest.withValues(alpha: 0.4),
            borderRadius: ds.borderRadius.sm,
            border: Border.all(
              color: hasFocus
                  ? colors.primary
                  : colors.outlineVariant.withValues(alpha: 0.6),
              width: hasFocus ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              TrIcon(
                TrIcons.search,
                size: 16,
                color: hasFocus ? colors.primary : colors.onSurfaceVariant,
              ),
              SizedBox(width: ds.spacing.xs),
              Expanded(
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  style: ds.typography.bodySmall.copyWith(
                    color: colors.onSurface,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Buscar...',
                    hintStyle: ds.typography.bodySmall.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: ds.spacing.xs,
                    ),
                  ),
                ),
              ),
              if (hasQuery)
                Semantics(
                  button: true,
                  label: 'Limpar busca',
                  child: TrTappable(
                    onPress: onClear,
                    borderRadius: ds.borderRadius.xs,
                    child: SizedBox(
                      width: clearButtonSize,
                      height: clearButtonSize,
                      child: Center(
                        child: TrIcon(
                          TrIcons.close,
                          size: 16,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                )
              else if (!isCompact)
                Padding(
                  padding: EdgeInsets.only(right: ds.spacing.xxs),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: ds.spacing.xs,
                      vertical: ds.spacing.xxs,
                    ),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: ds.borderRadius.xs,
                      border: Border.all(
                        color: colors.outlineVariant.withValues(alpha: 0.7),
                      ),
                    ),
                    child: Text(
                      'Ctrl+K',
                      style: ds.typography.labelSmall.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
