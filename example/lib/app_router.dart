import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'presentation/pages/introduction/home_page.dart';
import 'presentation/pages/introduction/getting_started_page.dart';
import 'presentation/pages/introduction/tokens_page.dart';
import 'presentation/pages/introduction/principles_page.dart';
import 'presentation/pages/containers/card_page.dart';
import 'presentation/pages/containers/grid_view_page.dart';
import 'presentation/pages/containers/layout_grid_page.dart';
import 'presentation/pages/data_presentation/accordion_page.dart';
import 'presentation/pages/data_presentation/avatar_page.dart';
import 'presentation/pages/data_presentation/badge_page.dart';
import 'presentation/pages/data_presentation/calendar_page.dart';
import 'presentation/pages/data_presentation/item_group_page.dart';
import 'presentation/pages/data_presentation/item_page.dart';
import 'presentation/pages/data_presentation/line_calendar_page.dart';
import 'presentation/pages/data_presentation/tr_json_view_page.dart';
import 'presentation/pages/data_presentation/tr_scheduler_page.dart';
import 'presentation/pages/examples/design_system_docs_page.dart';
import 'presentation/pages/examples/example_list_page.dart';
import 'presentation/pages/examples/examples_page.dart';
import 'presentation/pages/feedback/alert/alert_page.dart';
import 'presentation/pages/feedback/empty_state/empty_state_page.dart';
import 'presentation/pages/feedback/progress/progress_page.dart';
import 'presentation/pages/feedback/skeleton/skeleton_page.dart';
import 'presentation/pages/feedback/top_snackbar/top_snackbar_page.dart';
import 'presentation/pages/form/autocomplete/autocomplete_page.dart';
import 'presentation/pages/form/button/button_page.dart';
import 'presentation/pages/form/checkbox/checkbox_page.dart';
import 'presentation/pages/form/date_field/date_field_page.dart';
import 'presentation/pages/form/label/label_page.dart';
import 'presentation/pages/form/multi_select/multi_select_page.dart';
import 'presentation/pages/form/otp_field/otp_field_page.dart';
import 'presentation/pages/form/picker/picker_page.dart';
import 'presentation/pages/form/radio/radio_page.dart';
import 'presentation/pages/form/select_group/select_group_page.dart';
import 'presentation/pages/form/select/select_page.dart';
import 'presentation/pages/form/slider/slider_page.dart';
import 'presentation/pages/form/switch/switch_page.dart';
import 'presentation/pages/form/text_field/text_field_page.dart';
import 'presentation/pages/form/text_form_field/text_form_field_page.dart';
import 'presentation/pages/form/time_field/time_field_page.dart';
import 'presentation/pages/form/time_picker/time_picker_page.dart';
import 'presentation/pages/foundation/collapsible/collapsible_page.dart';
import 'presentation/pages/foundation/focused_outline/focused_outline_page.dart';
import 'presentation/pages/foundation/portal/portal_page.dart';
import 'presentation/pages/foundation/tappable/tappable_page.dart';
import 'presentation/pages/iconography/icon_button_page.dart';
import 'presentation/pages/iconography/icons_catalog_page.dart';
import 'presentation/pages/inputs/chosen/chosen_page.dart';
import 'presentation/pages/inputs/input/input_page.dart';
import 'presentation/pages/inputs/search_field/search_field_page.dart';
import 'presentation/pages/inputs/selection_group/selection_group_page.dart';
import 'presentation/pages/layout/divider/divider_page.dart';
import 'presentation/pages/layout/resizable/resizable_page.dart';
import 'presentation/pages/layout/scaffold/scaffold_page.dart' as layout_pages;
import 'presentation/pages/lists/carousel/carousel_page.dart';
import 'presentation/pages/lists/category_chip/category_chip_page.dart';
import 'presentation/pages/lists/list_horizontal/list_horizontal_page.dart';
import 'presentation/pages/lists/refresh_indicator/refresh_indicator_page.dart';
import 'presentation/pages/navigation/app_bar/app_bar_page.dart';
import 'presentation/pages/navigation/bottom_navigation_bar/bottom_navigation_bar_page.dart';
import 'presentation/pages/navigation/breadcrumb/breadcrumb_page.dart';
import 'presentation/pages/navigation/fixed_bottom_bar/fixed_bottom_bar_page.dart';
import 'presentation/pages/navigation/header/header_page.dart';
import 'presentation/pages/navigation/pagination/pagination_page.dart';
import 'presentation/pages/navigation/sidebar/sidebar_page.dart';
import 'presentation/pages/navigation/step_indicator/step_indicator_page.dart';
import 'presentation/pages/navigation/tabs/tabs_page.dart';
import 'presentation/pages/overlay/context_menu/context_menu_page.dart';
import 'presentation/pages/overlay/dialog/dialog_page.dart';
import 'presentation/pages/overlay/persistent_sheet/persistent_sheet_page.dart';
import 'presentation/pages/overlay/popover_menu/popover_menu_page.dart';
import 'presentation/pages/overlay/popover/popover_page.dart';
import 'presentation/pages/overlay/sheet/sheet_page.dart';
import 'presentation/pages/overlay/toast/toast_page.dart';
import 'presentation/pages/overlay/tooltip/tooltip_page.dart';
import 'presentation/pages/specialized/tr_table/tr_table_page.dart';
import 'presentation/pages/specialized/data_table_page.dart';

