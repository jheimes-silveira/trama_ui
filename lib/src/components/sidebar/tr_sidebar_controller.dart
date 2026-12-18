import 'package:flutter/foundation.dart';

/// Controlador de [TrSidebar] que gerencia o estado geral expandido/recolhido e
/// o estado de expansão por grupo, além do estado de drawer e palette.
class TrSidebarController extends ChangeNotifier {
  /// Cria um [TrSidebarController].
  TrSidebarController({
    bool initiallyExpanded = true,
    bool initiallySubPanelExpanded = true,
    Set<String> expandedGroups = const <String>{},
  }) : _expanded = initiallyExpanded,
       _subPanelExpanded = initiallySubPanelExpanded,
       _expandedGroups = Set<String>.from(expandedGroups),
       _drawerOpen = false,
       _drawerGroupId = null,
       _drawerItemId = null,
       _paletteOpen = false;

  bool _expanded;
  bool _subPanelExpanded;
  final Set<String> _expandedGroups;
  bool _drawerOpen;
  String? _drawerGroupId;
  String? _drawerItemId;
  bool _paletteOpen;

  /// Indica se a barra lateral está atualmente expandida (`true`) ou recolhida (`false`).
  bool get expanded => _expanded;

  /// Indica se o painel secundário de subníveis está expandido (`true`) ou recolhido (`false`).
  bool get subPanelExpanded => _subPanelExpanded;

  /// Indica se a gaveta (drawer) está atualmente aberta.
  bool get drawerOpen => _drawerOpen;

  /// ID do grupo atualmente aberto na gaveta. `null` quando a gaveta está na raiz.
  String? get drawerGroupId => _drawerGroupId;

  /// ID do item com subníveis (`subGroups`) atualmente aberto na gaveta mobile.
  String? get drawerItemId => _drawerItemId;

  /// Indica se a palette está atualmente aberta.
  bool get paletteOpen => _paletteOpen;

  /// Expande a barra lateral.
  void expand() => setExpanded(true);

  /// Recolhe a barra lateral.
  void collapse() => setExpanded(false);

  /// Alterna o estado expandido/recolhido da barra lateral.
  void toggle() => setExpanded(!_expanded);

  /// Define o estado expandido da barra lateral.
  void setExpanded(bool value) {
    if (_expanded == value) {
      return;
    }
    _expanded = value;
    notifyListeners();
  }

  /// Alterna o estado expandido/recolhido do painel secundário de subníveis.
  void toggleSubPanel() => setSubPanelExpanded(!_subPanelExpanded);

  /// Define o estado expandido do painel secundário de subníveis.
  void setSubPanelExpanded(bool value) {
    if (_subPanelExpanded == value) {
      return;
    }
    _subPanelExpanded = value;
    notifyListeners();
  }

  /// Indica se o grupo identificado por [groupId] está atualmente expandido.
  bool isGroupExpanded(String groupId) => _expandedGroups.contains(groupId);

  /// Alterna a expansão do grupo identificado por [groupId].
  void toggleGroup(String groupId) {
    if (_expandedGroups.contains(groupId)) {
      _expandedGroups.remove(groupId);
    } else {
      _expandedGroups.add(groupId);
    }
    notifyListeners();
  }

  /// Define explicitamente a expansão para [groupId].
  void setGroupExpanded(String groupId, bool expanded) {
    final changed = expanded
        ? _expandedGroups.add(groupId)
        : _expandedGroups.remove(groupId);
    if (changed) {
      notifyListeners();
    }
  }

  // --- Drawer state ---

  /// Abre a gaveta na raiz (nenhum grupo específico selecionado).
  ///
  /// Abrir já aberto na raiz é no-op; abrir já aberto num grupo reseta para
  /// a raiz, notificando uma vez.
  void openDrawer() {
    if (_drawerOpen && _drawerGroupId == null && _drawerItemId == null) return;
    _drawerOpen = true;
    _drawerGroupId = null;
    _drawerItemId = null;
    notifyListeners();
  }

  /// Fecha a gaveta e limpa o grupo/item selecionado.
  ///
  /// Fechar já fechada é no-op.
  void closeDrawer() {
    if (!_drawerOpen) return;
    _drawerOpen = false;
    _drawerGroupId = null;
    _drawerItemId = null;
    notifyListeners();
  }

  /// Abre a gaveta diretamente no grupo [id].
  ///
  /// Funciona mesmo com a gaveta fechada (abre no grupo). Repetir com o
  /// mesmo [id] já aberto é no-op.
  void drillIntoGroup(String id) {
    if (_drawerOpen && _drawerGroupId == id && _drawerItemId == null) return;
    _drawerOpen = true;
    _drawerGroupId = id;
    _drawerItemId = null;
    notifyListeners();
  }

  /// Abre a gaveta diretamente nos subníveis (`subGroups`) do item [itemId].
  void drillIntoItem(String itemId) {
    if (_drawerOpen && _drawerItemId == itemId) return;
    _drawerOpen = true;
    _drawerGroupId = null;
    _drawerItemId = itemId;
    notifyListeners();
  }

  /// Volta para a raiz da gaveta, mantendo a gaveta aberta.
  ///
  /// Já na raiz — ou com a gaveta fechada — é no-op.
  void backToDrawerRoot() {
    if (!_drawerOpen || (_drawerGroupId == null && _drawerItemId == null)) {
      return;
    }
    _drawerGroupId = null;
    _drawerItemId = null;
    notifyListeners();
  }

  // --- Palette state ---

  /// Alterna a visibilidade da palette.
  void togglePalette() {
    if (_paletteOpen) {
      closePalette();
    } else {
      openPalette();
    }
  }

  /// Abre a palette.
  void openPalette() {
    if (_paletteOpen) return;
    _paletteOpen = true;
    notifyListeners();
  }

  /// Fecha a palette.
  void closePalette() {
    if (!_paletteOpen) return;
    _paletteOpen = false;
    notifyListeners();
  }
}
