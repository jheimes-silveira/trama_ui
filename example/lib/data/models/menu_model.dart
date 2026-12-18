import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../presentation/pages/introduction/home_page.dart';
import '../../presentation/pages/introduction/getting_started_page.dart';
import '../../presentation/pages/introduction/tokens_page.dart';
import '../../presentation/pages/introduction/principles_page.dart';
import '../../presentation/pages/containers/card_page.dart';
import '../../presentation/pages/containers/grid_view_page.dart';
import '../../presentation/pages/containers/layout_grid_page.dart';
import '../../presentation/pages/data_presentation/accordion_page.dart';
import '../../presentation/pages/data_presentation/avatar_page.dart';
import '../../presentation/pages/data_presentation/badge_page.dart';
import '../../presentation/pages/data_presentation/calendar_page.dart';
import '../../presentation/pages/data_presentation/item_group_page.dart';
import '../../presentation/pages/data_presentation/item_page.dart';
import '../../presentation/pages/data_presentation/line_calendar_page.dart';
import '../../presentation/pages/data_presentation/tr_json_view_page.dart';
import '../../presentation/pages/data_presentation/tr_scheduler_page.dart';
import '../../presentation/pages/examples/examples_page.dart';
import '../../presentation/pages/feedback/alert/alert_page.dart';
import '../../presentation/pages/feedback/empty_state/empty_state_page.dart';
import '../../presentation/pages/feedback/progress/progress_page.dart';
import '../../presentation/pages/feedback/skeleton/skeleton_page.dart';
import '../../presentation/pages/feedback/top_snackbar/top_snackbar_page.dart';
import '../../presentation/pages/form/autocomplete/autocomplete_page.dart';
import '../../presentation/pages/form/button/button_page.dart';
import '../../presentation/pages/form/checkbox/checkbox_page.dart';
import '../../presentation/pages/form/date_field/date_field_page.dart';
import '../../presentation/pages/form/label/label_page.dart';
import '../../presentation/pages/form/multi_select/multi_select_page.dart';
import '../../presentation/pages/form/otp_field/otp_field_page.dart';
import '../../presentation/pages/form/picker/picker_page.dart';
import '../../presentation/pages/form/radio/radio_page.dart';
import '../../presentation/pages/form/select_group/select_group_page.dart';
import '../../presentation/pages/form/select/select_page.dart';
import '../../presentation/pages/form/slider/slider_page.dart';
import '../../presentation/pages/form/switch/switch_page.dart';
import '../../presentation/pages/form/text_field/text_field_page.dart';
import '../../presentation/pages/form/text_form_field/text_form_field_page.dart';
import '../../presentation/pages/form/time_field/time_field_page.dart';
import '../../presentation/pages/form/time_picker/time_picker_page.dart';
import '../../presentation/pages/foundation/collapsible/collapsible_page.dart';
import '../../presentation/pages/iconography/icon_button_page.dart';
import '../../presentation/pages/iconography/icons_catalog_page.dart';
import '../../presentation/pages/inputs/chosen/chosen_page.dart';
import '../../presentation/pages/inputs/input/input_page.dart';
import '../../presentation/pages/inputs/search_field/search_field_page.dart';
import '../../presentation/pages/inputs/selection_group/selection_group_page.dart';
import '../../presentation/pages/layout/divider/divider_page.dart';
import '../../presentation/pages/layout/resizable/resizable_page.dart';
import '../../presentation/pages/layout/scaffold/scaffold_page.dart'
    as layout_pages;