import 'presentation/pages/specialized/document_viewer_page.dart';
import 'presentation/pages/specialized/enterprise_status_page.dart';
import 'presentation/pages/specialized/fading_network_product_image_page.dart';
import 'presentation/pages/specialized/html_text_page.dart';
import 'presentation/pages/specialized/paged_grid_view_page.dart';
import 'presentation/pages/specialized/pdf_viewer_page.dart';
import 'presentation/pages/specialized/product_description_webview_page.dart';
import 'presentation/pages/specialized/product_image_empty_page.dart';
import 'presentation/pages/specialized/side_menu_page.dart';
import 'presentation/pages/specialized/timeline_page.dart';
import 'presentation/pages/theme/border_radius_page.dart';
import 'presentation/pages/theme/colors_page.dart';
import 'presentation/pages/theme/shadows_page.dart';
import 'presentation/pages/theme/spacing_page.dart';
import 'presentation/pages/theme/typography_page.dart';
import 'presentation/pages/tile/select_menu_tile/select_menu_tile_page.dart';
import 'presentation/pages/tile/select_tile_group/select_tile_group_page.dart';
import 'presentation/pages/tile/tile_group/tile_group_page.dart';
import 'presentation/pages/tile/tile/tile_page.dart';
import 'shell_page.dart';
import 'theme/catalog_theme_preset.dart';

/// Route paths (mnemonics) for URL navigation.
/// Each path represents a unique screen in the documentation.
class AppRoutes {
  AppRoutes._();

  // Introduction section
  static const String home = 'inicio';
  static const String gettingStarted = 'como-usar';
  static const String tokens = 'tokens';
  static const String principles = 'principios';

  // Foundations section (design tokens)
  static const String colors = 'cores';
  static const String typography = 'tipografia';
  static const String spacing = 'espacamento';
  static const String borderRadius = 'bordas';
  static const String shadows = 'sombras';

  // Iconography section
  static const String iconsCatalog = 'catalogo-icones';
  static const String iconButton = 'botao-icone';

  // Foundation (Wave 1)
  static const String collapsible = 'components/foundation/collapsible';
  static const String focusedOutline = 'components/foundation/focused-outline';
  static const String portal = 'components/foundation/portal';
  static const String tappable = 'components/foundation/tappable';

  // Layout (Wave 1 + exclusives)
  static const String divider = 'components/layout/divider';
  static const String resizable = 'components/layout/resizable';
  static const String scaffold = 'components/layout/scaffold';
  static const String layoutGrid = 'components/containers/layout-grid';
  static const String gridView = 'components/containers/grid-view';
  static const String fixedBottomBar = 'barra-inferior-fixa';

  // Feedback (Wave 1 + exclusives)
  static const String alert = 'components/feedback/alert';
  static const String progress = 'components/feedback/progress';
  static const String topSnackbar = 'notificacao-superior';
  static const String skeleton = 'esqueleto';
  static const String emptyState = 'estado-vazio';

  // Overlay (Wave 2)
  static const String dialog = 'components/overlay/dialog';
  static const String sheet = 'components/overlay/sheet';
  static const String persistentSheet = 'components/overlay/persistent-sheet';
  static const String toast = 'components/overlay/toast';
  static const String popover = 'components/overlay/popover';
  static const String popoverMenu = 'components/overlay/popover-menu';
  static const String contextMenu = 'components/overlay/context-menu';
  static const String tooltip = 'components/overlay/tooltip';

