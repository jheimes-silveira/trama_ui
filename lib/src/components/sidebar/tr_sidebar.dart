import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/collapsible/collapsible.dart';
import 'package:trama_ui/src/components/divider/divider.dart';
import 'package:trama_ui/src/components/portal/portal.dart';
import 'package:trama_ui/src/components/sidebar/tr_sidebar_catalog.dart';
import 'package:trama_ui/src/components/sidebar/tr_sidebar_controller.dart';
import 'package:trama_ui/src/components/sidebar/tr_sidebar_style.dart';
import 'package:trama_ui/src/components/tappable/tappable.dart';
import 'package:trama_ui/src/components/tr_search_field.dart';
import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icon_data.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Modo de operação de um [TrSidebarGroup].
enum TrSidebarGroupMode { expandable, navigable }

/// Ação principal destacada (CTA genérico) exibida no rodapé da sidebar
/// desktop/web e como FAB circular na barra inferior mobile.
@immutable
final class TrSidebarAction {
  /// Cria uma [TrSidebarAction].
  const TrSidebarAction({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.shortcutLabel,
    this.active = false,
  });

  /// Rótulo visível e semântico da ação (ex.: `'Falar com a IA'`, `'Novo projeto'`).
  final String label;

  /// Ícone exibido na ação.
  final TrIconData icon;

  /// Callback de intenção ao acionar o botão.
  final VoidCallback onPressed;

  /// Atalho opcional exibido como badge no modo desktop expandido (ex.: `'Ctrl+J'`).
  final String? shortcutLabel;

  /// Estado ativo confirmado pelo app.
  final bool active;
}

/// Rótulos de acessibilidade e interface do [TrSidebar], permitindo
/// internacionalização (i18n) sem textos fixos no componente.
@immutable
final class TrSidebarLabels {
  /// Cria um [TrSidebarLabels] com padrões em português (pt-BR).
  const TrSidebarLabels({
    this.searchPlaceholder = 'Buscar',
    this.searchSemanticsLabel = 'Buscar...',
    this.searchEmptyText = 'Nenhum resultado',
    this.openMenu = 'Abrir menu',
    this.menuBarLabel = 'Menu',
    this.closeMenu = 'Fechar menu',
    this.backToMenu = 'Menu',
    this.collapseSidebar = 'Recolher menu lateral',
    this.expandSidebar = 'Expandir menu lateral',
    this.collapseSubMenu = 'Recolher submenu',
    this.expandSubMenu = 'Expandir submenu',
    this.primaryActionFallback = 'Assistente',
  });

  final String searchPlaceholder;
  final String searchSemanticsLabel;
  final String searchEmptyText;
  final String openMenu;
  final String menuBarLabel;
  final String closeMenu;
  final String backToMenu;
  final String collapseSidebar;
  final String expandSidebar;
  final String collapseSubMenu;
  final String expandSubMenu;
  final String primaryActionFallback;
}

/// Modo de apresentação dos subníveis (`subGroups`) no desktop/web.
enum TrSidebarSubMenuMode {
  /// Abre um painel secundário externo ao lado da faixa principal.
  panel,

  /// Expande os subitens como uma sublista interna indentada sob o item pai.
  inline,
}

/// Um item individual de navegação dentro de [TrSidebarGroup].
@immutable
final class TrSidebarItem {
  /// Cria um [TrSidebarItem].
  const TrSidebarItem({
    required this.id,
    required this.label,
    this.icon,
    this.selected = false,
    this.onPress,
    this.semanticsLabel,
    this.description,
    this.badgeText,
    this.subGroups = const <TrSidebarGroup>[],
  });

  /// Identificador estável e obrigatório do item.
  final String id;

  /// Rótulo visível do item.
  final String label;

  /// Ícone inicial opcional.
  final TrIconData? icon;

  /// Indica se este item está atualmente ativo.
  final bool selected;

  /// Callback invocado quando o item é pressionado.
  final VoidCallback? onPress;

  /// Substituição opcional do rótulo de acessibilidade.
  final String? semanticsLabel;

  /// Descrição opcional para acessibilidade/screen reader.
  final String? description;

  /// Texto opcional de badge exibido ao lado do rótulo.
  final String? badgeText;

  /// Subgrupos de segundo nível exibidos no painel secundário desktop/web
  /// quando este item (ou um de seus subitens) está ativo.
  final List<TrSidebarGroup> subGroups;

  /// Indica se este item possui subníveis de navegação.
  bool get hasSubLevels => subGroups.isNotEmpty;
}

/// Um grupo recolhível de [TrSidebarItem]s dentro de [TrSidebar].
@immutable
final class TrSidebarGroup {
  /// Cria um [TrSidebarGroup].
  const TrSidebarGroup({
    required this.id,
    required this.label,
    required this.children,
    this.mode = TrSidebarGroupMode.expandable,
    this.destinationId,
    this.initiallyExpanded = true,
  });

  /// Identificador estável usado por [TrSidebarController] para rastrear a expansão.
  final String id;

  /// Rótulo do cabeçalho do grupo.
  final String label;

  /// Itens pertencentes a este grupo.
  final List<TrSidebarItem> children;

  /// Modo de operação do grupo: expandable (padrão) ou navigable.
  final TrSidebarGroupMode mode;

  /// ID do destino ao clicar neste grupo (para modo navigable).
  final String? destinationId;

  /// Indica se este grupo inicia expandido quando não definido explicitamente em
  /// [TrSidebarController].
  final bool initiallyExpanded;
}

/// Item de utilidade da sidebar (rodapé no desktop, topo no mobile),
/// acionado via callback e com estado confirmado pelo app.
@immutable
final class TrSidebarUtility {
  /// Cria um [TrSidebarUtility].
  const TrSidebarUtility({
    required this.id,
    required this.icon,
    required this.label,
    this.activeLabel,
    this.active = false,
    this.visibleWhenCollapsed = true,
    this.onPressed,
  });

  /// Identificador estável do utilitário.
  final String id;

  /// Ícone exibido para o utilitário.
  final TrIconData icon;

  /// Rótulo visível do utilitário.
  final String label;

  /// Rótulo alternativo exibido quando [active] é `true` (ex.: "Pausa ativa").
  final String? activeLabel;

  /// Estado ativo confirmado pelo app.
  final bool active;

  /// Indica se o utilitário permanece visível com a sidebar recolhida.
  final bool visibleWhenCollapsed;

  /// Callback invocado quando o utilitário é acionado.
  final VoidCallback? onPressed;
}

/// Perfil do usuário exibido na barra lateral (linha do rodapé no desktop
/// e linha da conta na gaveta mobile).
@immutable
final class TrSidebarUserProfile {
  /// Cria um [TrSidebarUserProfile].
  const TrSidebarUserProfile({
    required this.name,
    this.subtitle,
    this.initials,
    this.avatar,
    this.badgeText,
  });

  /// Nome do usuário.
  final String name;

  /// Subtítulo opcional (ex.: empresa/papel exibido na gaveta).
  final String? subtitle;

  /// Iniciais derivadas do nome quando `null`.
  final String? initials;

  /// Widget opcional de avatar (override); sem ele, usam-se as iniciais.
  final Widget? avatar;

  /// Selo de estado opcional fornecido pelo app.
  final String? badgeText;
}

/// Item do menu do perfil da sidebar (id/label/icon apenas — a seleção é
/// emitida via `onProfileItemPressed` do widget).
@immutable
final class TrSidebarProfileMenuItem {
  /// Cria um [TrSidebarProfileMenuItem].
  const TrSidebarProfileMenuItem({
    required this.id,
    required this.label,
    this.icon,
  });

  /// Identificador do item do perfil.
  final String id;

  /// Rótulo do item do perfil.
  final String label;

  /// Ícone opcional do item.
  final TrIconData? icon;
}

/// Barra lateral de navegação responsiva com slots de cabeçalho/rodapé, grupos recolhíveis
/// via [TrCollapsible] e gerenciamento de estado com [TrSidebarController].
class TrSidebar extends StatefulWidget {
  /// Cria um [TrSidebar].
  const TrSidebar({
    required this.groups,
    this.controller,
    this.header,
    this.footer,
    this.style,
    this.onExpandedChanged,
    this.currentDestinationId,
    this.onDestinationSelected,
    this.searchEnabled = true,
    this.primaryAction,
    this.labels = const TrSidebarLabels(),
    this.assistantIsOpen = false,
    this.onAssistantToggle,
    this.utilities = const [],
    this.onUtilityPressed,
    this.profile,
    this.profileMenuItems,
    this.onProfileItemPressed,
    this.primaryDestinationIds = const [],
    this.mobileBreakpoint = 600.0,
    this.mobilePresentationEnabled = true,
    this.showCollapseButton = false,
    this.assistantLabel = 'Assistente',
    this.assistantShortcutLabel = 'Ctrl+J',
    this.searchShortcutLabel = 'Ctrl+K',
    this.compactUtilities = false,
    this.subMenuMode = TrSidebarSubMenuMode.panel,
    super.key,
  }) : assert(
         mobileBreakpoint > 0,
         'mobileBreakpoint deve ser > 0; valores ≤ 0 usam o default 600.',
       );

  /// Grupos de navegação recolhíveis renderizados dentro da barra lateral.
  final List<TrSidebarGroup> groups;

  /// Controlador externo opcional. Se omitido, um controlador interno é utilizado.
  final TrSidebarController? controller;

  /// Widget de cabeçalho opcional renderizado acima dos grupos roláveis.
  final Widget? header;

  /// Widget de rodapé opcional renderizado abaixo dos grupos roláveis.
  final Widget? footer;

  /// Substituição opcional de estilo. Por padrão usa [TrSidebarStyle.inherit].
  final TrSidebarStyle? style;

  /// Chamado quando o estado expandido da barra lateral muda.
  final ValueChanged<bool>? onExpandedChanged;

  /// ID do destino atualmente selecionado. Quando não nulo, prevalece sobre
  /// `item.selected` para o destaque visual/semântico.
  final String? currentDestinationId;

  /// Chamado quando um destino é selecionado (grupo navigable ou item leaf
  /// via navegação). Recebe o `destinationId` ou `item.id`.
  final ValueChanged<String>? onDestinationSelected;

