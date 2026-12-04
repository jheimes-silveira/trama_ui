import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
import 'presentation/pages/examples/example_list_page.dart';
import 'pages/placeholder_pages.dart';
import 'shell_page.dart';

/// Route paths (mnemonics) for URL navigation.
/// Each path represents a unique screen in the documentation.
class AppRoutes {
  AppRoutes._();

  // Introduction section
  static const String home = 'inicio';
  static const String gettingStarted = 'como-usar';
  static const String tokens = 'tokens';
  static const String principles = 'principios';

  // Foundations section
  static const String colors = 'cores';
  static const String typography = 'tipografia';
  static const String spacing = 'espacamento';
  static const String borderRadius = 'bordas';
  static const String shadows = 'sombras';

  // Iconography section
  static const String iconsCatalog = 'catalogo-icones';
  static const String iconButton = 'botao-icone';

  // Buttons section
  static const String buttonVariants = 'variantes-botao';
  static const String buttonStates = 'estados-botao';
  static const String buttonSizes = 'tamanhos-botao';

  // Inputs section
  static const String input = 'input';
  static const String searchField = 'campo-busca';
  static const String selectionGroup = 'grupo-selecao';
  static const String chosen = 'selecao-escolhida';

  // Containers section
  static const String card = 'cartao';
  static const String layoutGrid = 'grade-layout';
  static const String gridView = 'grade-visualizacao';

  // Navigation section
  static const String scaffold = 'estrutura';
  static const String appBar = 'barra-app';
  static const String bottomNav = 'navegacao-inferior';
  static const String fixedBottomBar = 'barra-inferior-fixa';
  static const String stepIndicator = 'indicador-passos';

  // Feedback section
  static const String topSnackbar = 'notificacao-superior';
  static const String skeleton = 'esqueleto';
  static const String emptyState = 'estado-vazio';

  // Lists section
  static const String carousel = 'carrossel';
  static const String listHorizontal = 'lista-horizontal';
  static const String pagination = 'paginação';
  static const String refreshIndicator = 'atualizacao-indicador';
  static const String categoryChip = 'chip-categoria';

  // Examples section
  static const String examples = 'exemplos';
  static const String exampleList = 'exemplo-tela-lista';
  static const String designSystemDocs = 'exemplo-docs';
  static const String sideMenu = 'exemplo-menu-lateral';
  static const String timeline = 'exemplo-timeline';
  static const String dataTable = 'exemplo-tabela';
}

/// Maps route paths to their corresponding menu item IDs.
class RouteMapping {
  RouteMapping._();

  static const Map<String, String> pathToId = {
    AppRoutes.home: 'home',
    AppRoutes.gettingStarted: 'getting-started',
    AppRoutes.tokens: 'tokens',
    AppRoutes.principles: 'principles',
    AppRoutes.colors: 'theme',
    AppRoutes.typography: 'typography',
    AppRoutes.spacing: 'spacing',
    AppRoutes.borderRadius: 'border-radius',
    AppRoutes.shadows: 'shadows',
    AppRoutes.iconsCatalog: 'icons-catalog',
    AppRoutes.iconButton: 'icon-button',
    AppRoutes.buttonVariants: 'button-variants',
    AppRoutes.buttonStates: 'button-states',
    AppRoutes.buttonSizes: 'button-sizes',
    AppRoutes.input: 'input',
    AppRoutes.searchField: 'search-field',
    AppRoutes.selectionGroup: 'selection-group',
    AppRoutes.chosen: 'chosen',
    AppRoutes.card: 'card',
    AppRoutes.layoutGrid: 'layout-grid',
    AppRoutes.gridView: 'grid-view',
    AppRoutes.scaffold: 'scaffold',
    AppRoutes.appBar: 'app-bar',
    AppRoutes.bottomNav: 'bottom-nav',
    AppRoutes.fixedBottomBar: 'fixed-bottom-bar',
    AppRoutes.stepIndicator: 'step-indicator',
    AppRoutes.topSnackbar: 'top-snackbar',
    AppRoutes.skeleton: 'skeleton',
    AppRoutes.emptyState: 'empty-state',
    AppRoutes.carousel: 'carousel',
    AppRoutes.listHorizontal: 'list-horizontal',
    AppRoutes.pagination: 'pagination',
    AppRoutes.refreshIndicator: 'refresh-indicator',
    AppRoutes.categoryChip: 'category-chip',
    AppRoutes.examples: 'examples',
  };

