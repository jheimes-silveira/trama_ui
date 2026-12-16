import 'package:flutter/foundation.dart';

import 'tr_json_diagnostic.dart';
import 'tr_json_edit.dart';
import 'tr_json_parser.dart';
import 'tr_json_path.dart';

/// Vista ativa do editor.
enum TrJsonViewMode { tree, text }

/// Controlador externo do `TrJsonView`.
///
/// Mantém texto, valor decodificado (última versão válida), diagnósticos,
/// modo, estado de expansão da árvore, busca e histórico (desfazer/refazer).
final class TrJsonViewController extends ChangeNotifier {
  TrJsonViewController({
    Object? json,
    String? text,
    this.mode = TrJsonViewMode.tree,
    this.indent = 2,
    this.initialExpandDepth = 1,
  }) : assert(
         json == null || text == null,
         'Passe apenas um dos dois: json ou text',
       ) {
    if (text != null) {
      _applyText(text, recordHistory: false);
    } else if (json is String) {
      _applyText(json, recordHistory: false);
    } else if (json != null) {
      _value = trJsonDeepClone(json);
      _desiredText = trJsonEncode(_value, indent: indent);
      _text = _desiredText;
      _diagnostics = const <TrJsonDiagnostic>[];
    } else {
      _text = '';
      _desiredText = '';
      _diagnostics = trParseJson('').diagnostics;
    }
    _recomputeMatches();
  }

  /// Modo inicial (árvore por padrão).
  TrJsonViewMode mode;

  /// Indentação usada ao formatar/encodar.
  final int indent;

  /// Profundidade inicial expandida na árvore (1 = raiz aberta).
  final int initialExpandDepth;

  String _text = '';
  String _desiredText = '';
  Object? _value;
  List<TrJsonDiagnostic> _diagnostics = const <TrJsonDiagnostic>[];
  int _valueRevision = 0;
  int _textRevision = 0;

  final Set<String> _expanded = <String>{};
  final Set<String> _collapsed = <String>{};
  bool _expandAll = false;

  bool _searchOpen = false;
  String _query = '';
  List<int> _matchOffsets = const <int>[];
  int _matchIndex = -1;

  int? _selectedDiagnosticIndex;
  TrJsonPath? _selectedPath;

  final List<String> _undoStack = <String>[];
  final List<String> _redoStack = <String>[];
  static const int _maxHistory = 100;

  /// Texto bruto atual (pode ser inválido).
  String get text => _text;

  /// Último valor válido decodificado (ou o valor definido via [setJson]).
  Object? get value => _value;

  /// Diagnósticos do texto atual (vazio = válido).
  List<TrJsonDiagnostic> get diagnostics => _diagnostics;

  bool get isValid => _diagnostics.isEmpty && _text.trim().isNotEmpty;

  bool get isEmpty => _text.trim().isEmpty;

  int get valueRevision => _valueRevision;
  int get textRevision => _textRevision;

  bool get canUndo => _undoStack.isNotEmpty;
  bool get canRedo => _redoStack.isNotEmpty;

  bool get isSearchOpen => _searchOpen;
  String get query => _query;
  List<int> get matchOffsets => _matchOffsets;
  int get matchCount => _matchOffsets.length;
  int get currentMatchIndex => _matchIndex;

  /// Deslocamento do match atual, se houver.
  int? get currentMatchOffset =>
      (_matchIndex >= 0 && _matchIndex < _matchOffsets.length)
      ? _matchOffsets[_matchIndex]
      : null;

  int? get selectedDiagnosticIndex => _selectedDiagnosticIndex;
  TrJsonDiagnostic? get selectedDiagnostic {
    final index = _selectedDiagnosticIndex;
    if (index == null || index < 0 || index >= _diagnostics.length) {
      return null;
    }
    return _diagnostics[index];
  }

  TrJsonPath? get selectedPath => _selectedPath;

  // --- Texto / valor -----------------------------------------------------

  void setText(String text, {bool recordHistory = true}) {
    if (text == _text) return;
    if (recordHistory) _pushHistory(_text);
    _redoStack.clear();
    _applyText(text);
    _recomputeMatches();
    notifyListeners();
  }