  // Tile (Wave 2)
  static const String tile = 'components/tile/tile';
  static const String tileGroup = 'components/tile/tile-group';
  static const String selectTileGroup = 'components/tile/select-tile-group';
  static const String selectMenuTile = 'components/tile/select-menu-tile';

  // Data Presentation (Wave 2 + exclusives)
  static const String accordion = 'components/data-presentation/accordion';
  static const String avatar = 'components/data-presentation/avatar';
  static const String badge = 'components/data-presentation/badge';
  static const String calendar = 'components/data-presentation/calendar';
  static const String card = 'components/containers/card';
  static const String item = 'components/data-presentation/item';
  static const String itemGroup = 'components/data-presentation/item-group';
  static const String lineCalendar =
      'components/data-presentation/line-calendar';
  static const String scheduler = 'components/data-presentation/scheduler';
  static const String jsonView = 'components/data-presentation/json-view';
  static const String carousel = 'carrossel';
  static const String categoryChip = 'chip-categoria';
  static const String listHorizontal = 'lista-horizontal';
  static const String refreshIndicator = 'atualizacao-indicador';

  // Form (Wave 3 + exclusives)
  static const String autocomplete = 'components/form/autocomplete';
  static const String button = 'components/form/button';
  static const String checkbox = 'components/form/checkbox';
  static const String dateField = 'components/form/date-field';
  static const String label = 'components/form/label';
  static const String multiSelect = 'components/form/multi-select';
  static const String otpField = 'components/form/otp-field';
  static const String picker = 'components/form/picker';
  static const String radio = 'components/form/radio';
  static const String select = 'components/form/select';
  static const String selectGroup = 'components/form/select-group';
  static const String slider = 'components/form/slider';
  static const String trSwitch = 'components/form/switch';
  static const String textField = 'components/form/text-field';
  static const String textFormField = 'components/form/text-form-field';
  static const String timeField = 'components/form/time-field';
  static const String timePicker = 'components/form/time-picker';
  static const String input = 'input';
  static const String searchField = 'campo-busca';
  static const String selectionGroup = 'grupo-selecao';
  static const String chosen = 'selecao-escolhida';

  // Navigation (Wave 4 + exclusives)
  static const String bottomNavigationBar =
      'components/navigation/bottom-navigation-bar';
  static const String breadcrumb = 'components/navigation/breadcrumb';
  static const String header = 'components/navigation/header';
  static const String pagination = 'components/navigation/pagination';
  static const String sidebar = 'components/navigation/sidebar';
  static const String tabs = 'components/navigation/tabs';
  static const String appBar = 'barra-app';
  static const String stepIndicator = 'indicador-passos';

  // Specialized (domain exclusives)
  static const String dataTable = 'especializados/data-table';
  static const String trTable = 'especializados/tr-table';
  static const String timeline = 'especializados/timeline';
  static const String pdfViewer = 'especializados/pdf-viewer';
  static const String sideMenu = 'especializados/side-menu';
  static const String documentViewer = 'especializados/document-viewer';
  static const String enterpriseStatus = 'especializados/enterprise-status';
  static const String fadingNetworkProductImage =
      'especializados/fading-network-product-image';
  static const String htmlText = 'especializados/html-text';
  static const String pagedGridView = 'especializados/paged-grid-view';
  static const String productDescriptionWebview =
      'especializados/product-description-webview';
  static const String productImageEmpty = 'especializados/product-image-empty';

  // Examples section
  static const String examples = 'exemplos';
  static const String exampleList = 'exemplo-tela-lista';
  static const String designSystemDocs = 'exemplo-docs';
}