  /// Habilita a exibição do gatilho de busca no topo da barra.
  final bool searchEnabled;

  /// Ação principal destacada (CTA genérico) no rodapé desktop/web e FAB no
  /// mobile. Quando fornecida, prevalece sobre [onAssistantToggle]/[assistantIsOpen].
  final TrSidebarAction? primaryAction;

  /// Rótulos configuráveis de interface e acessibilidade (i18n).
  final TrSidebarLabels labels;

  /// Indica se o painel do assistente está aberto (estado confirmado pelo app).
  /// Mantido por retrocompatibilidade; prefira [primaryAction].
  final bool assistantIsOpen;

  /// Chamado quando o botão do assistente é acionado (intenção).
  /// Mantido por retrocompatibilidade; prefira [primaryAction].
  final VoidCallback? onAssistantToggle;

  /// Utilitários declarativos exibidos no rodapé da barra.
  final List<TrSidebarUtility> utilities;

  /// Chamado quando um utilitário é acionado. Recebe o `utility.id`.
  final ValueChanged<String>? onUtilityPressed;

  /// Perfil do usuário exibido na linha do rodapé.
  final TrSidebarUserProfile? profile;

  /// Itens do popup do perfil. Quando `null` e [profile] não é nulo, usa a
  /// lista padrão [perfil, darkTheme, preferences, signOut].
  final List<TrSidebarProfileMenuItem>? profileMenuItems;

  /// Chamado quando um item do popup do perfil é acionado. Recebe o `item.id`.
  final ValueChanged<String>? onProfileItemPressed;

  /// IDs dos destinos principais exibidos na barra inferior mobile, na ordem
  /// declarada. Um id inexistente na árvore de [groups] é ignorado (nenhum
  /// destino substituto é inventado).
  final List<String> primaryDestinationIds;

  /// Largura de tela abaixo da qual o componente entra no modo mobile
  /// (salto binário, sem faixa tablet). Valores `≤ 0` são inválidos em debug
  /// (`assert`) e tratados como o default `600.0`.
  final double mobileBreakpoint;

  /// Opt-out de coexistência: quando `false`, o componente suprime apenas
  /// as camadas mobile próprias (barra inferior, utilitários no topo,
  /// gesto de borda e gaveta visual) e renderiza a faixa desktop
  /// (expandida/recolhida pelo controller, com header/grupos) em qualquer
  /// largura — o shell anfitrião decide onde apresentá-la (inline no
  /// desktop, dentro do `Drawer` no mobile).
  final bool mobilePresentationEnabled;

  /// Exibe o botão integrado de recolher/expandir (`<` / `>`) no topo da
  /// barra desktop/web, acompanhando o [header].
  final bool showCollapseButton;

  /// Rótulo exibido no botão do assistente de IA (ex.: `'Falar com a IA'`).
  final String assistantLabel;

  /// Atalho exibido como badge no botão do assistente expandido (ex.: `'Ctrl+J'`).
  final String? assistantShortcutLabel;

  /// Atalho exibido como badge no gatilho de busca expandido (ex.: `'Ctrl+K'`).
  final String? searchShortcutLabel;

  /// Quando `true`, renderiza os utilitários em uma barra horizontal de ícones
  /// no rodapé desktop expandido (como nos prints de referência).
  final bool compactUtilities;

  /// Define se os subníveis (`subGroups`) abrem em um painel externo ao lado
  /// da barra ([TrSidebarSubMenuMode.panel]) ou como sublista interna indentada
  /// ([TrSidebarSubMenuMode.inline]).
  final TrSidebarSubMenuMode subMenuMode;

  @override
  State<TrSidebar> createState() => _TrSidebarState();
}

class _TrSidebarState extends State<TrSidebar> {
  TrSidebarController? _internalController;
  bool _lastExpanded = true;
  bool _profilePopupOpen = false;
  bool _lastPaletteOpen = false;

  TrSidebarAction? get _effectivePrimaryAction {
    if (widget.primaryAction != null) {
      return widget.primaryAction;
    }
    if (widget.onAssistantToggle != null) {
      return TrSidebarAction(
        label: widget.assistantLabel,
        icon: TrIcons.magicWand,
        onPressed: widget.onAssistantToggle!,
        shortcutLabel: widget.assistantShortcutLabel,
        active: widget.assistantIsOpen,
      );
    }
    return null;
  }

  int _paletteHighlightedIndex = 0;
  String _paletteQuery = '';

  final TrPortalController _palettePortalController = TrPortalController();
  final TrPortalController _profilePortalController = TrPortalController();
  final TrPortalController _mobileBarPortalController = TrPortalController();
  final TrPortalController _drawerPortalController = TrPortalController();
  final TrPortalController _edgeGesturePortalController = TrPortalController();
  bool _lastMobilePresentation = false;
  final TextEditingController _paletteSearchController =
      TextEditingController();
  final FocusNode _searchTriggerFocusNode = FocusNode();
  final FocusNode _paletteSearchFocusNode = FocusNode();

  TrSidebarController get _effectiveController =>
      widget.controller ??
      (_internalController ??= TrSidebarController(
        expandedGroups: {
          for (final group in widget.groups)
            if (group.initiallyExpanded) group.id,
        },
      ));

  @override
  void initState() {
    super.initState();
    _paletteSearchFocusNode.onKeyEvent = _handlePaletteSearchKeyEvent;
    _seedInitialGroups();
    _lastExpanded = _effectiveController.expanded;
    _lastPaletteOpen = _effectiveController.paletteOpen;
    _effectiveController.addListener(_onControllerChanged);
    _syncPalettePortal();
  }

  void _seedInitialGroups() {
    if (widget.controller != null) {
      for (final group in widget.groups) {
        if (group.initiallyExpanded &&
            !widget.controller!.isGroupExpanded(group.id)) {
          widget.controller!.setGroupExpanded(group.id, true);
        }
      }
    }
  }