  /// Define o documento a partir de um valor já decodificado (ou texto JSON
  /// quando [json] é [String]).
  void setJson(Object? json) {
    if (json is String) {
      setText(json);
      return;
    }
    _pushHistory(_text);
    _redoStack.clear();
    final cloned = trJsonDeepClone(json);
    _value = cloned;
    _text = trJsonEncode(cloned, indent: indent);
    _desiredText = _text;
    _diagnostics = const <TrJsonDiagnostic>[];
    _valueRevision++;
    _textRevision++;
    _recomputeMatches();
    notifyListeners();
  }

  /// Alias de [setJson].
  void setValue(Object? value) => setJson(value);

  void _applyText(String text, {bool recordHistory = true}) {
    _text = text;
    final result = trParseJson(text);
    _diagnostics = result.diagnostics;
    if (result.isValid) {
      _value = result.value;
      _desiredText = text;
      _valueRevision++;
    }
    _textRevision++;
  }

  void _pushHistory(String text) {
    if (_undoStack.isNotEmpty && _undoStack.last == text) return;
    _undoStack.add(text);
    if (_undoStack.length > _maxHistory) _undoStack.removeAt(0);
  }

  void undo() {
    if (_undoStack.isEmpty) return;
    _redoStack.add(_text);
    final previous = _undoStack.removeLast();
    _applyText(previous, recordHistory: false);
    _recomputeMatches();
    notifyListeners();
  }

  void redo() {
    if (_redoStack.isEmpty) return;
    _undoStack.add(_text);
    final next = _redoStack.removeLast();
    _applyText(next, recordHistory: false);
    _recomputeMatches();
    notifyListeners();
  }

  // --- Formatação ---------------------------------------------------------

  /// Reencoda o valor válido com a indentação configurada.
  void format() {
    if (!isValid) return;
    _pushHistory(_text);
    _redoStack.clear();
    _text = trJsonEncode(_value, indent: indent);
    _desiredText = _text;
    _textRevision++;
    _recomputeMatches();
    notifyListeners();
  }

  /// Reencoda o valor válido de forma compacta (uma linha).
  void minify() {
    if (!isValid) return;
    _pushHistory(_text);
    _redoStack.clear();
    _text = trJsonEncode(_value, indent: 0);
    _desiredText = _text;
    _textRevision++;
    _recomputeMatches();
    notifyListeners();
  }

  /// Ordena as chaves de todos os objetos e reformata.
  void sortKeys() {
    if (!isValid) return;
    _pushHistory(_text);
    _redoStack.clear();
    _value = trJsonSortKeysDeep(_value);
    _text = trJsonEncode(_value, indent: indent);
    _desiredText = _text;
    _valueRevision++;
    _textRevision++;
    _recomputeMatches();
    notifyListeners();
  }

  // --- Modo ---------------------------------------------------------------

  void setMode(TrJsonViewMode mode) {
    if (this.mode == mode) return;
    this.mode = mode;
    notifyListeners();
  }

  void toggleMode() {
    mode = mode == TrJsonViewMode.tree
        ? TrJsonViewMode.text
        : TrJsonViewMode.tree;
    notifyListeners();
  }

  // --- Expansão da árvore -------------------------------------------------

  bool isExpanded(TrJsonPath path) {
    final key = path.toJsonPath();
    if (_collapsed.contains(key)) return false;
    if (_expanded.contains(key)) return true;
    if (_expandAll) return true;
    return path.depth < initialExpandDepth;
  }

  void toggleExpanded(TrJsonPath path) {
    final key = path.toJsonPath();
    if (isExpanded(path)) {
      _expanded.remove(key);
      _collapsed.add(key);
      _expandAll = false;
    } else {
      _collapsed.remove(key);
      _expanded.add(key);
    }
    notifyListeners();
  }

  void expandAll() {
    _expandAll = true;
    _collapsed.clear();
    notifyListeners();
  }