/// Maps route paths to their corresponding menu item IDs bidirectionally.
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
    // Foundation (Wave 1)
    AppRoutes.collapsible: 'collapsible',
    AppRoutes.focusedOutline: 'focused-outline',
    AppRoutes.portal: 'portal',
    AppRoutes.tappable: 'tappable',
    // Layout (Wave 1 + exclusives)
    AppRoutes.divider: 'divider',
    AppRoutes.resizable: 'resizable',
    AppRoutes.scaffold: 'scaffold',
    AppRoutes.layoutGrid: 'layout-grid',
    AppRoutes.gridView: 'grid-view',
    AppRoutes.fixedBottomBar: 'fixed-bottom-bar',
    // Feedback (Wave 1 + exclusives)
    AppRoutes.alert: 'alert',
    AppRoutes.progress: 'progress',
    AppRoutes.topSnackbar: 'top-snackbar',
    AppRoutes.skeleton: 'skeleton',
    AppRoutes.emptyState: 'empty-state',
    // Overlay (Wave 2)
    AppRoutes.dialog: 'dialog',
    AppRoutes.sheet: 'sheet',
    AppRoutes.persistentSheet: 'persistent-sheet',
    AppRoutes.toast: 'toast',
    AppRoutes.popover: 'popover',
    AppRoutes.popoverMenu: 'popover-menu',
    AppRoutes.contextMenu: 'context-menu',
    AppRoutes.tooltip: 'tooltip',
    // Tile (Wave 2)
    AppRoutes.tile: 'tile',
    AppRoutes.tileGroup: 'tile-group',
    AppRoutes.selectTileGroup: 'select-tile-group',
    AppRoutes.selectMenuTile: 'select-menu-tile',
    // Data Presentation (Wave 2 + exclusives)
    AppRoutes.accordion: 'accordion',
    AppRoutes.avatar: 'avatar',
    AppRoutes.badge: 'badge',
    AppRoutes.calendar: 'calendar',
    AppRoutes.card: 'card',
    AppRoutes.item: 'item',
    AppRoutes.itemGroup: 'item-group',
    AppRoutes.lineCalendar: 'line-calendar',
    AppRoutes.scheduler: 'tr-scheduler',
    AppRoutes.jsonView: 'tr-json-view',
    AppRoutes.carousel: 'carousel',
    AppRoutes.categoryChip: 'category-chip',
    AppRoutes.listHorizontal: 'list-horizontal',
    AppRoutes.refreshIndicator: 'refresh-indicator',
    // Form (Wave 3 + exclusives)
    AppRoutes.autocomplete: 'autocomplete',
    AppRoutes.button: 'button',
    AppRoutes.checkbox: 'checkbox',
    AppRoutes.dateField: 'date-field',
    AppRoutes.label: 'label',
    AppRoutes.multiSelect: 'multi-select',
    AppRoutes.otpField: 'otp-field',
    AppRoutes.picker: 'picker',
    AppRoutes.radio: 'radio',
    AppRoutes.select: 'select',
    AppRoutes.selectGroup: 'select-group',
    AppRoutes.slider: 'slider',
    AppRoutes.trSwitch: 'switch',
    AppRoutes.textField: 'text-field',
    AppRoutes.textFormField: 'text-form-field',
    AppRoutes.timeField: 'time-field',
    AppRoutes.timePicker: 'time-picker',
    AppRoutes.input: 'input',
    AppRoutes.searchField: 'search-field',
    AppRoutes.selectionGroup: 'selection-group',
    AppRoutes.chosen: 'chosen',
    // Navigation (Wave 4 + exclusives)
    AppRoutes.bottomNavigationBar: 'bottom-navigation-bar',
    AppRoutes.breadcrumb: 'breadcrumb',
    AppRoutes.header: 'header',
    AppRoutes.pagination: 'pagination',
    AppRoutes.sidebar: 'sidebar',
    AppRoutes.tabs: 'tabs',
    AppRoutes.appBar: 'app-bar',
    AppRoutes.stepIndicator: 'step-indicator',
    // Specialized
    AppRoutes.dataTable: 'data-table',
    AppRoutes.trTable: 'tr-table',
    AppRoutes.timeline: 'timeline',
    AppRoutes.pdfViewer: 'pdf-viewer',
    AppRoutes.sideMenu: 'side-menu',
    AppRoutes.documentViewer: 'document-viewer',
    AppRoutes.enterpriseStatus: 'enterprise-status',
    AppRoutes.fadingNetworkProductImage: 'fading-network-product-image',
    AppRoutes.htmlText: 'html-text',
    AppRoutes.pagedGridView: 'paged-grid-view',
    AppRoutes.productDescriptionWebview: 'product-description-webview',
    AppRoutes.productImageEmpty: 'product-image-empty',
    // Examples
    AppRoutes.examples: 'examples',
    AppRoutes.exampleList: 'example-list',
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
    // Foundation (Wave 1)
    'collapsible': AppRoutes.collapsible,
    'focused-outline': AppRoutes.focusedOutline,
    'portal': AppRoutes.portal,
    'tappable': AppRoutes.tappable,
    // Layout (Wave 1 + exclusives)
    'divider': AppRoutes.divider,
    'resizable': AppRoutes.resizable,
    'scaffold': AppRoutes.scaffold,
    'layout-grid': AppRoutes.layoutGrid,
    'grid-view': AppRoutes.gridView,
    'fixed-bottom-bar': AppRoutes.fixedBottomBar,
    // Feedback (Wave 1 + exclusives)
    'alert': AppRoutes.alert,
    'progress': AppRoutes.progress,
    'top-snackbar': AppRoutes.topSnackbar,
    'skeleton': AppRoutes.skeleton,
    'empty-state': AppRoutes.emptyState,
    // Overlay (Wave 2)
    'dialog': AppRoutes.dialog,
    'sheet': AppRoutes.sheet,
    'persistent-sheet': AppRoutes.persistentSheet,
    'toast': AppRoutes.toast,
    'popover': AppRoutes.popover,
    'popover-menu': AppRoutes.popoverMenu,
    'context-menu': AppRoutes.contextMenu,
    'tooltip': AppRoutes.tooltip,
    // Tile (Wave 2)
    'tile': AppRoutes.tile,
    'tile-group': AppRoutes.tileGroup,
    'select-tile-group': AppRoutes.selectTileGroup,
    'select-menu-tile': AppRoutes.selectMenuTile,
    // Data Presentation (Wave 2 + exclusives)
    'accordion': AppRoutes.accordion,
    'avatar': AppRoutes.avatar,
    'badge': AppRoutes.badge,
    'calendar': AppRoutes.calendar,
    'card': AppRoutes.card,
    'item': AppRoutes.item,
    'item-group': AppRoutes.itemGroup,
    'line-calendar': AppRoutes.lineCalendar,
    'tr-scheduler': AppRoutes.scheduler,
    'tr-json-view': AppRoutes.jsonView,
    'carousel': AppRoutes.carousel,
    'category-chip': AppRoutes.categoryChip,
    'list-horizontal': AppRoutes.listHorizontal,
    'refresh-indicator': AppRoutes.refreshIndicator,
    // Form (Wave 3 + exclusives)
    'autocomplete': AppRoutes.autocomplete,
    'button': AppRoutes.button,
    'checkbox': AppRoutes.checkbox,
    'date-field': AppRoutes.dateField,
    'label': AppRoutes.label,
    'multi-select': AppRoutes.multiSelect,
    'otp-field': AppRoutes.otpField,
    'picker': AppRoutes.picker,
    'radio': AppRoutes.radio,
    'select': AppRoutes.select,
    'select-group': AppRoutes.selectGroup,
    'slider': AppRoutes.slider,
    'switch': AppRoutes.trSwitch,
    'text-field': AppRoutes.textField,
    'text-form-field': AppRoutes.textFormField,
    'time-field': AppRoutes.timeField,
    'time-picker': AppRoutes.timePicker,
    'input': AppRoutes.input,
    'search-field': AppRoutes.searchField,
    'selection-group': AppRoutes.selectionGroup,
    'chosen': AppRoutes.chosen,
    // Navigation (Wave 4 + exclusives)
    'bottom-navigation-bar': AppRoutes.bottomNavigationBar,
    'breadcrumb': AppRoutes.breadcrumb,
    'header': AppRoutes.header,
    'pagination': AppRoutes.pagination,
    'sidebar': AppRoutes.sidebar,
    'tabs': AppRoutes.tabs,
    'app-bar': AppRoutes.appBar,
    'step-indicator': AppRoutes.stepIndicator,
    // Specialized
    'data-table': AppRoutes.dataTable,
    'tr-table': AppRoutes.trTable,
    'timeline': AppRoutes.timeline,
    'pdf-viewer': AppRoutes.pdfViewer,
    'side-menu': AppRoutes.sideMenu,
    'document-viewer': AppRoutes.documentViewer,
    'enterprise-status': AppRoutes.enterpriseStatus,
    'fading-network-product-image': AppRoutes.fadingNetworkProductImage,
    'html-text': AppRoutes.htmlText,
    'paged-grid-view': AppRoutes.pagedGridView,
    'product-description-webview': AppRoutes.productDescriptionWebview,
    'product-image-empty': AppRoutes.productImageEmpty,
    // Examples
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
  required ValueGetter<ThemeMode> themeModeBuilder,
  required VoidCallback onThemeModeChanged,
  ValueGetter<CatalogThemeId>? themeIdBuilder,
  ValueChanged<CatalogThemeId>? onThemeSelected,
  Listenable? refreshListenable,
}) {
  // Reconstrói a árvore sempre que o listenable notifica (ex.:
  // CatalogThemeController), relendo os builders de tema. Sem isso, os
  // builders do GoRouter só reexecutam em navegação e as props de tema do
  // shell/páginas ficariam presas ao valor capturado na primeira montagem —
  // o seletor nunca refletiria o tema salvo/selecionado.
  Widget watched(Widget Function() build) {
    final listenable = refreshListenable;
    if (listenable == null) {
      return build();
    }
    return ListenableBuilder(
      listenable: listenable,
      builder: (context, _) => build(),
    );
  }

  return GoRouter(
    initialLocation: '/${AppRoutes.home}',
    refreshListenable: refreshListenable,
    routes: [
      // Shell route for documentation pages (with sidebar)
      ShellRoute(
        builder: (context, state, child) {
          return watched(
            () => DocumentationShellPage(
              themeMode: themeModeBuilder(),
              onThemeModeChanged: onThemeModeChanged,
              selectedTheme:
                  themeIdBuilder?.call() ?? CatalogThemeId.tramaDefault,
              onThemeSelected: onThemeSelected,
              child: child,
            ),
          );
        },
        routes: [
          // Introduction
          GoRoute(
            path: '/${AppRoutes.home}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: watched(
                () => HomePage(
                  selectedTheme:
                      themeIdBuilder?.call() ?? CatalogThemeId.tramaDefault,
                  onThemeSelected: onThemeSelected,
                  onThemeModeChanged: onThemeModeChanged,
                ),
              ),
            ),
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
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: watched(
                () => TokensPage(
                  selectedTheme:
                      themeIdBuilder?.call() ?? CatalogThemeId.tramaDefault,
                  onThemeSelected: onThemeSelected,
                  onThemeModeChanged: onThemeModeChanged,
                ),
              ),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.principles}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const PrinciplesPage(),
            ),
          ),
          // Foundations (design tokens)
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
          // Iconography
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
          // Foundation (Wave 1)
          GoRoute(
            path: '/${AppRoutes.collapsible}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const CollapsiblePage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.focusedOutline}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const FocusedOutlinePage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.portal}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const PortalPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.tappable}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const TappablePage(),
            ),
          ),
          // Layout (Wave 1 + exclusives)
          GoRoute(
            path: '/${AppRoutes.divider}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: DividerPage(
                initialTabId: state.uri.queryParameters['tab'],
              ),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.resizable}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: ResizablePage(
                initialTabId: state.uri.queryParameters['tab'],
              ),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.scaffold}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: layout_pages.ScaffoldPage(
                initialTabId: state.uri.queryParameters['tab'],
              ),
            ),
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
            path: '/${AppRoutes.fixedBottomBar}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const FixedBottomBarPage(),
            ),
          ),
          // Feedback (Wave 1 + exclusives)
          GoRoute(
            path: '/${AppRoutes.alert}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const AlertPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.progress}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ProgressPage(),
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
          // Overlay (Wave 2)
          GoRoute(
            path: '/${AppRoutes.dialog}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const DialogPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.sheet}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const SheetPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.persistentSheet}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const PersistentSheetPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.toast}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const ToastPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.popover}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const PopoverPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.popoverMenu}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const PopoverMenuPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.contextMenu}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ContextMenuPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.tooltip}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const TooltipPage(),
            ),
          ),
          // Tile (Wave 2)
          GoRoute(
            path: '/${AppRoutes.tile}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const TilePage()),
          ),
          GoRoute(
            path: '/${AppRoutes.tileGroup}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const TileGroupPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.selectTileGroup}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SelectTileGroupPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.selectMenuTile}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SelectMenuTilePage(),
            ),
          ),
          // Data Presentation (Wave 2 + exclusives)
          GoRoute(
            path: '/${AppRoutes.accordion}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AccordionPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.avatar}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const AvatarPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.badge}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const BadgePage()),
          ),
          GoRoute(
            path: '/${AppRoutes.calendar}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const CalendarPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.card}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const CardPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.item}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const ItemPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.itemGroup}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ItemGroupPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.lineCalendar}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const LineCalendarPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.scheduler}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const TrSchedulerPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.jsonView}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const TrJsonViewPage(),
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
            path: '/${AppRoutes.categoryChip}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const CategoryChipPage(),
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
            path: '/${AppRoutes.refreshIndicator}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const RefreshIndicatorPage(),
            ),
          ),
          // Form (Wave 3 + exclusives)
          GoRoute(
            path: '/${AppRoutes.autocomplete}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const AutocompletePage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.button}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const ButtonPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.checkbox}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const CheckboxPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.dateField}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const DateFieldPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.label}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const LabelPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.multiSelect}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const MultiSelectPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.otpField}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const OtpFieldPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.picker}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const PickerPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.radio}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const RadioPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.select}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const SelectPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.selectGroup}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SelectGroupPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.slider}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const SliderPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.trSwitch}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const SwitchPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.textField}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const TextFieldPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.textFormField}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const TextFormFieldPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.timeField}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const TimeFieldPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.timePicker}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const TimePickerPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.input}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: InputPage(initialTabId: state.uri.queryParameters['tab']),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.searchField}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: SearchFieldPage(
                initialTabId: state.uri.queryParameters['tab'],
              ),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.selectionGroup}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: SelectionGroupPage(
                initialTabId: state.uri.queryParameters['tab'],
              ),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.chosen}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: ChosenPage(initialTabId: state.uri.queryParameters['tab']),
            ),
          ),
          // Navigation (Wave 4 + exclusives)
          GoRoute(
            path: '/${AppRoutes.bottomNavigationBar}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const BottomNavigationBarPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.breadcrumb}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const BreadcrumbPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.header}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const HeaderPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.pagination}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const PaginationPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.sidebar}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SidebarPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.tabs}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const TabsPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.appBar}',
            pageBuilder: (context, state) =>
                NoTransitionPage(key: state.pageKey, child: const AppBarPage()),
          ),
          GoRoute(
            path: '/${AppRoutes.stepIndicator}',
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const StepIndicatorPage(),
            ),
          ),
          // Specialized (domain exclusives)
          GoRoute(
            path: '/${AppRoutes.dataTable}',
            name: AppRoutes.dataTable,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const DataTablePage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.trTable}',
            name: AppRoutes.trTable,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const TrTablePage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.timeline}',
            name: AppRoutes.timeline,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const TimelinePage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.pdfViewer}',
            name: AppRoutes.pdfViewer,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const PdfViewerPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.sideMenu}',
            name: AppRoutes.sideMenu,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const SideMenuPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.documentViewer}',
            name: AppRoutes.documentViewer,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const DocumentViewerPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.enterpriseStatus}',
            name: AppRoutes.enterpriseStatus,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const EnterpriseStatusPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.fadingNetworkProductImage}',
            name: AppRoutes.fadingNetworkProductImage,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const FadingNetworkProductImagePage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.htmlText}',
            name: AppRoutes.htmlText,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const HtmlTextPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.pagedGridView}',
            name: AppRoutes.pagedGridView,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const PagedGridViewPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.productDescriptionWebview}',
            name: AppRoutes.productDescriptionWebview,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ProductDescriptionWebViewPage(),
            ),
          ),
          GoRoute(
            path: '/${AppRoutes.productImageEmpty}',
            name: AppRoutes.productImageEmpty,
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const ProductImageEmptyPage(),
            ),
          ),
          // Examples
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
      GoRoute(
        path: '/${AppRoutes.designSystemDocs}',
        name: AppRoutes.designSystemDocs,
        pageBuilder: (context, state) {
          final page = state.extra;
          return MaterialPage(
            key: state.pageKey,
            child: page is Widget ? page : const DesignSystemDocsPage(),
          );
        },
      ),
    ],
    errorPageBuilder: (context, state) => NoTransitionPage(
      key: state.pageKey,
      child: watched(
        () => DocumentationShellPage(
          themeMode: themeModeBuilder(),
          onThemeModeChanged: onThemeModeChanged,
          selectedTheme: themeIdBuilder?.call() ?? CatalogThemeId.tramaDefault,
          onThemeSelected: onThemeSelected,
          child: const HomePage(),
        ),
      ),
    ),
  );
}