  @override
  void didUpdateWidget(covariant TrSidebar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_onControllerChanged);
      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      }
      _lastExpanded = _effectiveController.expanded;
      _lastPaletteOpen = _effectiveController.paletteOpen;
      _effectiveController.addListener(_onControllerChanged);
    }
    if (widget.searchEnabled != oldWidget.searchEnabled ||
        widget.controller != oldWidget.controller) {
      _syncPalettePortal();
      _syncDrawerPortal();
    }
    if (!widget.searchEnabled && _effectiveController.paletteOpen) {
      // searchEnabled=false suprime a superfície: fecha a paleta no fim
      // do frame (nunca notificando o controller durante o build).
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted &&
            !widget.searchEnabled &&
            _effectiveController.paletteOpen) {
          _effectiveController.closePalette();
        }
      });
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onControllerChanged);
    _internalController?.dispose();
    _palettePortalController.dispose();
    _profilePortalController.dispose();
    _mobileBarPortalController.dispose();
    _drawerPortalController.dispose();
    _edgeGesturePortalController.dispose();
    _paletteSearchController.dispose();
    _searchTriggerFocusNode.dispose();
    _paletteSearchFocusNode.dispose();
    super.dispose();
  }

  void _syncPalettePortal() {
    if (_effectiveController.paletteOpen && widget.searchEnabled) {
      _palettePortalController.show();
    } else {
      _palettePortalController.hide();
    }
  }

  /// Breakpoint efetivo: `≤ 0` (inválido) cai para o default `600.0`.
  double get _effectiveMobileBreakpoint =>
      widget.mobileBreakpoint > 0 ? widget.mobileBreakpoint : 600.0;

  /// Folhas resolvidas de [TrSidebar.primaryDestinationIds], na ordem
  /// declarada; ids inexistentes na árvore são ignorados.
  List<TrSidebarItem> get _resolvedPrimaryItems {
    if (widget.primaryDestinationIds.isEmpty) {
      return const [];
    }
    final byId = <String, TrSidebarItem>{};
    for (final group in widget.groups) {
      for (final item in group.children) {
        byId.putIfAbsent(item.id, () => item);
      }
    }
    return [
      for (final id in widget.primaryDestinationIds)
        if (byId[id] != null) byId[id]!,
    ];
  }

  void _syncMobileBarPortal(bool show) {
    if (show) {
      _mobileBarPortalController.show();
    } else {
      _mobileBarPortalController.hide();
    }
  }

  /// A gaveta mobile só é apresentada (via portal) com a apresentação
  /// mobile habilitada; fora dela, `drawerOpen` não monta superfície.
  void _syncDrawerPortal() {
    if (_effectiveController.drawerOpen && _lastMobilePresentation) {
      _drawerPortalController.show();
    } else {
      _drawerPortalController.hide();
    }
  }

  void _syncEdgeGesturePortal() {
    if (_lastMobilePresentation) {
      _edgeGesturePortalController.show();
    } else {
      _edgeGesturePortalController.hide();
    }
  }

  void _onControllerChanged() {
    final currentExpanded = _effectiveController.expanded;
    if (currentExpanded != _lastExpanded) {
      _lastExpanded = currentExpanded;
      widget.onExpandedChanged?.call(currentExpanded);
    }
    final currentPaletteOpen = _effectiveController.paletteOpen;
    if (currentPaletteOpen != _lastPaletteOpen) {
      _lastPaletteOpen = currentPaletteOpen;
      if (currentPaletteOpen) {
        if (widget.searchEnabled) {
          // Exclusão mútua (§3.3 item 7): abrir a paleta fecha o popup
          // do perfil e zera consulta/destaque para a nova sessão.
          _profilePopupOpen = false;
          _profilePortalController.hide();
          _paletteQuery = '';
          _paletteHighlightedIndex = 0;
          _paletteSearchController.clear();
          // O autofocus do campo é descartado pelo escopo quando o
          // gatilho já está focado (ex.: tap no campo-gatilho); pedir o
          // foco explicitamente após o portal montar garante o campo
          // focado ao abrir em todos os caminhos.
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted && _effectiveController.paletteOpen) {
              _paletteSearchFocusNode.requestFocus();
            }
          });
        } else {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted &&
                !widget.searchEnabled &&
                _effectiveController.paletteOpen) {
              _effectiveController.closePalette();
            }
          });
        }
      } else {
        // Fechar devolve o foco ao gatilho de busca.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && widget.searchEnabled) {
            _searchTriggerFocusNode.requestFocus();
          }
        });
      }
    }
    _syncPalettePortal();
    _syncDrawerPortal();
    if (mounted) {
      setState(() {});
    }
  }

  List<TrSidebarCatalogEntry> get _filteredPaletteEntries =>
      TrSidebarCatalog.filter(
        TrSidebarCatalog.derive(widget.groups),
        _paletteQuery,
      );

  KeyEventResult _handlePaletteSearchKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
      _movePaletteHighlight(1);
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
      _movePaletteHighlight(-1);
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.numpadEnter) {
      _selectHighlightedPaletteEntry();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _movePaletteHighlight(int delta) {
    final entries = _filteredPaletteEntries;
    if (entries.isEmpty) {
      return;
    }
    setState(() {
      final next = _paletteHighlightedIndex + delta;
      _paletteHighlightedIndex = next.clamp(0, entries.length - 1);
    });
  }

  void _selectHighlightedPaletteEntry() {
    final entries = _filteredPaletteEntries;
    if (entries.isEmpty) {
      return;
    }
    final index = _paletteHighlightedIndex.clamp(0, entries.length - 1);
    _selectPaletteEntry(entries[index]);
  }

  void _selectPaletteEntry(TrSidebarCatalogEntry entry) {
    TrSidebarItem? matchedItem;
    for (final group in widget.groups) {
      for (final item in group.children) {
        if (item.id == entry.id) {
          matchedItem = item;
          break;
        }
      }
      if (matchedItem != null) {
        break;
      }
    }
    matchedItem?.onPress?.call();
    widget.onDestinationSelected?.call(entry.id);
    _effectiveController.closePalette();
  }

  void _handlePaletteQueryChanged(String query) {
    setState(() {
      _paletteQuery = query;
      _paletteHighlightedIndex = 0;
    });
  }

  void _handleGroupTap(TrSidebarGroup group) {
    if (group.mode == TrSidebarGroupMode.navigable) {
      assert(
        group.destinationId != null,
        'Grupo navigable "${group.id}" requer destinationId não-nulo.',
      );
      if (group.destinationId != null) {
        widget.onDestinationSelected?.call(group.destinationId!);
      }
    } else {
      _effectiveController.toggleGroup(group.id);
    }
  }

  TrSidebarItem? _findActiveSubPanelParent() {
    final currentId = widget.currentDestinationId;
    for (final group in widget.groups) {
      for (final item in group.children) {
        if (!item.hasSubLevels) continue;
        if (currentId != null) {
          if (item.id == currentId) return item;
          for (final subGroup in item.subGroups) {
            for (final subItem in subGroup.children) {
              if (subItem.id == currentId) return item;
            }
          }
        } else if (item.selected) {
          return item;
        }
      }
    }
    return null;
  }

  void _handleItemPress(TrSidebarItem item) {
    item.onPress?.call();
    if (item.hasSubLevels) {
      if (widget.subMenuMode == TrSidebarSubMenuMode.inline) {
        _effectiveController.toggleGroup('inline:${item.id}');
        return;
      }
      if (!_effectiveController.subPanelExpanded) {
        _effectiveController.setSubPanelExpanded(true);
      }
      // Se o item pai possui subníveis e o destino atual ainda não é um filho
      // dele, seleciona o primeiro subitem disponível (ou o próprio id).
      final firstSubItem = item.subGroups.expand((g) => g.children).firstOrNull;
      widget.onDestinationSelected?.call(firstSubItem?.id ?? item.id);
    } else {
      widget.onDestinationSelected?.call(item.id);
    }
  }

  void _toggleSubPanelCollapsed() {
    _effectiveController.toggleSubPanel();
  }

  void _handleSearchTap() {
    _effectiveController.openPalette();
  }

  void _handleOpenMenuTap() {
    _effectiveController.openDrawer();
  }

  /// Drill-down da gaveta (RN-08): grupo nunca navega direto no mobile,
  /// nem o grupo `navigable` — apenas abre a visão interna do grupo.
  void _handleDrawerGroupTap(TrSidebarGroup group) {
    _effectiveController.drillIntoGroup(group.id);
  }

  void _handleDrawerItemDrillDown(TrSidebarItem item) {
    _effectiveController.drillIntoItem(item.id);
  }

  void _handleDrawerLeafTap(TrSidebarItem item) {
    if (item.hasSubLevels) {
      _handleDrawerItemDrillDown(item);
      return;
    }
    _handleItemPress(item);
    _effectiveController.closeDrawer();
  }

  void _handleEdgeDragEnd() {
    if (!_effectiveController.drawerOpen) {
      _effectiveController.openDrawer();
    }
  }

  void _handleUtilityTap(TrSidebarUtility utility) {
    utility.onPressed?.call();
    widget.onUtilityPressed?.call(utility.id);
  }

  void _toggleProfilePopup() {
    // Exclusão mútua (§3.3 item 7): o popup não abre com a paleta aberta.
    if (!_profilePopupOpen &&
        _effectiveController.paletteOpen &&
        widget.searchEnabled) {
      return;
    }
    setState(() {
      _profilePopupOpen = !_profilePopupOpen;
    });
    if (_profilePopupOpen) {
      _profilePortalController.show();
    } else {
      _profilePortalController.hide();
    }
  }

  void _closeProfilePopup() {
    if (_profilePopupOpen) {
      setState(() {
        _profilePopupOpen = false;
      });
      _profilePortalController.hide();
    }
  }

  void _handleProfileItemPressed(String id) {
    widget.onProfileItemPressed?.call(id);
    _closeProfilePopup();
  }

  List<TrSidebarProfileMenuItem> get _effectiveProfileMenuItems {
    if (widget.profileMenuItems != null) {
      return widget.profileMenuItems!;
    }
    if (widget.profile != null) {
      return const [
        TrSidebarProfileMenuItem(id: 'perfil', label: 'Perfil'),
        TrSidebarProfileMenuItem(id: 'darkTheme', label: 'Tema escuro'),
        TrSidebarProfileMenuItem(id: 'preferences', label: 'Preferências'),
        TrSidebarProfileMenuItem(id: 'signOut', label: 'Sair'),
      ];
    }
    return const [];
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrSidebarStyle.inherit(theme);
    final controller = _effectiveController;
    final isExpanded = controller.expanded;
    final targetWidth = isExpanded
        ? effectiveStyle.expandedWidth
        : effectiveStyle.collapsedWidth;

    // Sinal desktop×mobile (§3.3 item 6): salto binário pela largura da
    // tela, sem faixa tablet. Cruzar para fora do modo mobile fecha gaveta
    // e paleta no fim do frame (nunca notificando o controller no build).
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isMobileWidth = screenWidth < _effectiveMobileBreakpoint;
    final showMobilePresentation =
        isMobileWidth && widget.mobilePresentationEnabled;
    if (_lastMobilePresentation && !showMobilePresentation) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        _effectiveController.closeDrawer();
        _effectiveController.closePalette();
      });
    }
    _lastMobilePresentation = showMobilePresentation;
    _syncMobileBarPortal(showMobilePresentation);
    _syncDrawerPortal();
    _syncEdgeGesturePortal();

    final activeSubPanelParent = _findActiveSubPanelParent();

    final desktopRail = Semantics(
      container: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnimatedContainer(
            key: const ValueKey<String>('TrSidebarDesktopRail'),
            duration: const Duration(milliseconds: 180),
            width: targetWidth,
            decoration: BoxDecoration(
              color: effectiveStyle.backgroundColor,
              border: theme.borderWidth > 0
                  ? Border(
                      right: BorderSide(
                        color: effectiveStyle.borderColor,
                        width: theme.borderWidth,
                      ),
                    )
                  : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (widget.header != null || widget.showCollapseButton) ...[
                  Padding(
                    padding: isExpanded
                        ? const EdgeInsets.fromLTRB(12, 12, 12, 6)
                        : const EdgeInsets.fromLTRB(6, 12, 6, 6),
                    child: _buildHeaderRow(
                      isExpanded: isExpanded,
                      style: effectiveStyle,
                      controller: controller,
                    ),
                  ),
                ],
                if (widget.searchEnabled) ...[
                  Padding(
                    padding: isExpanded
                        ? const EdgeInsets.fromLTRB(12, 6, 12, 8)
                        : const EdgeInsets.fromLTRB(6, 6, 6, 8),
                    child: _buildSearchTrigger(isExpanded, effectiveStyle),
                  ),
                ],
                Expanded(
                  child: ListView(
                    padding: isExpanded
                        ? const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          )
                        : const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 4,
                          ),
                    children: [
                      for (final group in widget.groups)
                        _TrSidebarGroupWidget(
                          group: group,
                          sidebarExpanded: isExpanded,
                          groupExpanded: controller.isGroupExpanded(group.id),
                          // Navegável sem destinationId é inerte: sem handler
                          // (o assert em _handleGroupTap guarda uso direto).
                          onGroupTap:
                              group.mode == TrSidebarGroupMode.navigable &&
                                  group.destinationId == null
                              ? null
                              : () => _handleGroupTap(group),
                          onItemPress: _handleItemPress,
                          currentDestinationId: widget.currentDestinationId,
                          activeParentId: activeSubPanelParent?.id,
                          subMenuMode: widget.subMenuMode,
                          controller: controller,
                          style: effectiveStyle,
                        ),
                    ],
                  ),
                ),
                // Ação principal (CTA genérico ou assistente)
                if (_effectivePrimaryAction case final action?) ...[
                  Padding(
                    padding: isExpanded
                        ? const EdgeInsets.fromLTRB(10, 6, 10, 4)
                        : const EdgeInsets.fromLTRB(6, 6, 6, 4),
                    child: _TrSidebarAssistantButton(
                      isOpen: action.active,
                      sidebarExpanded: isExpanded,
                      label: action.label,
                      icon: action.icon,
                      shortcutLabel: action.shortcutLabel,
                      onTap: action.onPressed,
                      style: effectiveStyle,
                    ),
                  ),
                ],
                // Utilitários (rodapé declarativo)
                if (widget.utilities.isNotEmpty) ...[
                  Padding(
                    padding: isExpanded
                        ? const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          )
                        : const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 6,
                          ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final canShowCompactRow =
                            widget.compactUtilities &&
                            isExpanded &&
                            constraints.maxWidth >=
                                widget.utilities.length * 36;
                        if (canShowCompactRow) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              for (final utility in widget.utilities)
                                _TrSidebarCompactUtilityButton(
                                  utility: utility,
                                  onTap: () => _handleUtilityTap(utility),
                                  style: effectiveStyle,
                                ),
                            ],
                          );
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final utility in widget.utilities)
                              if (isExpanded || utility.visibleWhenCollapsed)
                                _TrSidebarUtilityTile(
                                  utility: utility,
                                  sidebarExpanded: isExpanded,
                                  onTap: () => _handleUtilityTap(utility),
                                  style: effectiveStyle,
                                ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
                // Perfil
                if (widget.profile != null) ...[
                  Padding(
                    padding: isExpanded
                        ? const EdgeInsets.fromLTRB(10, 4, 10, 10)
                        : const EdgeInsets.fromLTRB(6, 4, 6, 10),
                    child: TrPortal(
                      controller: _profilePortalController,
                      targetAnchor: isExpanded
                          ? Alignment.topLeft
                          : Alignment.bottomRight,
                      followerAnchor: Alignment.bottomLeft,
                      offset: isExpanded
                          ? const Offset(0, -8)
                          : const Offset(8, 0),
                      portalBuilder: (overlayContext, _) {
                        final overlayStyle =
                            widget.style ??
                            TrSidebarStyle.inherit(TrTheme.of(overlayContext));
                        return _TrSidebarProfilePopup(
                          items: _effectiveProfileMenuItems,
                          onItemPressed: _handleProfileItemPressed,
                          onClose: _closeProfilePopup,
                          style: overlayStyle,
                        );
                      },
                      child: _TrSidebarProfileRow(
                        profile: widget.profile!,
                        sidebarExpanded: isExpanded,
                        popupOpen: _profilePopupOpen,
                        onTap: _toggleProfilePopup,
                        style: effectiveStyle,
                      ),
                    ),
                  ),
                ],
                if (widget.footer != null) ...[
                  const TrDivider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: widget.footer,
                  ),
                ],
              ],
            ),
          ),
          if (activeSubPanelParent != null &&
              widget.subMenuMode == TrSidebarSubMenuMode.panel)
            _TrSidebarSubPanel(
              parentItem: activeSubPanelParent,
              currentDestinationId: widget.currentDestinationId,
              onItemPress: _handleItemPress,
              collapsed: !controller.subPanelExpanded,
              onToggleCollapse: _toggleSubPanelCollapsed,
              controller: controller,
              labels: widget.labels,
              style: effectiveStyle,
              borderWidth: theme.borderWidth,
            ),
        ],
      ),
    );

    if (showMobilePresentation) {
      return _buildMobilePresentation(effectiveStyle);
    }
    // Coexistência (mobilePresentationEnabled == false): abaixo do
    // breakpoint apenas as camadas mobile próprias são suprimidas (barra,
    // utilitários no topo, gesto de borda e gaveta — sincronizadas acima
    // por `showMobilePresentation == false`); a faixa desktop é renderizada
    // em qualquer largura e o shell anfitrião decide onde apresentá-la
    // (inline no desktop, dentro do `Drawer` no mobile). Acima do
    // breakpoint, é o mesmo comportamento.
    return desktopRail;
  }

  /// Apresentação mobile: utilitários como botões no topo do slot, barra
  /// inferior flutuante e gaveta de tela cheia ancoradas via [TrPortal].
  /// A faixa desktop não é renderizada. A gaveta nunca usa
  /// `Scaffold.drawer` — é portal próprio, inserido depois da barra (e a
  /// paleta, ancorada na busca da gaveta, por último: por cima dela).
  Widget _buildMobilePresentation(TrSidebarStyle style) {
    final textDirection = Directionality.of(context);
    // Mesma [Size] do salto desktop×mobile (pode vir de override de
    // MediaQuery no preview web); portais não herdam esse override na
    // overlay — repassamos explicitamente para gaveta/barra/gesto.
    final layoutSize = MediaQuery.sizeOf(context);
    final screenWidth = layoutSize.width;
    // Faixa do gesto de borda margem direita ampla força o shift do portal
    // para a borda esquerda da tela (x == 0), independente do slot.
    final edgeRightPadding = (screenWidth - style.drawerEdgeGestureWidth)
        .clamp(0.0, screenWidth)
        .toDouble();
    // Sem Stack: num slot de largura infinita (ex.: filho de Row) um Stack
    // sem filho não-posicionado falha por constraints ilimitadas. A âncora
    // de 1×1 ancora o portal; o placement flip+shift do TrPortal garante a
    // barra dentro da viewport, na base (viewportPadding = margem da barra).
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.utilities.isNotEmpty)
          Padding(
            padding: style.padding,
            child: Wrap(
              key: const ValueKey<String>('TrSidebarMobileUtilities'),
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final utility in widget.utilities)
                  _TrSidebarMobileUtilityButton(
                    utility: utility,
                    onTap: () => _handleUtilityTap(utility),
                    style: style,
                  ),
              ],
            ),
          ),
        SizedBox(
          width: 1,
          height: 1,
          child: TrPortal(
            controller: _mobileBarPortalController,
            targetAnchor: Alignment.bottomCenter,
            followerAnchor: Alignment.bottomCenter,
            viewportPadding: style.mobileBarMargin.resolve(textDirection),
            portalBuilder: (overlayContext, _) =>
                _buildMobileBar(overlayContext, layoutSize),
            child: const SizedBox(width: 1, height: 1),
          ),
        ),
        // Gaveta de tela cheia: seguidor do tamanho da viewport com
        // padding zero — o shift fixa o canto em (0, 0).
        SizedBox(
          width: 1,
          height: 1,
          child: TrPortal(
            controller: _drawerPortalController,
            targetAnchor: Alignment.topLeft,
            followerAnchor: Alignment.topLeft,
            viewportPadding: EdgeInsets.zero,
            portalBuilder: (overlayContext, _) =>
                _buildDrawer(overlayContext, layoutSize),
            child: const SizedBox(width: 1, height: 1),
          ),
        ),
        // Gesto de borda: faixa de ~24px na borda esquerda da tela.
        SizedBox(
          width: 1,
          height: 1,
          child: TrPortal(
            controller: _edgeGesturePortalController,
            targetAnchor: Alignment.topLeft,
            followerAnchor: Alignment.topLeft,
            viewportPadding: EdgeInsets.only(right: edgeRightPadding),
            portalBuilder: (overlayContext, _) =>
                _buildEdgeGestureDetector(overlayContext, layoutSize),
            child: const SizedBox(width: 1, height: 1),
          ),
        ),
        // Paleta fora da gaveta (ex.: Ctrl+K com a gaveta fechada): com a
        // gaveta aberta, a âncora da paleta é a busca da gaveta — um único
        // apresentador por camada, nunca os dois ao mesmo tempo.
        if (!_effectiveController.drawerOpen)
          SizedBox(
            width: 1,
            height: 1,
            child: TrPortal(
              controller: _palettePortalController,
              offset: const Offset(0, 8),
              portalBuilder: (overlayContext, _) =>
                  _buildPalette(overlayContext),
              child: const SizedBox(width: 1, height: 1),
            ),
          ),
      ],
    );
  }

  Widget _buildEdgeGestureDetector(
    BuildContext overlayContext,
    Size layoutSize,
  ) {
    final overlayStyle =
        widget.style ?? TrSidebarStyle.inherit(TrTheme.of(overlayContext));
    return GestureDetector(
      key: const ValueKey<String>('TrSidebarDrawerEdgeGesture'),
      behavior: HitTestBehavior.opaque,
      onHorizontalDragEnd: (_) => _handleEdgeDragEnd(),
      child: SizedBox(
        width: overlayStyle.drawerEdgeGestureWidth,
        height: layoutSize.height,
      ),
    );
  }

  Widget _buildDrawer(BuildContext overlayContext, Size layoutSize) {
    final overlayStyle =
        widget.style ?? TrSidebarStyle.inherit(TrTheme.of(overlayContext));
    TrSidebarGroup? currentGroup;
    final drawerGroupId = _effectiveController.drawerGroupId;
    if (drawerGroupId != null) {
      for (final group in widget.groups) {
        if (group.id == drawerGroupId) {
          currentGroup = group;
          break;
        }
      }
    }
    TrSidebarItem? currentItem;
    final drawerItemId = _effectiveController.drawerItemId;
    if (drawerItemId != null) {
      for (final group in widget.groups) {
        for (final item in group.children) {
          if (item.id == drawerItemId) {
            currentItem = item;
            break;
          }
        }
        if (currentItem != null) break;
      }
    }
    return _TrSidebarDrawer(
      style: overlayStyle,
      screenSize: layoutSize,
      groups: widget.groups,
      currentGroup: currentGroup,
      currentItem: currentItem,
      profile: widget.profile,
      profileMenuItems: _effectiveProfileMenuItems,
      profilePopupOpen: _profilePopupOpen,
      currentDestinationId: widget.currentDestinationId,
      searchEnabled: widget.searchEnabled,
      searchFocusNode: _searchTriggerFocusNode,
      palettePortalController: _palettePortalController,
      paletteBuilder: _buildPalette,
      onSearchTap: _handleSearchTap,
      onClose: () => _effectiveController.closeDrawer(),
      onBack: () => _effectiveController.backToDrawerRoot(),
      onGroupTap: _handleDrawerGroupTap,
      onLeafTap: _handleDrawerLeafTap,
      onProfileTap: _toggleProfilePopup,
      onProfileMenuItemPressed: _handleProfileItemPressed,
      onProfileClose: _closeProfilePopup,
    );
  }

  Widget _buildMobileBar(BuildContext overlayContext, Size layoutSize) {
    final overlayStyle =
        widget.style ?? TrSidebarStyle.inherit(TrTheme.of(overlayContext));
    final directionality =
        Directionality.maybeOf(overlayContext) ?? TextDirection.ltr;
    final margin = overlayStyle.mobileBarMargin
        .resolve(directionality)
        .horizontal;
    final safeBottom = MediaQuery.paddingOf(overlayContext).bottom;
    final screenWidth = layoutSize.width;
    final barWidth = (screenWidth - margin).clamp(0.0, screenWidth).toDouble();
    final action = _effectivePrimaryAction;
    return Padding(
      padding: EdgeInsets.only(bottom: safeBottom),
      child: SizedBox(
        key: const ValueKey<String>('TrSidebarMobileBar'),
        width: barWidth,
        height: overlayStyle.mobileBarHeight,
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: overlayStyle.mobileBarHeight,
                padding: overlayStyle.mobileBarPadding,
                decoration: BoxDecoration(
                  color: overlayStyle.mobileBarBackgroundColor,
                  borderRadius: BorderRadius.circular(
                    overlayStyle.mobileBarHeight / 2,
                  ),
                  boxShadow: overlayStyle.mobileBarShadows,
                ),
                child: Row(
                  children: [
                    for (final item in _resolvedPrimaryItems)
                      Expanded(
                        child: _TrSidebarMobileDestination(
                          item: item,
                          isSelected: widget.currentDestinationId != null
                              ? item.id == widget.currentDestinationId
                              : item.selected,
                          onTap: () => _handleItemPress(item),
                          style: overlayStyle,
                        ),
                      ),
                    _TrSidebarMobileMenuButton(
                      onTap: _handleOpenMenuTap,
                      labels: widget.labels,
                      style: overlayStyle,
                    ),
                  ],
                ),
              ),
            ),
            if (action != null) ...[
              const SizedBox(width: 10),
              _TrSidebarMobileAssistantButton(
                isOpen: action.active,
                label: action.label,
                icon: action.icon,
                onTap: action.onPressed,
                style: overlayStyle,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderRow({
    required bool isExpanded,
    required TrSidebarStyle style,
    required TrSidebarController controller,
  }) {
    final collapseButton = widget.showCollapseButton
        ? Semantics(
            button: true,
            label: isExpanded
                ? 'Recolher menu lateral'
                : 'Expandir menu lateral',
            child: Tooltip(
              message: isExpanded ? 'Recolher menu' : 'Expandir menu',
              child: TrTappable(
                key: const ValueKey<String>('TrSidebarCollapseButton'),
                onPress: controller.toggle,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: style.searchButtonBackgroundColor,
                    borderRadius: style.borderRadius,
                    border: Border.all(color: style.borderColor),
                  ),
                  child: Center(
                    child: TrIcon(
                      isExpanded ? TrIcons.chevronLeft : TrIcons.chevronRight,
                      size: 14,
                      color: style.iconColor,
                    ),
                  ),
                ),
              ),
            ),
          )
        : null;

    if (!isExpanded) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.header != null) Center(child: widget.header!),
          if (widget.header != null && collapseButton != null)
            const SizedBox(height: 8),
          if (collapseButton != null) Center(child: collapseButton),
        ],
      );
    }

    return Row(
      children: [
        if (widget.header != null) Expanded(child: widget.header!),
        ?collapseButton,
      ],
    );
  }

  Widget _buildSearchTrigger(bool isExpanded, TrSidebarStyle style) {
    final Widget trigger;
    if (isExpanded) {
      trigger = _TrSidebarPaletteSearchTrigger(
        focusNode: _searchTriggerFocusNode,
        onPress: _handleSearchTap,
        shortcutLabel: widget.searchShortcutLabel,
        style: style,
      );
    } else {
      trigger = Semantics(
        button: true,
        label: 'Buscar',
        child: Tooltip(
          message: 'Buscar',
          child: TrTappable(
            focusNode: _searchTriggerFocusNode,
            onPress: _handleSearchTap,
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: style.searchButtonBackgroundColor,
                shape: BoxShape.circle,
                border: Border.all(color: style.borderColor),
              ),
              child: Center(
                child: TrIcon(TrIcons.search, size: 18, color: style.iconColor),
              ),
            ),
          ),
        ),
      );
    }

    // A paleta é ancorada no próprio gatilho e apresentada via TrPortal
    // na Overlay raiz sempre que paletteOpen && searchEnabled (a
    // visibilidade é sincronizada em _syncPalettePortal).
    return TrPortal(
      controller: _palettePortalController,
      offset: const Offset(0, 8),
      portalBuilder: (overlayContext, _) => _buildPalette(overlayContext),
      child: trigger,
    );
  }

  Widget _buildPalette(BuildContext overlayContext) {
    final overlayStyle =
        widget.style ?? TrSidebarStyle.inherit(TrTheme.of(overlayContext));
    if (!widget.searchEnabled) {
      return const SizedBox.shrink();
    }
    final entries = _filteredPaletteEntries;
    final highlightedIndex = entries.isEmpty
        ? -1
        : _paletteHighlightedIndex.clamp(0, entries.length - 1);
    return _TrSidebarPalette(
      style: overlayStyle,
      entries: entries,
      highlightedIndex: highlightedIndex,
      searchController: _paletteSearchController,
      searchFocusNode: _paletteSearchFocusNode,
      onQueryChanged: _handlePaletteQueryChanged,
      onEntrySelected: _selectPaletteEntry,
    );
  }
}