import '../../presentation/pages/lists/carousel/carousel_page.dart';
import '../../presentation/pages/lists/category_chip/category_chip_page.dart';
import '../../presentation/pages/lists/list_horizontal/list_horizontal_page.dart';
import '../../presentation/pages/lists/refresh_indicator/refresh_indicator_page.dart';
import '../../presentation/pages/navigation/app_bar/app_bar_page.dart';
import '../../presentation/pages/navigation/bottom_navigation_bar/bottom_navigation_bar_page.dart';
import '../../presentation/pages/navigation/breadcrumb/breadcrumb_page.dart';
import '../../presentation/pages/navigation/fixed_bottom_bar/fixed_bottom_bar_page.dart';
import '../../presentation/pages/navigation/header/header_page.dart';
import '../../presentation/pages/navigation/pagination/pagination_page.dart';
import '../../presentation/pages/navigation/sidebar/sidebar_page.dart';
import '../../presentation/pages/navigation/step_indicator/step_indicator_page.dart';
import '../../presentation/pages/navigation/tabs/tabs_page.dart';
import '../../presentation/pages/overlay/context_menu/context_menu_page.dart';
import '../../presentation/pages/overlay/dialog/dialog_page.dart';
import '../../presentation/pages/overlay/persistent_sheet/persistent_sheet_page.dart';
import '../../presentation/pages/overlay/popover_menu/popover_menu_page.dart';
import '../../presentation/pages/overlay/popover/popover_page.dart';
import '../../presentation/pages/overlay/sheet/sheet_page.dart';
import '../../presentation/pages/overlay/toast/toast_page.dart';
import '../../presentation/pages/overlay/tooltip/tooltip_page.dart';
import '../../presentation/pages/specialized/data_table_page.dart';
import '../../presentation/pages/specialized/tr_table/tr_table_page.dart';
import '../../presentation/pages/specialized/document_viewer_page.dart';
import '../../presentation/pages/specialized/enterprise_status_page.dart';
import '../../presentation/pages/specialized/fading_network_product_image_page.dart';
import '../../presentation/pages/specialized/html_text_page.dart';
import '../../presentation/pages/specialized/paged_grid_view_page.dart';
import '../../presentation/pages/specialized/pdf_viewer_page.dart';
import '../../presentation/pages/specialized/product_description_webview_page.dart';
import '../../presentation/pages/specialized/product_image_empty_page.dart';
import '../../presentation/pages/specialized/side_menu_page.dart';
import '../../presentation/pages/specialized/timeline_page.dart';
import '../../presentation/pages/theme/border_radius_page.dart';
import '../../presentation/pages/theme/colors_page.dart';
import '../../presentation/pages/theme/shadows_page.dart';
import '../../presentation/pages/theme/spacing_page.dart';
import '../../presentation/pages/theme/typography_page.dart';
import '../../presentation/pages/tile/select_menu_tile/select_menu_tile_page.dart';
import '../../presentation/pages/tile/select_tile_group/select_tile_group_page.dart';
import '../../presentation/pages/tile/tile_group/tile_group_page.dart';
import '../../presentation/pages/tile/tile/tile_page.dart';

/// Menu section model with ID for expand/collapse support.
class MenuSectionModel {
  final String id;
  final String title;
  final TrIconData? icon;
  final List<MenuItemModel> items;

  const MenuSectionModel({
    required this.id,
    required this.title,
    this.icon,
    this.items = const [],
  });

  /// Convert to TrMenuSection for TrExpandableSideMenu.
  TrMenuSection toTrMenuSection() {
    return TrMenuSection(
      id: id,
      title: title,
      icon: icon,
      items: items.map((item) => item.toDSMenuItem()).toList(),
    );
  }
}

/// Menu item model with optional children for nested menus.
class MenuItemModel {
  final String id;
  final String title;
  final String? subtitle;
  final TrIconData icon;
  final TrIconData? selectedIcon;
  final String? badge;
  final List<MenuItemModel> children;
  final Widget Function()? pageBuilder;

  const MenuItemModel({
    required this.id,
    required this.title,
    this.subtitle,
    required this.icon,
    this.selectedIcon,
    this.badge,
    this.children = const [],
    this.pageBuilder,
  });

  bool get hasChildren => children.isNotEmpty;
  bool get hasPage => pageBuilder != null;

  /// Convert to TrMenuItem for TrExpandableSideMenu.
  TrMenuItem toDSMenuItem() {
    return TrMenuItem(
      id: id,
      title: title,
      icon: icon,
      selectedIcon: selectedIcon,
      badge: badge,
      children: children.map((child) => child.toDSMenuItem()).toList(),
    );
  }
}