  void collapseAll() {
    _expandAll = false;
    _expanded.clear();
    // Recolhe tudo inclusive a raiz: marca cada nó conhecido como recolhido
    // via profundidade 0 — resolvido em isExpanded por initialExpandDepth
    // apenas quando não há overrides; então limpamos e forçamos recolher
    // registrando a raiz explicitamente.
    _collapsed.add(TrJsonPath.root.toJsonPath());
    notifyListeners();
  }

  // --- Busca --------------------------------------------------------------

  void openSearch() {
    if (_searchOpen) return;
    _searchOpen = true;
    notifyListeners();
  }

  void closeSearch() {
    if (!_searchOpen && _query.isEmpty) return;
    _searchOpen = false;
    _query = '';
    _matchOffsets = const <int>[];
    _matchIndex = -1;
    notifyListeners();
  }

  void setQuery(String query) {
    if (_query == query) {
      _recomputeMatches();
      notifyListeners();
      return;
    }
    _query = query;
    _recomputeMatches();
    notifyListeners();
  }

  void nextMatch() {
    if (_matchOffsets.isEmpty) return;
    _matchIndex = (_matchIndex + 1) % _matchOffsets.length;
    notifyListeners();
  }

  void previousMatch() {
    if (_matchOffsets.isEmpty) return;
    _matchIndex = _matchIndex <= 0 ? _matchOffsets.length - 1 : _matchIndex - 1;
    notifyListeners();
  }

  void _recomputeMatches() {
    if (_query.isEmpty) {
      _matchOffsets = const <int>[];
      _matchIndex = -1;
      return;
    }
    final haystack = _text.toLowerCase();
    final needle = _query.toLowerCase();
    final offsets = <int>[];
    var start = 0;
    while (true) {
      final index = haystack.indexOf(needle, start);
      if (index < 0) break;
      offsets.add(index);
      start = index + needle.length;
    }
    _matchOffsets = offsets;
    if (offsets.isEmpty) {
      _matchIndex = -1;
    } else if (_matchIndex < 0 || _matchIndex >= offsets.length) {
      _matchIndex = 0;
    }
  }

  // --- Diagnósticos / seleção ---------------------------------------------

  /// Seleciona o diagnóstico [index] e muda para a vista de texto.
  void goToDiagnostic(int index) {
    if (index < 0 || index >= _diagnostics.length) return;
    _selectedDiagnosticIndex = index;
    mode = TrJsonViewMode.text;
    notifyListeners();
  }

  void selectPath(TrJsonPath? path) {
    _selectedPath = path;
    notifyListeners();
  }

  // --- Edições programáticas por caminho -----------------------------------

  /// Replace o nó em [path] por [newValue] (`null` torna o nó JSON `null`;
  /// para remover use [removeAt]).
  void updateValue(TrJsonPath path, Object? newValue) {
    final current = _value;
    if (current == null && !path.isRoot) return;
    Object? updated;
    if (path.isRoot) {
      updated = trJsonDeepClone(newValue);
    } else {
      final root = trJsonDeepClone(current);
      final parent = path.parent.resolve(root);
      final last = path.lastSegment;
      if (parent is Map && last is String) {
        parent[last] = trJsonDeepClone(newValue);
      } else if (parent is List &&
          last is int &&
          last >= 0 &&
          last < parent.length) {
        parent[last] = trJsonDeepClone(newValue);
      } else {
        return;
      }
      updated = root;
    }
    setJson(updated);
  }

  /// Renomeia a chave de um objeto preservando a posição.
  void renameKey(TrJsonPath path, String newKey) {
    if (path.isRoot || path.lastSegment is! String) return;
    final oldKey = path.lastSegment! as String;
    if (oldKey == newKey || newKey.isEmpty) return;
    final parent = path.parent.resolve(_value);
    if (parent is! Map) return;
    final rebuilt = <String, Object?>{};
    parent.forEach((key, value) {
      rebuilt['$key' == oldKey ? newKey : '$key'] = value;
    });
    updateValue(path.parent, rebuilt);
  }