/// Gatilho de busca somente leitura: [TrTappable] + [AbsorbPointer] garantem
/// o primeiro clique/toque (incl. web) sem o [TextField] readOnly capturar
/// o ponteiro antes do `onTap`.
class _TrSidebarPaletteSearchTrigger extends StatelessWidget {
  const _TrSidebarPaletteSearchTrigger({
    super.key,
    required this.focusNode,
    required this.onPress,
    required this.style,
    this.shortcutLabel,
  });

  final FocusNode focusNode;
  final VoidCallback onPress;
  final TrSidebarStyle style;
  final String? shortcutLabel;

  @override
  Widget build(BuildContext context) {
    return TrTappable(
      focusNode: focusNode,
      onPress: onPress,
      semanticsLabel: 'Buscar',
      child: AbsorbPointer(
        child: ExcludeSemantics(
          child: Stack(
            alignment: Alignment.centerRight,
            children: [
              const TrSearchField(hintText: 'Buscar', readOnly: true),
              if (shortcutLabel != null)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: style.backgroundColor,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: style.borderColor),
                    ),
                    child: Text(
                      shortcutLabel!,
                      style: style.groupLabelStyle.copyWith(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrSidebarGroupWidget extends StatelessWidget {
  const _TrSidebarGroupWidget({
    required this.group,
    required this.sidebarExpanded,
    required this.groupExpanded,
    required this.onGroupTap,
    required this.onItemPress,
    required this.currentDestinationId,
    required this.style,
    this.activeParentId,
    this.subMenuMode = TrSidebarSubMenuMode.panel,
    this.controller,
  });

  final TrSidebarGroup group;
  final bool sidebarExpanded;
  final bool groupExpanded;

  /// Handler do cabeçalho; `null` para grupo navigable sem destino (inerte).
  final VoidCallback? onGroupTap;
  final ValueChanged<TrSidebarItem> onItemPress;
  final String? currentDestinationId;
  final String? activeParentId;
  final TrSidebarSubMenuMode subMenuMode;
  final TrSidebarController? controller;
  final TrSidebarStyle style;

  @override
  Widget build(BuildContext context) {
    final isExpandable = group.mode == TrSidebarGroupMode.expandable;
    final hasGroupLabel = group.label.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (sidebarExpanded && hasGroupLabel)
          Semantics(
            button: true,
            enabled: onGroupTap != null,
            expanded: isExpandable ? groupExpanded : null,
            label: group.label,
            child: TrTappable(
              onPress: onGroupTap,
              child: Padding(
                padding: style.itemPadding,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final showCaret =
                        isExpandable && constraints.maxWidth >= 24;
                    return Row(
                      children: [
                        Expanded(
                          child: Text(
                            group.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: style.groupLabelStyle,
                          ),
                        ),
                        if (showCaret)
                          TrIcon(
                            groupExpanded ? TrIcons.caretUp : TrIcons.caretDown,
                            size: 14,
                            color: style.iconColor,
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        TrCollapsible(
          value:
              (!sidebarExpanded ||
                  !hasGroupLabel ||
                  !isExpandable ||
                  groupExpanded)
              ? 1.0
              : 0.0,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final item in group.children) ...[
                _TrSidebarItemTile(
                  item: item,
                  sidebarExpanded: sidebarExpanded,
                  isSelected: currentDestinationId != null
                      ? (item.id == currentDestinationId ||
                            item.id == activeParentId)
                      : item.selected,
                  onPress: () => onItemPress(item),
                  trailing:
                      subMenuMode == TrSidebarSubMenuMode.inline &&
                          item.hasSubLevels &&
                          sidebarExpanded
                      ? TrIcon(
                          (controller?.isGroupExpanded('inline:${item.id}') ??
                                  false)
                              ? TrIcons.caretUp
                              : TrIcons.caretDown,
                          size: 13,
                          color: style.iconColor,
                        )
                      : null,
                  style: style,
                ),
                if (subMenuMode == TrSidebarSubMenuMode.inline &&
                    item.hasSubLevels &&
                    sidebarExpanded)
                  TrCollapsible(
                    value:
                        (controller?.isGroupExpanded('inline:${item.id}') ??
                            false)
                        ? 1.0
                        : 0.0,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 16,
                        top: 2,
                        bottom: 4,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final subGroup in item.subGroups) ...[
                            if (subGroup.label.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
                                child: Text(
                                  subGroup.label.toUpperCase(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: style.groupLabelStyle.copyWith(
                                    fontSize: 10,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                            for (final subItem in subGroup.children)
                              _TrSidebarItemTile(
                                item: subItem,
                                sidebarExpanded: true,
                                isSelected: currentDestinationId != null
                                    ? subItem.id == currentDestinationId
                                    : subItem.selected,
                                onPress: () => onItemPress(subItem),
                                style: style,
                                maxLines: 2,
                              ),
                          ],
                        ],
                      ),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _TrSidebarItemTile extends StatefulWidget {
  const _TrSidebarItemTile({
    required this.item,
    required this.sidebarExpanded,
    required this.isSelected,
    required this.onPress,
    required this.style,
    this.maxLines = 1,
    this.trailing,
  });

  final TrSidebarItem item;
  final bool sidebarExpanded;
  final bool isSelected;
  final VoidCallback onPress;
  final TrSidebarStyle style;
  final int maxLines;
  final Widget? trailing;

  @override
  State<_TrSidebarItemTile> createState() => _TrSidebarItemTileState();
}

class _TrSidebarItemTileState extends State<_TrSidebarItemTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final style = widget.style;
    final isSelected = widget.isSelected;
    final sidebarExpanded = widget.sidebarExpanded;
    final item = widget.item;
    final iconColor = isSelected ? style.selectedIconColor : style.iconColor;
    final textStyle = isSelected
        ? style.itemSelectedTextStyle
        : style.itemTextStyle;

    final backgroundColor = isSelected
        ? style.itemSelectedBackgroundColor
        : (_hovered ? style.itemHoverBackgroundColor : Colors.transparent);

    Widget tile = MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Semantics(
        button: true,
        selected: isSelected,
        enabled: true,
        label: item.semanticsLabel ?? item.label,
        child: TrTappable(
          onPress: widget.onPress,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = sidebarExpanded && constraints.maxWidth >= 80;
              final showLabel = isWide;
              final showBadge =
                  showLabel &&
                  item.badgeText != null &&
                  constraints.maxWidth >= 120;
              return Container(
                margin: const EdgeInsets.symmetric(vertical: 1),
                padding: isWide
                    ? style.itemPadding
                    : EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical:
                            style.itemPadding
                                .resolve(Directionality.of(context))
                                .vertical /
                            2,
                      ),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: style.borderRadius,
                  border: Border.all(
                    color: isSelected
                        ? style.itemSelectedBorderColor
                        : Colors.transparent,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: isWide
                      ? MainAxisAlignment.start
                      : MainAxisAlignment.center,
                  children: [
                    if (item.icon != null)
                      TrIcon(item.icon!, size: 18, color: iconColor),
                    if (showLabel)
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: item.icon != null ? 10 : 0,
                          ),
                          child: Text(
                            item.label,
                            maxLines: widget.maxLines,
                            overflow: TextOverflow.ellipsis,
                            style: textStyle,
                          ),
                        ),
                      ),
                    if (showBadge) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: style.badgeBackgroundColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          item.badgeText!,
                          style: style.badgeTextStyle,
                        ),
                      ),
                    ],
                    if (isWide && widget.trailing != null) ...[
                      const SizedBox(width: 6),
                      widget.trailing!,
                    ],
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );

    // Tooltip apenas no recolhido (RN-03)
    if (!sidebarExpanded) {
      tile = Tooltip(message: item.label, preferBelow: false, child: tile);
    }

    return tile;
  }
}

class _TrSidebarCompactUtilityButton extends StatelessWidget {
  const _TrSidebarCompactUtilityButton({
    required this.utility,
    required this.onTap,
    required this.style,
  });

  final TrSidebarUtility utility;
  final VoidCallback onTap;
  final TrSidebarStyle style;

  @override
  Widget build(BuildContext context) {
    final isActive = utility.active;
    final displayLabel = isActive && utility.activeLabel != null
        ? utility.activeLabel!
        : utility.label;
    final iconColor = isActive
        ? style.utilitySelectedIconColor
        : style.utilityIconColor;

    return Semantics(
      button: true,
      selected: isActive,
      label: displayLabel,
      child: Tooltip(
        message: displayLabel,
        child: TrTappable(
          onPress: onTap,
          child: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: isActive
                  ? style.utilitySelectedBackgroundColor
                  : style.utilityBackgroundColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: TrIcon(utility.icon, size: 18, color: iconColor),
            ),
          ),
        ),
      ),
    );
  }
}

class _TrSidebarSubPanel extends StatelessWidget {
  const _TrSidebarSubPanel({
    required this.parentItem,
    required this.currentDestinationId,
    required this.onItemPress,
    required this.collapsed,
    required this.onToggleCollapse,
    required this.controller,
    required this.labels,
    required this.style,
    required this.borderWidth,
  });

  final TrSidebarItem parentItem;
  final String? currentDestinationId;
  final ValueChanged<TrSidebarItem> onItemPress;
  final bool collapsed;
  final VoidCallback onToggleCollapse;
  final TrSidebarController controller;
  final TrSidebarLabels labels;
  final TrSidebarStyle style;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    final targetWidth = collapsed ? style.collapsedWidth : style.subPanelWidth;
    final collapseButton = Semantics(
      button: true,
      label: collapsed ? labels.expandSubMenu : labels.collapseSubMenu,
      child: Tooltip(
        message: collapsed ? labels.expandSubMenu : labels.collapseSubMenu,
        child: TrTappable(
          key: const ValueKey<String>('TrSidebarSubPanelCollapseButton'),
          onPress: onToggleCollapse,
          child: Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: style.searchButtonBackgroundColor,
              borderRadius: style.borderRadius,
              border: Border.all(color: style.borderColor),
            ),
            child: Center(
              child: TrIcon(
                collapsed ? TrIcons.chevronRight : TrIcons.chevronLeft,
                size: 13,
                color: style.iconColor,
              ),
            ),
          ),
        ),
      ),
    );

    return AnimatedContainer(
      key: ValueKey<String>('TrSidebarSubPanel-${parentItem.id}'),
      duration: const Duration(milliseconds: 180),
      width: targetWidth,
      decoration: BoxDecoration(
        color: style.subPanelBackgroundColor,
        border: borderWidth > 0
            ? Border(
                right: BorderSide(color: style.borderColor, width: borderWidth),
              )
            : null,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final showExpandedContent = !collapsed && constraints.maxWidth >= 120;
          return ListView(
            padding: showExpandedContent
                ? const EdgeInsets.fromLTRB(10, 12, 10, 12)
                : const EdgeInsets.fromLTRB(6, 12, 6, 12),
            children: [
              if (showExpandedContent)
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 2, 0, 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          parentItem.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: style.subPanelTitleStyle,
                        ),
                      ),
                      collapseButton,
                    ],
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Center(child: collapseButton),
                ),
              for (final subGroup in parentItem.subGroups) ...[
                if (showExpandedContent && subGroup.label.isNotEmpty)
                  Semantics(
                    button: true,
                    expanded: !controller.isGroupExpanded('sub:${subGroup.id}'),
                    label: subGroup.label,
                    child: TrTappable(
                      key: ValueKey<String>(
                        'TrSidebarSubGroupToggle-${subGroup.id}',
                      ),
                      onPress: () =>
                          controller.toggleGroup('sub:${subGroup.id}'),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(10, 14, 8, 6),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                subGroup.label.toUpperCase(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: style.groupLabelStyle.copyWith(
                                  fontSize: 11,
                                  letterSpacing: 0.6,
                                ),
                              ),
                            ),
                            TrIcon(
                              controller.isGroupExpanded('sub:${subGroup.id}')
                                  ? TrIcons.caretDown
                                  : TrIcons.caretUp,
                              size: 12,
                              color: style.iconColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                TrCollapsible(
                  value:
                      !showExpandedContent ||
                          subGroup.label.isEmpty ||
                          !controller.isGroupExpanded('sub:${subGroup.id}')
                      ? 1.0
                      : 0.0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final subItem in subGroup.children)
                        _TrSidebarItemTile(
                          item: subItem,
                          sidebarExpanded: showExpandedContent,
                          isSelected: currentDestinationId != null
                              ? subItem.id == currentDestinationId
                              : subItem.selected,
                          onPress: () => onItemPress(subItem),
                          style: style,
                          maxLines: 2,
                        ),
                    ],
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _TrSidebarUtilityTile extends StatelessWidget {
  const _TrSidebarUtilityTile({
    required this.utility,
    required this.sidebarExpanded,
    required this.onTap,
    required this.style,
  });

  final TrSidebarUtility utility;
  final bool sidebarExpanded;
  final VoidCallback onTap;
  final TrSidebarStyle style;

  @override
  Widget build(BuildContext context) {
    final isActive = utility.active;
    final displayLabel = isActive && utility.activeLabel != null
        ? utility.activeLabel!
        : utility.label;
    final iconColor = isActive
        ? style.utilitySelectedIconColor
        : style.utilityIconColor;
    final textStyle = isActive
        ? style.utilitySelectedTextStyle
        : style.utilityTextStyle;

    Widget tile = Semantics(
      button: true,
      selected: isActive,
      label: displayLabel,
      child: TrTappable(
        onPress: onTap,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = sidebarExpanded && constraints.maxWidth >= 80;
            return Container(
              padding: isWide
                  ? style.itemPadding
                  : EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical:
                          style.itemPadding
                              .resolve(Directionality.of(context))
                              .vertical /
                          2,
                    ),
              decoration: BoxDecoration(
                color: isActive
                    ? style.utilitySelectedBackgroundColor
                    : style.utilityBackgroundColor,
                borderRadius: style.borderRadius,
              ),
              child: Row(
                mainAxisAlignment: isWide
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.center,
                children: [
                  TrIcon(utility.icon, size: 18, color: iconColor),
                  if (isWide)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Text(
                          displayLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textStyle,
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );

    if (!sidebarExpanded) {
      tile = Tooltip(message: displayLabel, child: tile);
    }

    return tile;
  }
}

class _TrSidebarAssistantButton extends StatelessWidget {
  const _TrSidebarAssistantButton({
    required this.isOpen,
    required this.sidebarExpanded,
    required this.onTap,
    required this.style,
    this.label = 'Assistente',
    this.icon = TrIcons.magicWand,
    this.shortcutLabel,
  });

  final bool isOpen;
  final bool sidebarExpanded;
  final VoidCallback onTap;
  final TrSidebarStyle style;
  final String label;
  final TrIconData icon;
  final String? shortcutLabel;

  @override
  Widget build(BuildContext context) {
    final iconColor = isOpen
        ? style.assistantSelectedIconColor
        : style.assistantIconColor;
    final textStyle = isOpen
        ? style.assistantSelectedTextStyle
        : style.assistantTextStyle;

    Widget button = Semantics(
      button: true,
      selected: isOpen,
      label: label,
      child: TrTappable(
        onPress: onTap,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = sidebarExpanded && constraints.maxWidth >= 80;
            final showShortcut =
                isWide && shortcutLabel != null && constraints.maxWidth >= 160;
            return Container(
              padding: isWide
                  ? style.itemPadding
                  : EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical:
                          style.itemPadding
                              .resolve(Directionality.of(context))
                              .vertical /
                          2,
                    ),
              decoration: BoxDecoration(
                color: isOpen
                    ? style.assistantSelectedBackgroundColor
                    : style.assistantBackgroundColor,
                borderRadius: style.borderRadius,
                border: Border.all(color: style.assistantBorderColor),
              ),
              child: Row(
                mainAxisAlignment: isWide
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.center,
                children: [
                  TrIcon(icon, size: 18, color: iconColor),
                  if (isWide)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textStyle,
                        ),
                      ),
                    ),
                  if (showShortcut)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: style.assistantBorderColor),
                      ),
                      child: Text(
                        shortcutLabel!,
                        style: textStyle.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );

    if (!sidebarExpanded) {
      button = Tooltip(message: label, preferBelow: false, child: button);
    }

    return button;
  }
}

class _TrSidebarProfileRow extends StatelessWidget {
  const _TrSidebarProfileRow({
    required this.profile,
    required this.sidebarExpanded,
    required this.popupOpen,
    required this.onTap,
    required this.style,
    this.backgroundColor,
  });

  final TrSidebarUserProfile profile;
  final bool sidebarExpanded;
  final bool popupOpen;
  final VoidCallback onTap;
  final TrSidebarStyle style;

  /// Cor de fundo da linha; `null` usa `style.profileBackgroundColor`.
  final Color? backgroundColor;

  String get _initials {
    if (profile.initials != null) return profile.initials!;
    final parts = profile.name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '';
    if (parts.length == 1) {
      return parts[0].substring(0, 1).toUpperCase();
    }
    return '${parts[0].substring(0, 1).toUpperCase()}${parts.last.substring(0, 1).toUpperCase()}';
  }

  @override
  Widget build(BuildContext context) {
    Widget row = Semantics(
      button: true,
      expanded: popupOpen,
      label: profile.name,
      child: TrTappable(
        onPress: onTap,
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Recolhido (e durante a animação de largura): só o avatar,
            // sem padding horizontal — o avatar de 32px não cabe no
            // conteúdo recolhido com o itemPadding completo.
            final showDetails = sidebarExpanded && constraints.maxWidth >= 134;
            final resolvedPadding = style.itemPadding.resolve(
              Directionality.of(context),
            );
            return Container(
              padding: showDetails
                  ? style.itemPadding
                  : EdgeInsets.symmetric(
                      vertical: resolvedPadding.vertical / 2,
                    ),
              decoration: BoxDecoration(
                color: backgroundColor ?? style.profileBackgroundColor,
                borderRadius: style.borderRadius,
              ),
              child: Row(
                mainAxisAlignment: showDetails
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.center,
                children: [
                  // Avatar
                  if (profile.avatar != null)
                    SizedBox(width: 32, height: 32, child: profile.avatar!)
                  else
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: style.profileAvatarBackgroundColor,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          _initials,
                          style: style.profileAvatarTextStyle,
                        ),
                      ),
                    ),
                  if (showDetails) ...[
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    profile.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: style.profileTextStyle,
                                  ),
                                ),
                                if (profile.badgeText != null) ...[
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: style.profileBadgeBackgroundColor,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      profile.badgeText!,
                                      style: style.profileBadgeStyle,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            if (profile.subtitle != null)
                              Text(
                                profile.subtitle!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: style.profileSubtitleStyle,
                              ),
                          ],
                        ),
                      ),
                    ),
                    TrIcon(
                      popupOpen ? TrIcons.caretUp : TrIcons.caretDown,
                      size: 16,
                      color: style.iconColor,
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );

    if (!sidebarExpanded) {
      row = Tooltip(message: profile.name, child: row);
    }

    return row;
  }
}

class _TrSidebarProfilePopup extends StatelessWidget {
  const _TrSidebarProfilePopup({
    required this.items,
    required this.onItemPressed,
    required this.onClose,
    required this.style,
  });

  final List<TrSidebarProfileMenuItem> items;
  final ValueChanged<String> onItemPressed;
  final VoidCallback onClose;
  final TrSidebarStyle style;

  @override
  Widget build(BuildContext context) {
    return Focus(
      autofocus: true,
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.escape) {
          onClose();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Container(
        width: 200,
        decoration: BoxDecoration(
          color: style.profilePopupBackgroundColor,
          border: Border.all(color: style.profilePopupBorderColor),
          borderRadius: style.profilePopupBorderRadius,
          boxShadow: [
            BoxShadow(
              color: style.profilePopupShadowColor,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final item in items)
              Semantics(
                button: true,
                label: item.label,
                child: TrTappable(
                  onPress: () => onItemPressed(item.id),
                  child: Padding(
                    padding: style.profilePopupPadding,
                    child: Row(
                      children: [
                        if (item.icon != null) ...[
                          TrIcon(
                            item.icon!,
                            size: 16,
                            color: style.profilePopupIconColor,
                          ),
                          const SizedBox(width: 8),
                        ],
                        Expanded(
                          child: Text(
                            item.label,
                            style: style.profilePopupTextStyle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TrSidebarPalette extends StatelessWidget {
  const _TrSidebarPalette({
    required this.style,
    required this.entries,
    required this.highlightedIndex,
    required this.searchController,
    required this.searchFocusNode,
    required this.onQueryChanged,
    required this.onEntrySelected,
  });

  final TrSidebarStyle style;
  final List<TrSidebarCatalogEntry> entries;
  final int highlightedIndex;
  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<TrSidebarCatalogEntry> onEntrySelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: style.paletteWidth,
      decoration: BoxDecoration(
        color: style.paletteBackgroundColor,
        borderRadius: style.paletteBorderRadius,
        boxShadow: style.paletteShadows,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: style.padding,
            child: TrSearchField(
              hintText: 'Buscar...',
              autofocus: true,
              focusNode: searchFocusNode,
              controller: searchController,
              onChanged: onQueryChanged,
            ),
          ),
          if (entries.isEmpty)
            Padding(
              padding: style.padding,
              child: Text('Nenhum resultado', style: style.itemTextStyle),
            )
          else
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: style.padding,
                children: [
                  for (var index = 0; index < entries.length; index++)
                    _buildEntryTile(
                      entries[index],
                      isHighlighted: index == highlightedIndex,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEntryTile(
    TrSidebarCatalogEntry entry, {
    required bool isHighlighted,
  }) {
    final secondaryParts = <String>[
      entry.category,
      if (entry.description != null) entry.description!,
    ];
    return Semantics(
      button: true,
      selected: isHighlighted,
      label: entry.label,
      child: TrTappable(
        onPress: () => onEntrySelected(entry),
        child: Container(
          padding: style.itemPadding,
          decoration: BoxDecoration(
            color: isHighlighted
                ? style.itemSelectedBackgroundColor
                : Colors.transparent,
            borderRadius: style.borderRadius,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                entry.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: isHighlighted
                    ? style.itemSelectedTextStyle
                    : style.itemTextStyle,
              ),
              if (secondaryParts.isNotEmpty)
                Text(
                  secondaryParts.join(' • '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style.groupLabelStyle,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrSidebarMobileDestination extends StatelessWidget {
  const _TrSidebarMobileDestination({
    required this.item,
    required this.isSelected,
    required this.onTap,
    required this.style,
  });

  final TrSidebarItem item;
  final bool isSelected;
  final VoidCallback onTap;
  final TrSidebarStyle style;

  @override
  Widget build(BuildContext context) {
    final iconColor = isSelected ? style.selectedIconColor : style.iconColor;
    final textStyle = isSelected
        ? style.utilitySelectedTextStyle
        : style.utilityTextStyle;
    return Semantics(
      button: true,
      selected: isSelected,
      enabled: true,
      label: item.semanticsLabel ?? item.label,
      child: TrTappable(
        onPress: onTap,
        child: Container(
          height: 48,
          alignment: Alignment.center,
          padding: style.itemPadding,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (item.icon != null)
                TrIcon(item.icon!, size: 20, color: iconColor),
              if (item.icon != null) const SizedBox(height: 2),
              Flexible(
                child: Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrSidebarMobileMenuButton extends StatelessWidget {
  const _TrSidebarMobileMenuButton({
    required this.onTap,
    required this.labels,
    required this.style,
  });

  final VoidCallback onTap;
  final TrSidebarLabels labels;
  final TrSidebarStyle style;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: labels.openMenu,
      child: TrTappable(
        onPress: onTap,
        child: Container(
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          alignment: Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TrIcon(TrIcons.menu, size: 20, color: style.iconColor),
              const SizedBox(height: 2),
              Text(
                labels.menuBarLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: style.utilityTextStyle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrSidebarMobileAssistantButton extends StatelessWidget {
  const _TrSidebarMobileAssistantButton({
    required this.isOpen,
    required this.onTap,
    required this.style,
    this.label = 'Assistente',
    this.icon = TrIcons.magicWand,
  });

  final bool isOpen;
  final VoidCallback onTap;
  final TrSidebarStyle style;
  final String label;
  final TrIconData icon;

  @override
  Widget build(BuildContext context) {
    final iconColor = isOpen
        ? style.assistantSelectedIconColor
        : style.assistantIconColor;
    return Semantics(
      button: true,
      selected: isOpen,
      label: label,
      child: TrTappable(
        onPress: onTap,
        child: Container(
          width: style.mobileBarHeight,
          height: style.mobileBarHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isOpen
                ? style.assistantSelectedBackgroundColor
                : style.mobileBarBackgroundColor,
            boxShadow: style.mobileBarShadows,
          ),
          child: TrIcon(icon, size: 22, color: iconColor),
        ),
      ),
    );
  }
}

/// Gaveta mobile de tela cheia (raiz e drill-down), apresentada via
/// [TrPortal] pelo estado — nunca via `Scaffold.drawer`. A entrada é um
/// deslizamento lateral curto (~200 ms) a partir da borda esquerda.
class _TrSidebarDrawer extends StatelessWidget {
  const _TrSidebarDrawer({
    required this.style,
    required this.screenSize,
    required this.groups,
    required this.currentGroup,
    required this.currentItem,
    required this.profile,
    required this.profileMenuItems,
    required this.profilePopupOpen,
    required this.currentDestinationId,
    required this.searchEnabled,
    required this.searchFocusNode,
    required this.palettePortalController,
    required this.paletteBuilder,
    required this.onSearchTap,
    required this.onClose,
    required this.onBack,
    required this.onGroupTap,
    required this.onLeafTap,
    required this.onProfileTap,
    required this.onProfileMenuItemPressed,
    required this.onProfileClose,
  });

  final TrSidebarStyle style;
  final Size screenSize;
  final List<TrSidebarGroup> groups;

  /// Grupo do drill-down; `null` = raiz da gaveta.
  final TrSidebarGroup? currentGroup;

  /// Item com subníveis (`subGroups`) em drill-down; `null` = fora de subnível.
  final TrSidebarItem? currentItem;
  final TrSidebarUserProfile? profile;
  final List<TrSidebarProfileMenuItem> profileMenuItems;
  final bool profilePopupOpen;
  final String? currentDestinationId;
  final bool searchEnabled;
  final FocusNode searchFocusNode;
  final TrPortalController palettePortalController;
  final Widget Function(BuildContext context) paletteBuilder;
  final VoidCallback onSearchTap;
  final VoidCallback onClose;
  final VoidCallback onBack;
  final ValueChanged<TrSidebarGroup> onGroupTap;
  final ValueChanged<TrSidebarItem> onLeafTap;
  final VoidCallback onProfileTap;
  final ValueChanged<String> onProfileMenuItemPressed;
  final VoidCallback onProfileClose;

  @override
  Widget build(BuildContext context) {
    final group = currentGroup;
    final item = currentItem;
    final safePadding = MediaQuery.paddingOf(context);
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: -1, end: 0),
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      builder: (context, value, child) => Transform.translate(
        offset: Offset(value * screenSize.width, 0),
        child: child,
      ),
      child: Container(
        key: const ValueKey<String>('TrSidebarDrawer'),
        width: screenSize.width,
        height: screenSize.height,
        padding: EdgeInsets.only(
          top: safePadding.top,
          bottom: safePadding.bottom,
        ),
        decoration: BoxDecoration(
          color: style.drawerBackgroundColor,
          borderRadius: style.drawerBorderRadius,
        ),
        child: item != null
            ? _buildItemDrillDown(context, item)
            : group != null
            ? _buildDrillDown(context, group)
            : _buildRoot(context),
      ),
    );
  }

  Widget _buildRoot(BuildContext context) {
    final verticalPadding = style.padding
        .resolve(Directionality.of(context))
        .vertical;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (searchEnabled)
          Padding(
            padding: EdgeInsets.only(top: verticalPadding),
            child: TrPortal(
              controller: palettePortalController,
              offset: const Offset(0, 8),
              portalBuilder: (overlayContext, _) =>
                  paletteBuilder(overlayContext),
              child: _TrSidebarPaletteSearchTrigger(
                key: const ValueKey<String>('TrSidebarDrawerSearchField'),
                focusNode: searchFocusNode,
                onPress: onSearchTap,
                style: style,
              ),
            ),
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [_buildCloseButton(context)],
        ),
        Expanded(
          child: ListView(
            padding: style.padding,
            children: [
              for (final group in groups) _buildSection(context, group),
            ],
          ),
        ),
        if (profile != null) ...[
          if (profilePopupOpen)
            Padding(
              padding: style.padding,
              child: _TrSidebarProfilePopup(
                items: profileMenuItems,
                onItemPressed: onProfileMenuItemPressed,
                onClose: onProfileClose,
                style: style,
              ),
            ),
          Padding(
            padding: style.padding,
            child: Container(
              key: const ValueKey<String>('TrSidebarDrawerAccountRow'),
              decoration: BoxDecoration(
                color: style.drawerAccountBackgroundColor,
                borderRadius: style.borderRadius,
              ),
              child: _TrSidebarProfileRow(
                profile: profile!,
                sidebarExpanded: true,
                popupOpen: profilePopupOpen,
                onTap: onProfileTap,
                style: style,
                backgroundColor: Colors.transparent,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDrillDown(BuildContext context, TrSidebarGroup group) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: style.padding,
          child: Row(
            children: [
              _buildBackButton(context),
              Expanded(
                child: Text(
                  group.label,
                  key: const ValueKey<String>('TrSidebarDrawerGroupTitle'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style.itemTextStyle.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              _buildCloseButton(context),
            ],
          ),
        ),
        const TrDivider(),
        Expanded(
          child: ListView(
            padding: style.padding,
            children: [
              for (final item in group.children)
                _TrSidebarItemTile(
                  item: item,
                  sidebarExpanded: true,
                  isSelected: currentDestinationId != null
                      ? item.id == currentDestinationId
                      : item.selected,
                  onPress: () => onLeafTap(item),
                  style: style,
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildItemDrillDown(BuildContext context, TrSidebarItem parentItem) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: style.padding,
          child: Row(
            children: [
              _buildBackButton(context),
              Expanded(
                child: Text(
                  parentItem.label,
                  key: const ValueKey<String>('TrSidebarDrawerGroupTitle'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style.subPanelTitleStyle,
                ),
              ),
              _buildCloseButton(context),
            ],
          ),
        ),
        const TrDivider(),
        Expanded(
          child: ListView(
            padding: style.padding,
            children: [
              for (final subGroup in parentItem.subGroups) ...[
                if (subGroup.label.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 14, 4, 6),
                    child: Text(
                      subGroup.label.toUpperCase(),
                      style: style.groupLabelStyle.copyWith(letterSpacing: 0.6),
                    ),
                  ),
                _buildDrawerCard(
                  children: [
                    for (var i = 0; i < subGroup.children.length; i++) ...[
                      if (i > 0) const TrDivider(),
                      _buildDrawerItemRow(subGroup.children[i]),
                    ],
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDrawerCard({required List<Widget> children}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: style.backgroundColor,
        borderRadius: style.borderRadius,
        border: Border.all(color: style.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Widget _buildDrawerItemRow(TrSidebarItem item) {
    final isSelected = currentDestinationId != null
        ? item.id == currentDestinationId
        : item.selected;
    return Semantics(
      button: true,
      selected: isSelected,
      label: item.semanticsLabel ?? item.label,
      child: TrTappable(
        onPress: () => onLeafTap(item),
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              if (item.icon != null) ...[
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: style.itemSelectedBackgroundColor,
                    borderRadius: style.borderRadius,
                  ),
                  child: Center(
                    child: TrIcon(
                      item.icon!,
                      size: 16,
                      color: style.selectedIconColor,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: isSelected
                      ? style.itemSelectedTextStyle
                      : style.itemTextStyle,
                ),
              ),
              ExcludeSemantics(
                child: TrIcon(
                  TrIcons.chevronRight,
                  size: 16,
                  color: style.iconColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, TrSidebarGroup group) {
    if (group.label.isEmpty) {
      return _buildDrawerCard(
        children: [
          for (var i = 0; i < group.children.length; i++) ...[
            if (i > 0) const TrDivider(),
            _buildDrawerItemRow(group.children[i]),
          ],
        ],
      );
    }
    // Sem Semantics externo: o rótulo visível do grupo é a fonte única do
    // nome acessível (o nó do TrTappable o mescla exatamente).
    return TrTappable(
      onPress: () => onGroupTap(group),
      child: Container(
        key: ValueKey<String>('TrSidebarDrawerSection-${group.id}'),
        constraints: const BoxConstraints(minHeight: 48),
        padding: style.itemPadding,
        decoration: BoxDecoration(borderRadius: style.borderRadius),
        child: Row(
          children: [
            Expanded(
              child: Text(
                group.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: style.groupLabelStyle,
              ),
            ),
            const SizedBox(width: 8),
            ExcludeSemantics(
              child: TrIcon(
                TrIcons.chevronRight,
                size: 18,
                color: style.iconColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    // O texto visível "Voltar" é a fonte única do nome acessível.
    return TrTappable(
      onPress: onBack,
      child: Container(
        constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
        alignment: Alignment.center,
        padding: style.itemPadding,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ExcludeSemantics(
              child: TrIcon(
                TrIcons.arrowBack,
                size: 18,
                color: style.iconColor,
              ),
            ),
            const SizedBox(width: 8),
            Text('Voltar', style: style.itemTextStyle),
          ],
        ),
      ),
    );
  }

  Widget _buildCloseButton(BuildContext context) {
    return TrTappable(
      semanticsLabel: 'Fechar',
      onPress: onClose,
      child: Container(
        width: 48,
        height: 48,
        alignment: Alignment.center,
        child: ExcludeSemantics(
          child: TrIcon(TrIcons.close, size: 20, color: style.iconColor),
        ),
      ),
    );
  }
}

class _TrSidebarMobileUtilityButton extends StatelessWidget {
  const _TrSidebarMobileUtilityButton({
    required this.utility,
    required this.onTap,
    required this.style,
  });

  final TrSidebarUtility utility;
  final VoidCallback onTap;
  final TrSidebarStyle style;

  @override
  Widget build(BuildContext context) {
    final isActive = utility.active;
    final displayLabel = isActive && utility.activeLabel != null
        ? utility.activeLabel!
        : utility.label;
    final iconColor = isActive
        ? style.utilitySelectedIconColor
        : style.utilityIconColor;
    final textStyle = isActive
        ? style.utilitySelectedTextStyle
        : style.utilityTextStyle;
    return Semantics(
      button: true,
      selected: isActive,
      label: displayLabel,
      child: TrTappable(
        onPress: onTap,
        child: Container(
          padding: style.itemPadding,
          decoration: BoxDecoration(
            color: isActive
                ? style.utilitySelectedBackgroundColor
                : style.utilityBackgroundColor,
            borderRadius: style.borderRadius,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TrIcon(utility.icon, size: 18, color: iconColor),
              const SizedBox(width: 8),
              Text(
                displayLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textStyle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
