import 'package:flutter/foundation.dart';

/// Controlador de [TrSidebar] que gerencia o estado geral expandido/recolhido e
/// o estado de expansão por grupo.
class TrSidebarController extends ChangeNotifier {
  /// Cria um [TrSidebarController].
  TrSidebarController({
    bool initiallyExpanded = true,
    Set<String> expandedGroups = const <String>{},
  }) : _expanded = initiallyExpanded,
       _expandedGroups = Set<String>.from(expandedGroups);

  bool _expanded;
  final Set<String> _expandedGroups;

  /// Indica se a barra lateral está atualmente expandida (`true`) ou recolhida (`false`).
  bool get expanded => _expanded;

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
}
