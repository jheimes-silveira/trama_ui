import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../pages/placeholder_pages.dart';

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

/// Generates the menu sections for the Trama UI documentation app.
List<MenuSectionModel> getMenuSections({
  required Widget Function() homePage,
  required Widget Function() colorsPage,
  required Widget Function() typographyPage,
  required Widget Function() spacingPage,
  required Widget Function() borderRadiusPage,
  required Widget Function() shadowsPage,
  required Widget Function() iconsCatalogPage,
  required Widget Function() iconButtonPage,
  required Widget Function() buttonVariantsPage,
  required Widget Function() buttonStatesPage,
  required Widget Function() buttonSizesPage,
  required Widget Function() inputPage,
  required Widget Function() searchFieldPage,
  required Widget Function() selectionGroupPage,
  required Widget Function() chosenPage,
  required Widget Function() cardPage,
  required Widget Function() layoutGridPage,
  required Widget Function() gridViewPage,
  required Widget Function() scaffoldPage,
  required Widget Function() appBarPage,
  required Widget Function() bottomNavPage,
  required Widget Function() fixedBottomBarPage,
  required Widget Function() stepIndicatorPage,
  required Widget Function() topSnackbarPage,
  required Widget Function() skeletonPage,
  required Widget Function() emptyStatePage,
  required Widget Function() carouselPage,
  required Widget Function() listHorizontalPage,
  required Widget Function() paginationPage,
  required Widget Function() refreshIndicatorPage,
  required Widget Function() categoryChipPage,
  required Widget Function() examplesPage,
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
          pageBuilder: homePage,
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
          pageBuilder: colorsPage,
        ),
        MenuItemModel(
          id: 'typography',
          title: 'Tipografia',
          icon: TrIcons.typography,
          selectedIcon: TrIcons.typography,
          pageBuilder: typographyPage,
        ),
        MenuItemModel(
          id: 'spacing',
          title: 'Espaçamento',
          icon: TrIcons.ruler,
          selectedIcon: TrIcons.ruler,
          pageBuilder: spacingPage,
        ),
        MenuItemModel(
          id: 'border-radius',
          title: 'Bordas',
          icon: TrIcons.square,
          selectedIcon: TrIcons.square,
          pageBuilder: borderRadiusPage,
        ),
        MenuItemModel(
          id: 'shadows',
          title: 'Sombras',
          icon: TrIcons.chartBar,
          selectedIcon: TrIcons.chartBar,
          pageBuilder: shadowsPage,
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
          pageBuilder: iconsCatalogPage,
        ),
        MenuItemModel(
          id: 'icon-button',
          title: 'IconButton',
          icon: TrIcons.add,
          selectedIcon: TrIcons.add,
          pageBuilder: iconButtonPage,
        ),
      ],
    ),
    MenuSectionModel(
      id: 'botoes',
      title: 'Botões',
      icon: TrIcons.add,
      items: [
        MenuItemModel(
          id: 'button-variants',
          title: 'Variantes',
          icon: TrIcons.add,
          selectedIcon: TrIcons.add,
          pageBuilder: buttonVariantsPage,
        ),
        MenuItemModel(
          id: 'button-states',
          title: 'Estados',
          icon: TrIcons.checkCircle,
          selectedIcon: TrIcons.checkCircle,
          pageBuilder: buttonStatesPage,
        ),
        MenuItemModel(
          id: 'button-sizes',
          title: 'Tamanhos',
          icon: TrIcons.chartBar,
          selectedIcon: TrIcons.chartBar,
          pageBuilder: buttonSizesPage,
        ),
      ],
    ),
    MenuSectionModel(
      id: 'inputs',
      title: 'Inputs',
      icon: TrIcons.fileText,
      items: [
        MenuItemModel(
          id: 'input',
          title: 'Input',
          icon: TrIcons.textField,
          selectedIcon: TrIcons.textField,
          pageBuilder: inputPage,
        ),
        MenuItemModel(
          id: 'search-field',
          title: 'SearchField',
          icon: TrIcons.search,
          selectedIcon: TrIcons.search,
          pageBuilder: searchFieldPage,
        ),
        MenuItemModel(
          id: 'selection-group',
          title: 'SelectionGroup',
          icon: TrIcons.list,
          selectedIcon: TrIcons.list,
          pageBuilder: selectionGroupPage,
        ),
        MenuItemModel(
          id: 'chosen',
          title: 'Chosen',
          icon: TrIcons.caretDown,
          selectedIcon: TrIcons.caretDown,
          pageBuilder: chosenPage,
        ),
      ],
    ),
    MenuSectionModel(
      id: 'containers',
      title: 'Containers',
      icon: TrIcons.rectangle,
      items: [
        MenuItemModel(
          id: 'card',
          title: 'Card',
          icon: TrIcons.rectangle,
          selectedIcon: TrIcons.rectangle,
          pageBuilder: cardPage,
        ),
        MenuItemModel(
          id: 'layout-grid',
          title: 'LayoutGrid',
          icon: TrIcons.gridFour,
          selectedIcon: TrIcons.gridFour,
          pageBuilder: layoutGridPage,
        ),
        MenuItemModel(
          id: 'grid-view',
          title: 'GridView',
          icon: TrIcons.gridFour,
          selectedIcon: TrIcons.gridFour,
          pageBuilder: gridViewPage,
        ),
      ],
    ),
    MenuSectionModel(
      id: 'navegacao',
      title: 'Navegação',
      icon: TrIcons.appWindow,
      items: [
        MenuItemModel(
          id: 'scaffold',
          title: 'Scaffold',
          icon: TrIcons.appWindow,
          selectedIcon: TrIcons.appWindow,
          pageBuilder: scaffoldPage,
        ),
        MenuItemModel(
          id: 'app-bar',
          title: 'AppBar',
          icon: TrIcons.menu,
          selectedIcon: TrIcons.menu,
          pageBuilder: appBarPage,
        ),
        MenuItemModel(
          id: 'bottom-nav',
          title: 'BottomNavigationBar',
          icon: TrIcons.bell,
          selectedIcon: TrIcons.bell,
          pageBuilder: bottomNavPage,
        ),
        MenuItemModel(
          id: 'fixed-bottom-bar',
          title: 'FixedBottomBar',
          icon: TrIcons.chartBar,
          selectedIcon: TrIcons.chartBar,
          pageBuilder: fixedBottomBarPage,
        ),
        MenuItemModel(
          id: 'step-indicator',
          title: 'StepIndicator',
          icon: TrIcons.list,
          selectedIcon: TrIcons.list,
          pageBuilder: stepIndicatorPage,
        ),
      ],
    ),
    MenuSectionModel(
      id: 'feedback',
      title: 'Feedback',
      icon: TrIcons.bell,
      items: [
        MenuItemModel(
          id: 'top-snackbar',
          title: 'TopSnackbar',
          icon: TrIcons.bell,
          selectedIcon: TrIcons.bell,
          pageBuilder: topSnackbarPage,
        ),
        MenuItemModel(
          id: 'skeleton',
          title: 'Skeleton',
          icon: TrIcons.schedule,
          selectedIcon: TrIcons.schedule,
          pageBuilder: skeletonPage,
        ),
        MenuItemModel(
          id: 'empty-state',
          title: 'EmptyState',
          icon: TrIcons.fileText,
          selectedIcon: TrIcons.fileText,
          pageBuilder: emptyStatePage,
        ),
      ],
    ),
    MenuSectionModel(
      id: 'listas',
      title: 'Listas',
      icon: TrIcons.list,
      items: [
        MenuItemModel(
          id: 'carousel',
          title: 'CarouselSlider',
          icon: TrIcons.images,
          selectedIcon: TrIcons.images,
          pageBuilder: carouselPage,
        ),
        MenuItemModel(
          id: 'list-horizontal',
          title: 'ListHorizontal',
          icon: TrIcons.list,
          selectedIcon: TrIcons.list,
          pageBuilder: listHorizontalPage,
        ),
        MenuItemModel(
          id: 'pagination',
          title: 'Pagination',
          icon: TrIcons.list,
          selectedIcon: TrIcons.list,
          pageBuilder: paginationPage,
        ),
        MenuItemModel(
          id: 'refresh-indicator',
          title: 'RefreshIndicator',
          icon: TrIcons.refresh,
          selectedIcon: TrIcons.refresh,
          pageBuilder: refreshIndicatorPage,
        ),
        MenuItemModel(
          id: 'category-chip',
          title: 'CategoryChip',
          icon: TrIcons.tag,
          selectedIcon: TrIcons.tag,
          pageBuilder: categoryChipPage,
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
          pageBuilder: examplesPage,
        ),
      ],
    ),
  ];
}
