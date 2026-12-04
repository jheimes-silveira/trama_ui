import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';

import 'app_router.dart';
import 'data/models/menu_model.dart';
import 'presentation/pages/theme/colors_page.dart';
import 'presentation/pages/theme/typography_page.dart';
import 'presentation/pages/theme/spacing_page.dart';
import 'presentation/pages/theme/border_radius_page.dart';
import 'presentation/pages/theme/shadows_page.dart';
import 'presentation/pages/iconography/icons_catalog_page.dart';
import 'presentation/pages/iconography/icon_button_page.dart';
import 'presentation/pages/buttons/button_variants_page.dart';
import 'presentation/pages/buttons/button_states_page.dart';
import 'presentation/pages/buttons/button_sizes_page.dart';
import 'presentation/pages/inputs/input_page.dart';
import 'presentation/pages/inputs/search_field_page.dart';
import 'presentation/pages/inputs/selection_group_page.dart';
import 'presentation/pages/inputs/chosen_page.dart';
import 'presentation/pages/containers/card_page.dart';
import 'presentation/pages/containers/layout_grid_page.dart';
import 'presentation/pages/containers/grid_view_page.dart';
import 'presentation/pages/navigation/scaffold_page.dart';
import 'presentation/pages/navigation/app_bar_page.dart';
import 'presentation/pages/navigation/bottom_nav_page.dart';
import 'presentation/pages/navigation/fixed_bottom_bar_page.dart';
import 'presentation/pages/navigation/step_indicator_page.dart';
import 'presentation/pages/feedback/top_snackbar_page.dart';
import 'presentation/pages/feedback/skeleton_page.dart';
import 'presentation/pages/feedback/empty_state_page.dart';
import 'presentation/pages/lists/carousel_page.dart';
import 'presentation/pages/lists/list_horizontal_page.dart';
import 'presentation/pages/lists/pagination_page.dart';
import 'presentation/pages/lists/refresh_indicator_page.dart';
import 'presentation/pages/lists/category_chip_page.dart';
import 'presentation/pages/examples/examples_page.dart';
import 'pages/placeholder_pages.dart';

/// Shell page that wraps the documentation layout with sidebar and header.
/// Uses Valex-style dark sidebar with collapse toggle.
class DocumentationShellPage extends StatefulWidget {
  const DocumentationShellPage({
    super.key,
    required this.themeMode,
    required this.onThemeModeChanged,
    required this.child,
  });

  final ThemeMode themeMode;
  final VoidCallback onThemeModeChanged;
  final Widget child;

  @override
  State<DocumentationShellPage> createState() => _DocumentationShellPageState();
}

class _DocumentationShellPageState extends State<DocumentationShellPage> {
  bool _isSidebarCollapsed = false;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isCompact = screenWidth < 900;

    final currentLocation = GoRouterState.of(context).uri.path;
    final currentItemId = RouteMapping.getId(currentLocation) ?? 'home';

