import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';

import 'app_router.dart';
import 'data/models/menu_model.dart';
import 'presentation/widgets/documentation_sidebar.dart';
import 'presentation/widgets/theme_selector_button.dart';
import 'theme/catalog_theme_preset.dart';

/// Shell page that wraps the documentation layout with sidebar/drawer and header.
class DocumentationShellPage extends StatefulWidget {
  const DocumentationShellPage({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
    this.selectedTheme = CatalogThemeId.tramaDefault,
    this.onThemeSelected,
    required this.child,
  });

  final ThemeMode themeMode;
  final VoidCallback onThemeModeChanged;
  final CatalogThemeId selectedTheme;
  final ValueChanged<CatalogThemeId>? onThemeSelected;
  final Widget child;

  @override
  State<DocumentationShellPage> createState() => _DocumentationShellPageState();
}

class _DocumentationShellPageState extends State<DocumentationShellPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late final TrSidebarController _sidebarController;
  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;

  bool _isSidebarVisible = true;
  Set<String>? _savedExpandedGroups;

  @override
  void initState() {
    super.initState();
    final initialGroups = getMenuSections().map((s) => s.id).toSet();
    _sidebarController = TrSidebarController(
      initiallyExpanded: true,
      expandedGroups: initialGroups,
    );
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _sidebarController.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCompact = !TrBreakpoints.isDesktop(screenWidth);

    final currentLocation = _resolveCurrentPath(context);
    final currentItemId = RouteMapping.getId(currentLocation) ?? 'home';
    final menuSections = getMenuSections();
    final pageContext = _resolvePageContext(menuSections, currentItemId);

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.keyK, control: true): () =>
            _focusSearch(isCompact),
        const SingleActivator(LogicalKeyboardKey.keyK, meta: true): () =>
            _focusSearch(isCompact),
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          key: _scaffoldKey,
          drawer: isCompact
              ? Drawer(
                  width: 280,
                  backgroundColor: ds.colors.surface,
                  child: SafeArea(
                    child: DocumentationSidebar(
                      sections: menuSections,
                      selectedId: currentItemId,
                      controller: _sidebarController,
                      searchController: _searchController,
                      searchFocusNode: _searchFocusNode,
                      isCompact: true,
                      onSearchChanged: _handleSearchChanged,
                      onItemSelected: (id) =>
                          _onItemSelected(context, id, closeDrawer: true),
                    ),
                  ),
                )
              : null,
          body: Row(
            children: [
              if (!isCompact && _isSidebarVisible)
                DocumentationSidebar(
                  sections: menuSections,
                  selectedId: currentItemId,
                  controller: _sidebarController,
                  searchController: _searchController,
                  searchFocusNode: _searchFocusNode,
                  onSearchChanged: _handleSearchChanged,
                  onItemSelected: (id) => _onItemSelected(context, id),
                ),
              Expanded(
                child: Column(
                  children: [
                    _buildHeader(
                      context,
                      ds,
                      isCompact: isCompact,
                      pageContext: pageContext,
                    ),
                    Expanded(child: widget.child),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _resolveCurrentPath(BuildContext context) {
    try {
      return GoRouterState.of(context).uri.path;
    } on GoError {
      final router = GoRouter.maybeOf(context);
      return router?.routeInformationProvider.value.uri.path ??
          '/${AppRoutes.home}';
    }
  }

  String? _resolvePageContext(
    List<MenuSectionModel> sections,
    String currentItemId,
  ) {
    for (final section in sections) {
      for (final item in section.items) {
        if (item.id == currentItemId) {
          return '${section.title} · ${item.title}';
        }
      }
    }
    return null;
  }

  void _onItemSelected(
    BuildContext context,
    String itemId, {
    bool closeDrawer = false,
  }) {
    if (closeDrawer && (_scaffoldKey.currentState?.isDrawerOpen ?? false)) {
      Navigator.of(context).pop();
    }
    final path = RouteMapping.getPath(itemId);
    if (path != null) {
      context.go('/$path');
    }
  }

  void _toggleSidebar() {
    setState(() {
      _isSidebarVisible = !_isSidebarVisible;
    });
  }

  void _focusSearch(bool isCompact) {
    if (isCompact) {
      _scaffoldKey.currentState?.openDrawer();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _searchFocusNode.requestFocus();
        }
      });
      return;
    }

    if (!_isSidebarVisible) {
      setState(() {
        _isSidebarVisible = true;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _searchFocusNode.requestFocus();
        }
      });
      return;
    }

    _searchFocusNode.requestFocus();
  }

  void _handleSearchChanged(String query) {
    final trimmed = query.trim();
    final menuSections = getMenuSections();

    if (trimmed.isNotEmpty) {
      _savedExpandedGroups ??= {
        for (final section in menuSections)
          if (_sidebarController.isGroupExpanded(section.id)) section.id,
      };

      final matchingSections = filterMenuSections(menuSections, trimmed);
      for (final section in matchingSections) {
        _sidebarController.setGroupExpanded(section.id, true);
      }
      return;
    }

    final saved = _savedExpandedGroups;
    if (saved != null) {
      _savedExpandedGroups = null;
      for (final section in menuSections) {
        _sidebarController.setGroupExpanded(
          section.id,
          saved.contains(section.id),
        );
      }
    }
  }

  Widget _buildHeader(
    BuildContext context,
    TrTheme ds, {
    required bool isCompact,
    required String? pageContext,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: ds.colors.surface,
        border: Border(
          bottom: BorderSide(
            color: ds.colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Container(
          height: ds.spacing.xxxl,
          padding: EdgeInsets.symmetric(
            horizontal: isCompact ? ds.spacing.sm : ds.spacing.md,
          ),
          child: Row(
            children: [
              if (isCompact)
                TrIconButton(
                  icon: TrIcons.menu,
                  onPressed: () => _scaffoldKey.currentState?.openDrawer(),
                  tooltip: 'Abrir menu',
                )
              else
                TrIconButton(
                  icon: TrIcons.menu,
                  onPressed: _toggleSidebar,
                  tooltip: _isSidebarVisible ? 'Ocultar menu' : 'Mostrar menu',
                ),
              SizedBox(width: ds.spacing.sm),
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        'Trama UI',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ds.typography.labelLarge.copyWith(
                          color: ds.colors.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (pageContext != null) ...[
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: ds.spacing.xs,
                        ),
                        child: Text(
                          '/',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          pageContext,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: ds.spacing.sm),
              ThemeSelectorButton(
                selectedTheme: widget.selectedTheme,
                onThemeSelected: widget.onThemeSelected ?? (_) {},
                compact: isCompact,
              ),
              SizedBox(width: ds.spacing.xs),
              TrIconButton(
                icon: _getThemeIcon(context),
                onPressed: widget.onThemeModeChanged,
                tooltip: _getThemeTooltip(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  TrIconData _getThemeIcon(BuildContext context) {
    if (widget.themeMode == ThemeMode.system) {
      return TrIcons.brightnessAuto;
    }
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? TrIcons.moon : TrIcons.sun;
  }

  String _getThemeTooltip(BuildContext context) {
    if (widget.themeMode == ThemeMode.system) {
      return 'Tema automático - Clique para claro';
    }
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark
        ? 'Tema escuro - Clique para claro'
        : 'Tema claro - Clique para escuro';
  }
}