  static const Map<String, String> idToPath = {
    'home': AppRoutes.home,
    'getting-started': AppRoutes.gettingStarted,
    'tokens': AppRoutes.tokens,
    'principles': AppRoutes.principles,
    'theme': AppRoutes.colors,
    'typography': AppRoutes.typography,
    'spacing': AppRoutes.spacing,
    'border-radius': AppRoutes.borderRadius,
    'shadows': AppRoutes.shadows,
    'icons-catalog': AppRoutes.iconsCatalog,
    'icon-button': AppRoutes.iconButton,
    'button-variants': AppRoutes.buttonVariants,
    'button-states': AppRoutes.buttonStates,
    'button-sizes': AppRoutes.buttonSizes,
    'input': AppRoutes.input,
    'search-field': AppRoutes.searchField,
    'selection-group': AppRoutes.selectionGroup,
    'chosen': AppRoutes.chosen,
    'card': AppRoutes.card,
    'layout-grid': AppRoutes.layoutGrid,
    'grid-view': AppRoutes.gridView,
    'scaffold': AppRoutes.scaffold,
    'app-bar': AppRoutes.appBar,
    'bottom-nav': AppRoutes.bottomNav,
    'fixed-bottom-bar': AppRoutes.fixedBottomBar,
    'step-indicator': AppRoutes.stepIndicator,
    'top-snackbar': AppRoutes.topSnackbar,
    'skeleton': AppRoutes.skeleton,
    'empty-state': AppRoutes.emptyState,
    'carousel': AppRoutes.carousel,
    'list-horizontal': AppRoutes.listHorizontal,
    'pagination': AppRoutes.pagination,
    'refresh-indicator': AppRoutes.refreshIndicator,
    'category-chip': AppRoutes.categoryChip,
    'examples': AppRoutes.examples,
    'example-list': AppRoutes.exampleList,
  };

  /// Get the route path for a given menu item ID.
  static String? getPath(String id) => idToPath[id];

  /// Get the menu item ID for a given route path.
  static String? getId(String path) {
    final cleanPath = path.startsWith('/') ? path.substring(1) : path;
    final pathWithoutQuery = cleanPath.split('?').first;
    return pathToId[pathWithoutQuery];
  }
}

/// Creates the GoRouter configuration for the app.
GoRouter createAppRouter({
  required ThemeMode themeMode,
  required VoidCallback onThemeModeChanged,
}) {
  return GoRouter(
    initialLocation: '/${AppRoutes.home}',
    routes: [
      // Shell route for documentation pages (with sidebar)
      ShellRoute(
        builder: (context, state, child) {
          return DocumentationShellPage(
            themeMode: themeMode,
            onThemeModeChanged: onThemeModeChanged,
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: '/${AppRoutes.home}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const HomePage()),
          ),
          GoRoute(
            path: '/${AppRoutes.gettingStarted}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const GettingStartedPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.tokens}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const TokensPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.principles}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const PrinciplesPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.colors}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const ColorsPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.typography}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const TypographyPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.spacing}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SpacingPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.borderRadius}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const BorderRadiusPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.shadows}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ShadowsPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.iconsCatalog}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const IconsCatalogPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.iconButton}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const IconButtonPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.buttonVariants}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ButtonVariantsPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.buttonStates}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ButtonStatesPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.buttonSizes}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ButtonSizesPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.input}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const InputPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.searchField}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SearchFieldPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.selectionGroup}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SelectionGroupPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.chosen}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const ChosenPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.card}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const CardPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.layoutGrid}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const LayoutGridPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.gridView}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const GridViewPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.scaffold}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ScaffoldPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.appBar}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const AppBarPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.bottomNav}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const BottomNavPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.fixedBottomBar}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const FixedBottomBarPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.stepIndicator}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const StepIndicatorPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.topSnackbar}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const TopSnackbarPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.skeleton}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SkeletonPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.emptyState}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const EmptyStatePage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.carousel}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const CarouselPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.listHorizontal}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ListHorizontalPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.pagination}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const PaginationPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.refreshIndicator}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const RefreshIndicatorPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.categoryChip}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const CategoryChipPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.examples}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ExamplesPage(),
            ),
          ),
        ],
      ),
      // Example detail routes (opened in NEW stack - outside ShellRoute)
      GoRoute(
        path: '/${AppRoutes.exampleList}',
        name: AppRoutes.exampleList,
        pageBuilder: (context, state) {
          final page = state.extra;
          return MaterialPage(
            key: state.pageKey,
            child: page is Widget ? page : const ExampleListPage(),
          );
        },
      ),
    ],
    errorPageBuilder: (context, state) =>
        NoTransitionPage(key: state.pageKey, child: const HomePage()),
  );
}