    return Scaffold(
      body: Row(
        children: [
          if (!isCompact) _buildSidebar(context, ds, currentItemId),
          Expanded(
            child: Column(
              children: [
                _buildHeader(context, ds, isCompact),
                Expanded(child: widget.child),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _onItemSelected(BuildContext context, String itemId) {
    final path = RouteMapping.getPath(itemId);
    if (path != null) {
      context.go('/$path');
    }
  }

  void _toggleSidebar() {
    setState(() {
      _isSidebarCollapsed = !_isSidebarCollapsed;
    });
  }

  Widget _buildHeader(BuildContext context, TrTheme ds, bool isCompact) {
    return Container(
      height: 64,
      padding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        border: Border(
          bottom: BorderSide(
            color: ds.colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: Row(
        children: [
          if (!isCompact) ...[
            TrIconButton(
              icon: _isSidebarCollapsed
                  ? TrIcons.arrowsOutCardinal
                  : TrIcons.arrowsInCardinal,
              onPressed: _toggleSidebar,
              tooltip: _isSidebarCollapsed ? 'Expandir menu' : 'Recolher menu',
            ),
            SizedBox(width: ds.spacing.md),
          ],
          Text(
            'Trama UI',
            style: ds.typography.titleLarge.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          TrIconButton(
            icon: _getThemeIcon(),
            onPressed: widget.onThemeModeChanged,
            tooltip: _getThemeTooltip(),
          ),
        ],
      ),
    );
  }

  TrIconData _getThemeIcon() {
    switch (widget.themeMode) {
      case ThemeMode.light:
        return TrIcons.sun;
      case ThemeMode.dark:
        return TrIcons.moon;
      case ThemeMode.system:
        return TrIcons.brightnessAuto;
    }
  }

  String _getThemeTooltip() {
    switch (widget.themeMode) {
      case ThemeMode.light:
        return 'Tema claro - Clique para escuro';
      case ThemeMode.dark:
        return 'Tema escuro - Clique para claro';
      case ThemeMode.system:
        return 'Tema automático - Clique para claro';
    }
  }

  Widget _buildSidebar(BuildContext context, TrTheme ds, String currentItemId) {
    final menuSections = getMenuSections(
      homePage: () => const HomePage(),
      colorsPage: () => const ColorsPage(),
      typographyPage: () => const TypographyPage(),
      spacingPage: () => const SpacingPage(),
      borderRadiusPage: () => const BorderRadiusPage(),
      shadowsPage: () => const ShadowsPage(),
      iconsCatalogPage: () => const IconsCatalogPage(),
      iconButtonPage: () => const IconButtonPage(),
      buttonVariantsPage: () => const ButtonVariantsPage(),
      buttonStatesPage: () => const ButtonStatesPage(),
      buttonSizesPage: () => const ButtonSizesPage(),
      inputPage: () => const InputPage(),
      searchFieldPage: () => const SearchFieldPage(),
      selectionGroupPage: () => const SelectionGroupPage(),
      chosenPage: () => const ChosenPage(),
      cardPage: () => const CardPage(),
      layoutGridPage: () => const LayoutGridPage(),
      gridViewPage: () => const GridViewPage(),
      scaffoldPage: () => const ScaffoldPage(),
      appBarPage: () => const AppBarPage(),
      bottomNavPage: () => const BottomNavPage(),
      fixedBottomBarPage: () => const FixedBottomBarPage(),
      stepIndicatorPage: () => const StepIndicatorPage(),
      topSnackbarPage: () => const TopSnackbarPage(),
      skeletonPage: () => const SkeletonPage(),
      emptyStatePage: () => const EmptyStatePage(),
      carouselPage: () => const CarouselPage(),
      listHorizontalPage: () => const ListHorizontalPage(),
      paginationPage: () => const PaginationPage(),
      refreshIndicatorPage: () => const RefreshIndicatorPage(),
      categoryChipPage: () => const CategoryChipPage(),
      examplesPage: () => const ExamplesPage(),
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: _isSidebarCollapsed ? 72 : 260,
      decoration: BoxDecoration(
        color: ds.colors.surface,
        border: Border(
          right: BorderSide(
            color: ds.colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: Column(
        children: [
          _buildSidebarHeader(ds),
          Expanded(
            child: TrExpandableSideMenu(
              sections: menuSections.map((s) => s.toTrMenuSection()).toList(),
              selectedId: currentItemId,
              onItemSelected: (id) => _onItemSelected(context, id),
              collapsedByDefault: _isSidebarCollapsed,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarHeader(TrTheme ds) {
    final isCollapsed = _isSidebarCollapsed;

    return Container(
      height: 64,
      padding: EdgeInsets.symmetric(
        horizontal: isCollapsed ? ds.spacing.sm : ds.spacing.md,
      ),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        border: Border(
          bottom: BorderSide(
            color: ds.colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: isCollapsed
            ? MainAxisAlignment.center
            : MainAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: ds.colors.primary,
              borderRadius: ds.borderRadius.sm,
            ),
            child: Center(
              child: Text(
                'DS',
                style: ds.typography.labelLarge.copyWith(
                  color: ds.colors.onPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          if (!isCollapsed) ...[
            SizedBox(width: ds.spacing.sm),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Design System',
                    style: ds.typography.titleSmall.copyWith(
                      fontWeight: FontWeight.bold,
                      color: ds.colors.onSurface,
                    ),
                  ),
                  Text(
                    'Trama UI',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