/// Generates the menu sections for the Trama UI documentation app,
/// organized into the 9 thematic categories (including `Containers`)
/// plus `Especializados`, preserving `Introdução`, `Fundamentos`,
/// `Iconografia`, and `Exemplos`.
/// Internal helpers (`focused_outline`, `portal`, `tappable`) and the
/// loose `buttons/*` pages are intentionally excluded from the menu.
List<MenuSectionModel> getMenuSections({
  Widget Function()? homePage,
  Widget Function()? colorsPage,
  Widget Function()? typographyPage,
  Widget Function()? spacingPage,
  Widget Function()? borderRadiusPage,
  Widget Function()? shadowsPage,
  Widget Function()? iconsCatalogPage,
  Widget Function()? iconButtonPage,
  Widget Function()? collapsiblePage,
  Widget Function()? dividerPage,
  Widget Function()? resizablePage,
  Widget Function()? scaffoldPage,
  Widget Function()? layoutGridPage,
  Widget Function()? gridViewPage,
  Widget Function()? fixedBottomBarPage,
  Widget Function()? alertPage,
  Widget Function()? progressPage,
  Widget Function()? topSnackbarPage,
  Widget Function()? skeletonPage,
  Widget Function()? emptyStatePage,
  Widget Function()? dialogPage,
  Widget Function()? sheetPage,
  Widget Function()? persistentSheetPage,
  Widget Function()? toastPage,
  Widget Function()? popoverPage,
  Widget Function()? popoverMenuPage,
  Widget Function()? contextMenuPage,
  Widget Function()? tooltipPage,
  Widget Function()? tilePage,
  Widget Function()? tileGroupPage,
  Widget Function()? selectTileGroupPage,
  Widget Function()? selectMenuTilePage,
  Widget Function()? accordionPage,
  Widget Function()? avatarPage,
  Widget Function()? badgePage,
  Widget Function()? calendarPage,
  Widget Function()? cardPage,
  Widget Function()? itemPage,
  Widget Function()? itemGroupPage,
  Widget Function()? lineCalendarPage,
  Widget Function()? schedulerPage,
  Widget Function()? jsonViewPage,
  Widget Function()? carouselPage,
  Widget Function()? categoryChipPage,
  Widget Function()? listHorizontalPage,
  Widget Function()? refreshIndicatorPage,
  Widget Function()? autocompletePage,
  Widget Function()? buttonPage,
  Widget Function()? checkboxPage,
  Widget Function()? dateFieldPage,
  Widget Function()? labelPage,
  Widget Function()? multiSelectPage,
  Widget Function()? otpFieldPage,
  Widget Function()? pickerPage,
  Widget Function()? radioPage,
  Widget Function()? selectPage,
  Widget Function()? selectGroupPage,
  Widget Function()? sliderPage,
  Widget Function()? switchPage,
  Widget Function()? textFieldPage,
  Widget Function()? textFormFieldPage,
  Widget Function()? timeFieldPage,
  Widget Function()? timePickerPage,
  Widget Function()? inputPage,
  Widget Function()? searchFieldPage,
  Widget Function()? selectionGroupPage,
  Widget Function()? chosenPage,
  Widget Function()? bottomNavigationBarPage,
  Widget Function()? breadcrumbPage,
  Widget Function()? headerPage,
  Widget Function()? paginationPage,
  Widget Function()? sidebarPage,
  Widget Function()? tabsPage,
  Widget Function()? appBarPage,
  Widget Function()? stepIndicatorPage,
  Widget Function()? dataTablePage,
  Widget Function()? trTablePage,
  Widget Function()? timelinePage,
  Widget Function()? pdfViewerPage,
  Widget Function()? sideMenuPage,
  Widget Function()? examplesPage,
}) {
  return [
    MenuSectionModel(
      id: 'intro',
      title: 'Introdução',
      icon: TrIcons.bookOpen,
      items: [
        MenuItemModel(
          id: 'home',
          title: 'Bem-vindo',
          icon: TrIcons.home,
          selectedIcon: TrIcons.home,
          pageBuilder: homePage ?? () => const HomePage(),
        ),
        MenuItemModel(
          id: 'getting-started',
          title: 'Como usar',
          icon: TrIcons.play,
          selectedIcon: TrIcons.play,
          pageBuilder: () => const GettingStartedPage(),
        ),
        MenuItemModel(
          id: 'tokens',
          title: 'Tokens de Design',
          icon: TrIcons.cube,
          selectedIcon: TrIcons.cube,
          pageBuilder: () => const TokensPage(),
        ),
        MenuItemModel(
          id: 'principles',
          title: 'Princípios',
          icon: TrIcons.star,
          selectedIcon: TrIcons.star,
          pageBuilder: () => const PrinciplesPage(),
        ),
      ],
    ),
    MenuSectionModel(
      id: 'fundamentos',
      title: 'Fundamentos',
      icon: TrIcons.palette,
      items: [
        MenuItemModel(
          id: 'theme',
          title: 'Cores',
          icon: TrIcons.palette,
          selectedIcon: TrIcons.palette,
          pageBuilder: colorsPage ?? () => const ColorsPage(),
        ),
        MenuItemModel(
          id: 'typography',
          title: 'Tipografia',
          icon: TrIcons.typography,
          selectedIcon: TrIcons.typography,
          pageBuilder: typographyPage ?? () => const TypographyPage(),
        ),
        MenuItemModel(
          id: 'spacing',
          title: 'Espaçamento',
          icon: TrIcons.ruler,
          selectedIcon: TrIcons.ruler,
          pageBuilder: spacingPage ?? () => const SpacingPage(),
        ),
        MenuItemModel(
          id: 'border-radius',
          title: 'Bordas',
          icon: TrIcons.square,
          selectedIcon: TrIcons.square,
          pageBuilder: borderRadiusPage ?? () => const BorderRadiusPage(),
        ),
        MenuItemModel(
          id: 'shadows',
          title: 'Sombras',
          icon: TrIcons.chartBar,
          selectedIcon: TrIcons.chartBar,
          pageBuilder: shadowsPage ?? () => const ShadowsPage(),
        ),
      ],
    ),
    MenuSectionModel(
      id: 'iconografia',
      title: 'Iconografia',
      icon: TrIcons.star,
      items: [
        MenuItemModel(
          id: 'icons-catalog',
          title: 'Catálogo de Ícones',
          icon: TrIcons.star,
          selectedIcon: TrIcons.star,
          pageBuilder: iconsCatalogPage ?? () => const IconsCatalogPage(),
        ),
        MenuItemModel(
          id: 'icon-button',
          title: 'IconButton',
          icon: TrIcons.add,
          selectedIcon: TrIcons.add,
          pageBuilder: iconButtonPage ?? () => const IconButtonPage(),
        ),
      ],
    ),
    MenuSectionModel(
      id: 'foundation',
      title: 'Foundation',
      icon: TrIcons.cube,
      items: [
        MenuItemModel(
          id: 'collapsible',
          title: 'Collapsible',
          icon: TrIcons.caretDown,
          selectedIcon: TrIcons.caretDown,
          pageBuilder: collapsiblePage ?? () => const CollapsiblePage(),
        ),
      ],
    ),
    MenuSectionModel(
      id: 'layout',
      title: 'Layout',
      icon: TrIcons.gridFour,
      items: [
        MenuItemModel(
          id: 'divider',
          title: 'Divider',
          icon: TrIcons.ruler,
          selectedIcon: TrIcons.ruler,
          pageBuilder: dividerPage ?? () => const DividerPage(),
        ),
        MenuItemModel(
          id: 'resizable',
          title: 'Resizable',
          icon: TrIcons.arrowsOutCardinal,
          selectedIcon: TrIcons.arrowsOutCardinal,
          pageBuilder: resizablePage ?? () => const ResizablePage(),
        ),
        MenuItemModel(
          id: 'scaffold',
          title: 'Scaffold',
          icon: TrIcons.appWindow,
          selectedIcon: TrIcons.appWindow,
          pageBuilder: scaffoldPage ?? () => const layout_pages.ScaffoldPage(),
        ),
        MenuItemModel(
          id: 'fixed-bottom-bar',
          title: 'FixedBottomBar',
          icon: TrIcons.chartBar,
          selectedIcon: TrIcons.chartBar,
          pageBuilder: fixedBottomBarPage ?? () => const FixedBottomBarPage(),
        ),
      ],
    ),
    MenuSectionModel(
      id: 'containers',
      title: 'Containers',
      icon: TrIcons.gridFour,
      items: [
        MenuItemModel(
          id: 'card',
          title: 'Card',
          icon: TrIcons.rectangle,
          selectedIcon: TrIcons.rectangle,
          pageBuilder: cardPage ?? () => const CardPage(),
        ),
        MenuItemModel(
          id: 'grid-view',
          title: 'GridView',
          icon: TrIcons.gridFour,
          selectedIcon: TrIcons.gridFour,
          pageBuilder: gridViewPage ?? () => const GridViewPage(),
        ),
        MenuItemModel(
          id: 'layout-grid',
          title: 'LayoutGrid',
          icon: TrIcons.gridFour,
          selectedIcon: TrIcons.gridFour,
          pageBuilder: layoutGridPage ?? () => const LayoutGridPage(),
        ),
      ],
    ),
    MenuSectionModel(
      id: 'feedback',
      title: 'Feedback',
      icon: TrIcons.bell,
      items: [
        MenuItemModel(
          id: 'alert',
          title: 'Alert',
          icon: TrIcons.bell,
          selectedIcon: TrIcons.bell,
          pageBuilder: alertPage ?? () => const AlertPage(),
        ),
        MenuItemModel(
          id: 'progress',
          title: 'Progress',
          icon: TrIcons.schedule,
          selectedIcon: TrIcons.schedule,
          pageBuilder: progressPage ?? () => const ProgressPage(),
        ),
        MenuItemModel(
          id: 'top-snackbar',
          title: 'TopSnackbar',
          icon: TrIcons.bell,
          selectedIcon: TrIcons.bell,
          pageBuilder: topSnackbarPage ?? () => const TopSnackbarPage(),
        ),
        MenuItemModel(
          id: 'skeleton',
          title: 'Skeleton',
          icon: TrIcons.schedule,
          selectedIcon: TrIcons.schedule,
          pageBuilder: skeletonPage ?? () => const SkeletonPage(),
        ),
        MenuItemModel(
          id: 'empty-state',
          title: 'EmptyState',
          icon: TrIcons.fileText,
          selectedIcon: TrIcons.fileText,
          pageBuilder: emptyStatePage ?? () => const EmptyStatePage(),
        ),
      ],
    ),
    MenuSectionModel(
      id: 'overlay',
      title: 'Overlay',
      icon: TrIcons.appWindow,
      items: [
        MenuItemModel(
          id: 'dialog',
          title: 'Dialog',
          icon: TrIcons.appWindow,
          selectedIcon: TrIcons.appWindow,
          pageBuilder: dialogPage ?? () => const DialogPage(),
        ),
        MenuItemModel(
          id: 'sheet',
          title: 'Sheet',
          icon: TrIcons.appWindow,
          selectedIcon: TrIcons.appWindow,
          pageBuilder: sheetPage ?? () => const SheetPage(),
        ),
        MenuItemModel(
          id: 'persistent-sheet',
          title: 'PersistentSheet',
          icon: TrIcons.appWindow,
          selectedIcon: TrIcons.appWindow,
          pageBuilder: persistentSheetPage ?? () => const PersistentSheetPage(),
        ),
        MenuItemModel(
          id: 'toast',
          title: 'Toast',
          icon: TrIcons.bell,
          selectedIcon: TrIcons.bell,
          pageBuilder: toastPage ?? () => const ToastPage(),
        ),
        MenuItemModel(
          id: 'popover',
          title: 'Popover',
          icon: TrIcons.appWindow,
          selectedIcon: TrIcons.appWindow,
          pageBuilder: popoverPage ?? () => const PopoverPage(),
        ),
        MenuItemModel(
          id: 'popover-menu',
          title: 'PopoverMenu',
          icon: TrIcons.menu,
          selectedIcon: TrIcons.menu,
          pageBuilder: popoverMenuPage ?? () => const PopoverMenuPage(),
        ),
        MenuItemModel(
          id: 'context-menu',
          title: 'ContextMenu',
          icon: TrIcons.menu,
          selectedIcon: TrIcons.menu,
          pageBuilder: contextMenuPage ?? () => const ContextMenuPage(),
        ),
        MenuItemModel(
          id: 'tooltip',
          title: 'Tooltip',
          icon: TrIcons.info,
          selectedIcon: TrIcons.info,
          pageBuilder: tooltipPage ?? () => const TooltipPage(),
        ),
      ],
    ),
    MenuSectionModel(
      id: 'tile',
      title: 'Tile',
      icon: TrIcons.list,
      items: [
        MenuItemModel(
          id: 'tile',
          title: 'Tile',
          icon: TrIcons.list,
          selectedIcon: TrIcons.list,
          pageBuilder: tilePage ?? () => const TilePage(),
        ),
        MenuItemModel(
          id: 'tile-group',
          title: 'TileGroup',
          icon: TrIcons.list,
          selectedIcon: TrIcons.list,
          pageBuilder: tileGroupPage ?? () => const TileGroupPage(),
        ),
        MenuItemModel(
          id: 'select-tile-group',
          title: 'SelectTileGroup',
          icon: TrIcons.checkCircle,
          selectedIcon: TrIcons.checkCircle,
          pageBuilder: selectTileGroupPage ?? () => const SelectTileGroupPage(),
        ),
        MenuItemModel(
          id: 'select-menu-tile',
          title: 'SelectMenuTile',
          icon: TrIcons.caretDown,
          selectedIcon: TrIcons.caretDown,
          pageBuilder: selectMenuTilePage ?? () => const SelectMenuTilePage(),
        ),
      ],
    ),
    MenuSectionModel(
      id: 'data-presentation',
      title: 'Data Presentation',
      icon: TrIcons.rectangle,
      items: [
        MenuItemModel(
          id: 'accordion',
          title: 'Accordion',
          icon: TrIcons.caretDown,
          selectedIcon: TrIcons.caretDown,
          pageBuilder: accordionPage ?? () => const AccordionPage(),
        ),
        MenuItemModel(
          id: 'avatar',
          title: 'Avatar',
          icon: TrIcons.user,
          selectedIcon: TrIcons.user,
          pageBuilder: avatarPage ?? () => const AvatarPage(),
        ),
        MenuItemModel(
          id: 'badge',
          title: 'Badge',
          icon: TrIcons.tag,
          selectedIcon: TrIcons.tag,
          pageBuilder: badgePage ?? () => const BadgePage(),
        ),
        MenuItemModel(
          id: 'calendar',
          title: 'Calendar',
          icon: TrIcons.calendar,
          selectedIcon: TrIcons.calendar,
          pageBuilder: calendarPage ?? () => const CalendarPage(),
        ),
        MenuItemModel(
          id: 'item',
          title: 'Item',
          icon: TrIcons.list,
          selectedIcon: TrIcons.list,
          pageBuilder: itemPage ?? () => const ItemPage(),
        ),
        MenuItemModel(
          id: 'item-group',
          title: 'ItemGroup',
          icon: TrIcons.list,
          selectedIcon: TrIcons.list,
          pageBuilder: itemGroupPage ?? () => const ItemGroupPage(),
        ),
        MenuItemModel(
          id: 'line-calendar',
          title: 'LineCalendar',
          icon: TrIcons.calendar,
          selectedIcon: TrIcons.calendar,
          pageBuilder: lineCalendarPage ?? () => const LineCalendarPage(),
        ),
        MenuItemModel(
          id: 'tr-scheduler',
          title: 'Scheduler',
          icon: TrIcons.calendar,
          selectedIcon: TrIcons.calendar,
          pageBuilder: schedulerPage ?? () => const TrSchedulerPage(),
        ),
        MenuItemModel(
          id: 'tr-json-view',
          title: 'JsonView',
          icon: TrIcons.fileText,
          selectedIcon: TrIcons.fileText,
          pageBuilder: jsonViewPage ?? () => const TrJsonViewPage(),
        ),
        MenuItemModel(
          id: 'carousel',
          title: 'CarouselSlider',
          icon: TrIcons.images,
          selectedIcon: TrIcons.images,
          pageBuilder: carouselPage ?? () => const CarouselPage(),
        ),
        MenuItemModel(
          id: 'category-chip',
          title: 'CategoryChip',
          icon: TrIcons.tag,
          selectedIcon: TrIcons.tag,
          pageBuilder: categoryChipPage ?? () => const CategoryChipPage(),
        ),
        MenuItemModel(
          id: 'list-horizontal',
          title: 'ListHorizontal',
          icon: TrIcons.list,
          selectedIcon: TrIcons.list,
          pageBuilder: listHorizontalPage ?? () => const ListHorizontalPage(),
        ),
        MenuItemModel(
          id: 'refresh-indicator',
          title: 'RefreshIndicator',
          icon: TrIcons.refresh,
          selectedIcon: TrIcons.refresh,
          pageBuilder:
              refreshIndicatorPage ?? () => const RefreshIndicatorPage(),
        ),
      ],
    ),
    MenuSectionModel(
      id: 'form',
      title: 'Form',
      icon: TrIcons.fileText,
      items: [
        MenuItemModel(
          id: 'autocomplete',
          title: 'Autocomplete',
          icon: TrIcons.search,
          selectedIcon: TrIcons.search,
          pageBuilder: autocompletePage ?? () => const AutocompletePage(),
        ),
        MenuItemModel(
          id: 'button',
          title: 'Button',
          icon: TrIcons.add,
          selectedIcon: TrIcons.add,
          pageBuilder: buttonPage ?? () => const ButtonPage(),
        ),
        MenuItemModel(
          id: 'checkbox',
          title: 'Checkbox',
          icon: TrIcons.checkCircle,
          selectedIcon: TrIcons.checkCircle,
          pageBuilder: checkboxPage ?? () => const CheckboxPage(),
        ),
        MenuItemModel(
          id: 'date-field',
          title: 'DateField',
          icon: TrIcons.calendar,
          selectedIcon: TrIcons.calendar,
          pageBuilder: dateFieldPage ?? () => const DateFieldPage(),
        ),
        MenuItemModel(
          id: 'label',
          title: 'Label',
          icon: TrIcons.tag,
          selectedIcon: TrIcons.tag,
          pageBuilder: labelPage ?? () => const LabelPage(),
        ),
        MenuItemModel(
          id: 'multi-select',
          title: 'MultiSelect',
          icon: TrIcons.list,
          selectedIcon: TrIcons.list,
          pageBuilder: multiSelectPage ?? () => const MultiSelectPage(),
        ),
        MenuItemModel(
          id: 'otp-field',
          title: 'OtpField',
          icon: TrIcons.textField,
          selectedIcon: TrIcons.textField,
          pageBuilder: otpFieldPage ?? () => const OtpFieldPage(),
        ),
        MenuItemModel(
          id: 'picker',
          title: 'Picker',
          icon: TrIcons.caretDown,
          selectedIcon: TrIcons.caretDown,
          pageBuilder: pickerPage ?? () => const PickerPage(),
        ),
        MenuItemModel(
          id: 'radio',
          title: 'Radio',
          icon: TrIcons.checkCircle,
          selectedIcon: TrIcons.checkCircle,
          pageBuilder: radioPage ?? () => const RadioPage(),
        ),
        MenuItemModel(
          id: 'select',
          title: 'Select',
          icon: TrIcons.caretDown,
          selectedIcon: TrIcons.caretDown,
          pageBuilder: selectPage ?? () => const SelectPage(),
        ),
        MenuItemModel(
          id: 'select-group',
          title: 'SelectGroup',
          icon: TrIcons.list,
          selectedIcon: TrIcons.list,
          pageBuilder: selectGroupPage ?? () => const SelectGroupPage(),
        ),
        MenuItemModel(
          id: 'slider',
          title: 'Slider',
          icon: TrIcons.ruler,
          selectedIcon: TrIcons.ruler,
          pageBuilder: sliderPage ?? () => const SliderPage(),
        ),
        MenuItemModel(
          id: 'switch',
          title: 'Switch',
          icon: TrIcons.checkCircle,
          selectedIcon: TrIcons.checkCircle,
          pageBuilder: switchPage ?? () => const SwitchPage(),
        ),
        MenuItemModel(
          id: 'text-field',
          title: 'TextField',
          icon: TrIcons.textField,
          selectedIcon: TrIcons.textField,
          pageBuilder: textFieldPage ?? () => const TextFieldPage(),
        ),
        MenuItemModel(
          id: 'text-form-field',
          title: 'TextFormField',
          icon: TrIcons.textField,
          selectedIcon: TrIcons.textField,
          pageBuilder: textFormFieldPage ?? () => const TextFormFieldPage(),
        ),
        MenuItemModel(
          id: 'time-field',
          title: 'TimeField',
          icon: TrIcons.schedule,
          selectedIcon: TrIcons.schedule,
          pageBuilder: timeFieldPage ?? () => const TimeFieldPage(),
        ),
        MenuItemModel(
          id: 'time-picker',
          title: 'TimePicker',
          icon: TrIcons.schedule,
          selectedIcon: TrIcons.schedule,
          pageBuilder: timePickerPage ?? () => const TimePickerPage(),
        ),
        MenuItemModel(
          id: 'input',
          title: 'Input',
          icon: TrIcons.textField,
          selectedIcon: TrIcons.textField,
          pageBuilder: inputPage ?? () => const InputPage(),
        ),
        MenuItemModel(
          id: 'search-field',
          title: 'SearchField',
          icon: TrIcons.search,
          selectedIcon: TrIcons.search,
          pageBuilder: searchFieldPage ?? () => const SearchFieldPage(),
        ),
        MenuItemModel(
          id: 'selection-group',
          title: 'SelectionGroup',
          icon: TrIcons.list,
          selectedIcon: TrIcons.list,
          pageBuilder: selectionGroupPage ?? () => const SelectionGroupPage(),
        ),
        MenuItemModel(
          id: 'chosen',
          title: 'Chosen',
          icon: TrIcons.caretDown,
          selectedIcon: TrIcons.caretDown,
          pageBuilder: chosenPage ?? () => const ChosenPage(),
        ),
      ],
    ),
    MenuSectionModel(
      id: 'navigation',
      title: 'Navigation',
      icon: TrIcons.navigation,
      items: [
        MenuItemModel(
          id: 'bottom-navigation-bar',
          title: 'BottomNavigationBar',
          icon: TrIcons.navigation,
          selectedIcon: TrIcons.navigation,
          pageBuilder:
              bottomNavigationBarPage ?? () => const BottomNavigationBarPage(),
        ),
        MenuItemModel(
          id: 'breadcrumb',
          title: 'Breadcrumb',
          icon: TrIcons.caretRight,
          selectedIcon: TrIcons.caretRight,
          pageBuilder: breadcrumbPage ?? () => const BreadcrumbPage(),
        ),
        MenuItemModel(
          id: 'header',
          title: 'Header',
          icon: TrIcons.menu,
          selectedIcon: TrIcons.menu,
          pageBuilder: headerPage ?? () => const HeaderPage(),
        ),
        MenuItemModel(
          id: 'pagination',
          title: 'Pagination',
          icon: TrIcons.list,
          selectedIcon: TrIcons.list,
          pageBuilder: paginationPage ?? () => const PaginationPage(),
        ),
        MenuItemModel(
          id: 'sidebar',
          title: 'Sidebar',
          icon: TrIcons.navigation,
          selectedIcon: TrIcons.navigation,
          pageBuilder: sidebarPage ?? () => const SidebarPage(),
        ),
        MenuItemModel(
          id: 'tabs',
          title: 'Tabs',
          icon: TrIcons.appWindow,
          selectedIcon: TrIcons.appWindow,
          pageBuilder: tabsPage ?? () => const TabsPage(),
        ),
        MenuItemModel(
          id: 'app-bar',
          title: 'AppBar',
          icon: TrIcons.menu,
          selectedIcon: TrIcons.menu,
          pageBuilder: appBarPage ?? () => const AppBarPage(),
        ),
        MenuItemModel(
          id: 'step-indicator',
          title: 'StepIndicator',
          icon: TrIcons.list,
          selectedIcon: TrIcons.list,
          pageBuilder: stepIndicatorPage ?? () => const StepIndicatorPage(),
        ),
      ],
    ),
    MenuSectionModel(
      id: 'especializados',
      title: 'Especializados',
      icon: TrIcons.table,
      items: [
        MenuItemModel(
          id: 'data-table',
          title: 'DataTable',
          icon: TrIcons.table,
          selectedIcon: TrIcons.table,
          pageBuilder: dataTablePage ?? () => const DataTablePage(),
        ),
        MenuItemModel(
          id: 'tr-table',
          title: 'TrTable',
          icon: TrIcons.table,
          selectedIcon: TrIcons.table,
          pageBuilder: trTablePage ?? () => const TrTablePage(),
        ),
        MenuItemModel(
          id: 'timeline',
          title: 'Timeline',
          icon: TrIcons.schedule,
          selectedIcon: TrIcons.schedule,
          pageBuilder: timelinePage ?? () => const TimelinePage(),
        ),
        MenuItemModel(
          id: 'pdf-viewer',
          title: 'PDF Viewer',
          icon: TrIcons.fileText,
          selectedIcon: TrIcons.fileText,
          pageBuilder: pdfViewerPage ?? () => const PdfViewerPage(),
        ),
        MenuItemModel(
          id: 'side-menu',
          title: 'SideMenu',
          icon: TrIcons.navigation,
          selectedIcon: TrIcons.navigation,
          pageBuilder: sideMenuPage ?? () => const SideMenuPage(),
        ),
        MenuItemModel(
          id: 'document-viewer',
          title: 'DocumentViewer',
          icon: TrIcons.fileText,
          selectedIcon: TrIcons.fileText,
          pageBuilder: () => const DocumentViewerPage(),
        ),
        MenuItemModel(
          id: 'enterprise-status',
          title: 'EnterpriseStatus',
          icon: TrIcons.checkCircle,
          selectedIcon: TrIcons.checkCircle,
          pageBuilder: () => const EnterpriseStatusPage(),
        ),
        MenuItemModel(
          id: 'fading-network-product-image',
          title: 'FadingNetworkProductImage',
          icon: TrIcons.images,
          selectedIcon: TrIcons.images,
          pageBuilder: () => const FadingNetworkProductImagePage(),
        ),
        MenuItemModel(
          id: 'html-text',
          title: 'HtmlText',
          icon: TrIcons.fileText,
          selectedIcon: TrIcons.fileText,
          pageBuilder: () => const HtmlTextPage(),
        ),
        MenuItemModel(
          id: 'paged-grid-view',
          title: 'PagedGridView',
          icon: TrIcons.gridFour,
          selectedIcon: TrIcons.gridFour,
          pageBuilder: () => const PagedGridViewPage(),
        ),
        MenuItemModel(
          id: 'product-description-webview',
          title: 'ProductDescriptionWebView',
          icon: TrIcons.fileText,
          selectedIcon: TrIcons.fileText,
          pageBuilder: () => const ProductDescriptionWebViewPage(),
        ),
        MenuItemModel(
          id: 'product-image-empty',
          title: 'ProductImageEmpty',
          icon: TrIcons.images,
          selectedIcon: TrIcons.images,
          pageBuilder: () => const ProductImageEmptyPage(),
        ),
      ],
    ),
    MenuSectionModel(
      id: 'exemplos',
      title: 'Exemplos',
      icon: TrIcons.appWindow,
      items: [
        MenuItemModel(
          id: 'examples',
          title: 'Exemplos Práticos',
          icon: TrIcons.appWindow,
          selectedIcon: TrIcons.appWindow,
          pageBuilder: examplesPage ?? () => const ExamplesPage(),
        ),
      ],
    ),
  ];
}