  /// Adiciona um item ao contêiner em [path]: nova chave em objetos,
  /// append em listas.
  void addChild(
    TrJsonPath path, {
    Object? value,
    String keyHint = 'novoValor',
  }) {
    final node = path.resolve(_value);
    if (node is Map) {
      final copy = <String, Object?>{};
      node.forEach((k, v) => copy['$k'] = v);
      var key = keyHint;
      var suffix = 2;
      while (copy.containsKey(key)) {
        key = '$key${suffix++}';
      }
      copy[key] = trJsonDeepClone(value);
      updateValue(path, copy);
    } else if (node is List) {
      final copy = List<Object?>.from(node);
      copy.add(trJsonDeepClone(value));
      updateValue(path, copy);
    }
  }

  /// Remove o nó em [path]. Remover a raiz limpa o documento.
  void removeAt(TrJsonPath path) {
    if (path.isRoot) {
      setText('');
      return;
    }
    final root = trJsonDeepClone(_value);
    final parent = path.parent.resolve(root);
    final last = path.lastSegment;
    var changed = false;
    if (parent is Map && last is String && parent.containsKey(last)) {
      parent.remove(last);
      changed = true;
    } else if (parent is List &&
        last is int &&
        last >= 0 &&
        last < parent.length) {
      parent.removeAt(last);
      changed = true;
    }
    if (changed) setJson(root);
  }

  /// Duplica o nó em [path] logo após o original.
  void duplicate(TrJsonPath path) {
    if (path.isRoot) return;
    final node = path.resolve(_value);
    final parentPath = path.parent;
    final parent = parentPath.resolve(_value);
    final last = path.lastSegment;
    if (parent is List && last is int && last >= 0 && last < parent.length) {
      final copy = List<Object?>.from(parent);
      copy.insert(last + 1, trJsonDeepClone(node));
      updateValue(parentPath, copy);
    } else if (parent is Map && last is String) {
      final copy = <String, Object?>{};
      var key = '${last}_copia';
      var suffix = 2;
      parent.forEach((k, v) {
        copy['$k'] = v;
        if ('$k' == last) {
          var candidate = key;
          while (parent.containsKey(candidate)) {
            candidate = '${last}_copia${suffix++}';
          }
          key = candidate;
          copy[candidate] = trJsonDeepClone(v);
        }
      });
      updateValue(parentPath, copy);
    }
  }

  void moveUp(TrJsonPath path) => _move(path, -1);
  void moveDown(TrJsonPath path) => _move(path, 1);

  void _move(TrJsonPath path, int delta) {
    if (path.isRoot) return;
    final parentPath = path.parent;
    final parent = parentPath.resolve(_value);
    final last = path.lastSegment;
    if (parent is List && last is int) {
      final target = last + delta;
      if (target < 0 || target >= parent.length) return;
      final copy = List<Object?>.from(parent);
      final item = copy.removeAt(last);
      copy.insert(target, item);
      updateValue(parentPath, copy);
      _selectedPath = parentPath.child(target);
    } else if (parent is Map && last is String) {
      final entries = parent.entries.toList();
      final index = entries.indexWhere((e) => '${e.key}' == last);
      if (index < 0) return;
      final target = index + delta;
      if (target < 0 || target >= entries.length) return;
      final entry = entries.removeAt(index);
      entries.insert(target, entry);
      final copy = <String, Object?>{};
      for (final e in entries) {
        copy['${e.key}'] = e.value;
      }
      updateValue(parentPath, copy);
      _selectedPath = parentPath.child('${entry.key}');
    }
  }

  /// Converte o tipo do nó em [path] para [type], preservando filhos quando
  /// possível (objeto/lista mantêm conteúdo apenas indo entre si).
  void changeType(TrJsonPath path, TrJsonNodeType type) {
    final current = path.resolve(_value);
    Object? replacement;
    if (type == TrJsonNodeType.object && current is Map) {
      replacement = current;
    } else if (type == TrJsonNodeType.array && current is List) {
      replacement = current;
    } else {
      replacement = trJsonDefaultFor(type);
    }
    updateValue(path, replacement);
  }

  /// Texto desejado (último texto válido conhecido) — interno ao widget.
  String get desiredValidText => _desiredText;
}
