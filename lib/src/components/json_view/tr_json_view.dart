import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'tr_json_diagnostic.dart';
import 'tr_json_edit.dart';
import 'tr_json_parser.dart';
import 'tr_json_path.dart';
import 'tr_json_view_controller.dart';
import 'tr_json_view_labels.dart';
import 'tr_json_view_style.dart';
import 'tr_json_view_theme.dart';

export 'tr_json_view_controller.dart' show TrJsonViewMode;

/// Editor JSON com vista em árvore e vista de texto.
///
/// Preenche o espaço que lhe é dado — envolva em `SizedBox`/`Expanded`:
///
/// ```dart
/// SizedBox(
///   height: 520,
///   child: TrJsonView(
///     json: '{"nome": "trama"}',
///     onChanged: (value) => debugPrint('$value'),
///   ),
/// )
/// ```
///
/// Passe `controller` **ou** `json` (nunca os dois). Texto inválido nunca
/// lança exceção: os problemas vão para [onErrorsChanged] e a árvore mostra
/// a última versão válida em somente leitura.
class TrJsonView extends StatefulWidget {
  const TrJsonView({
    super.key,
    this.json,
    this.controller,
    this.onChanged,
    this.onTextChanged,
    this.onErrorsChanged,
    this.mode,
    this.readOnly = false,
    this.showToolbar = true,
    this.showStatusBar = true,
    this.enableMoreOptions = true,
    this.showLineNumbers = true,
    this.wordWrap = false,
    this.indent = 2,
    this.initialExpandDepth = 1,
    this.theme,
    this.style,
    this.labels = const TrJsonViewLabels.ptBR(),
    this.toolbarActions,
    this.borderRadius,
    this.semanticsLabel = 'Editor JSON',
  }) : assert(
         json == null || controller == null,
         'Passe apenas um dos dois: json ou controller',
       );

  /// Documento inicial: [String] com o texto JSON ou valor já decodificado.
  final Object? json;

  /// Controlador externo (tem prioridade sobre [json]).
  final TrJsonViewController? controller;

  /// Chamado somente quando o documento está válido, com o valor decodificado.
  final ValueChanged<Object?>? onChanged;

  /// Chamado a cada mudança do texto bruto.
  final ValueChanged<String>? onTextChanged;

  /// Chamado quando o conjunto de diagnósticos muda (vazia = válido).
  final ValueChanged<List<TrJsonDiagnostic>>? onErrorsChanged;

  /// Modo inicial quando não há [controller] (árvore por padrão).
  final TrJsonViewMode? mode;

  final bool readOnly;
  final bool showToolbar;
  final bool showStatusBar;

  /// Mantido para paridade de API: reserva espaço para ações extras da barra.
  final bool enableMoreOptions;

  final bool showLineNumbers;

  /// Preferência de quebra de linha na vista de texto.
  ///
  /// Mantida para paridade de API; o campo de texto multilinha atual quebra
  /// linhas longas independentemente desta flag.
  final bool wordWrap;

  final int indent;
  final int initialExpandDepth;

  /// Tema do editor (sobrepõe a extensão registrada no `ThemeData`).
  final TrJsonViewTheme? theme;

  /// Estilo pontual (prioridade máxima sobre [theme]).
  final TrJsonViewStyle? style;

  final TrJsonViewLabels labels;

  /// Ações extras anexadas ao fim da barra de ferramentas.
  final List<Widget>? toolbarActions;

  final BorderRadiusGeometry? borderRadius;
  final String? semanticsLabel;

  @override
  State<TrJsonView> createState() => _TrJsonViewState();
}

class _TrJsonViewState extends State<TrJsonView> {
  late TrJsonViewController _controller;
  bool _ownsController = false;

  final TextEditingController _textCtrl = TextEditingController();
  final ScrollController _textScroll = ScrollController();
  final ScrollController _gutterScroll = ScrollController();
  final TextEditingController _searchCtrl = TextEditingController();
  final TextEditingController _editCtrl = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  bool _syncingText = false;
  bool _syncingScroll = false;
  TrJsonPath? _editingPath;

  int _lastTextRevision = -1;
  int _lastValueRevision = -1;
  String _lastErrorSignature = '';

  @override
  void initState() {
    super.initState();
    _controller =
        widget.controller ??
        TrJsonViewController(
          json: widget.json,
          mode: widget.mode ?? TrJsonViewMode.tree,
          indent: widget.indent,
          initialExpandDepth: widget.initialExpandDepth,
        );
    _ownsController = widget.controller == null;
    _textCtrl.text = _controller.text;
    _lastTextRevision = _controller.textRevision;
    _lastValueRevision = _controller.isValid ? _controller.valueRevision : -1;
    _lastErrorSignature = _signature(_controller.diagnostics);
    _controller.addListener(_onControllerChanged);
    _textCtrl.addListener(_onTextFieldChanged);
  }

  String _signature(List<TrJsonDiagnostic> diagnostics) =>
      diagnostics.map((d) => '${d.kind}:${d.offset}:${d.message}').join('|');

  void _onTextFieldChanged() {
    if (_syncingText) return;
    final text = _textCtrl.text;
    if (text != _controller.text) {
      _controller.setText(text);
    }
  }

  void _onControllerChanged() {
    // Sincroniza o campo de texto com mudanças externas (formatar, etc.).
    if (_textCtrl.text != _controller.text) {
      _syncingText = true;
      final selection = _textCtrl.selection;
      _textCtrl.text = _controller.text;
      _textCtrl.selection = selection.isValid
          ? TextSelection(
              baseOffset: selection.baseOffset.clamp(
                0,
                _controller.text.length,
              ),
              extentOffset: selection.extentOffset.clamp(
                0,
                _controller.text.length,
              ),
            )
          : TextSelection.collapsed(offset: _controller.text.length);
      _syncingText = false;
    }
    if (_searchCtrl.text != _controller.query) {
      _syncingText = true;
      _searchCtrl.text = _controller.query;
      _syncingText = false;
    }

    if (_controller.textRevision != _lastTextRevision) {
      _lastTextRevision = _controller.textRevision;
      widget.onTextChanged?.call(_controller.text);
    }
    if (_controller.isValid &&
        _controller.valueRevision != _lastValueRevision) {
      _lastValueRevision = _controller.valueRevision;
      widget.onChanged?.call(_controller.value);
    }
    final signature = _signature(_controller.diagnostics);
    if (signature != _lastErrorSignature) {
      _lastErrorSignature = signature;
      widget.onErrorsChanged?.call(
        List<TrJsonDiagnostic>.unmodifiable(_controller.diagnostics),
      );
    }
    if (mounted) setState(() {});
  }

  @override
  void didUpdateWidget(TrJsonView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _controller.removeListener(_onControllerChanged);
      if (_ownsController) _controller.dispose();
      _ownsController = widget.controller == null;
      _controller =
          widget.controller ??
          TrJsonViewController(
            json: widget.json,
            mode: widget.mode ?? TrJsonViewMode.tree,
            indent: widget.indent,
            initialExpandDepth: widget.initialExpandDepth,
          );
      _lastTextRevision = _controller.textRevision;
      _lastValueRevision = _controller.isValid ? _controller.valueRevision : -1;
      _lastErrorSignature = _signature(_controller.diagnostics);
      _controller.addListener(_onControllerChanged);
      _syncingText = true;
      _textCtrl.text = _controller.text;
      _syncingText = false;
    } else if (_ownsController && widget.json != oldWidget.json) {
      final incoming = widget.json is String
          ? widget.json! as String
          : trJsonEncode(widget.json, indent: widget.indent);
      if (incoming != _controller.text &&
          incoming != _controller.desiredValidText) {
        _controller.setJson(widget.json);
      }
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    if (_ownsController) _controller.dispose();
    _textCtrl.dispose();
    _textScroll.dispose();
    _gutterScroll.dispose();
    _searchCtrl.dispose();
    _editCtrl.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  // --- Ações ---------------------------------------------------------------

  void _commitEdit(TrJsonPath path, Object? currentValue) {
    final raw = _editCtrl.text;
    final node = _editingPath == null ? currentValue : currentValue;
    Object? newValue;
    if (node is String) {
      newValue = raw;
    } else {
      final result = trParseJson(raw.isEmpty ? 'null' : raw);
      if (!result.isValid) return;
      newValue = result.value;
    }
    setState(() => _editingPath = null);
    _controller.updateValue(path, newValue);
  }

  void _startEdit(TrJsonPath path, Object? value) {
    _editCtrl.text = value is String ? value : trJsonEncode(value, indent: 0);
    setState(() => _editingPath = path);
  }

  // --- Build ---------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme ?? TrJsonViewTheme.of(context);
    final style = widget.style ?? theme.style;
    final labels = widget.labels;
    final radius = widget.borderRadius ?? style.radius;

    return Semantics(
      container: true,
      label: widget.semanticsLabel,
      child: CallbackShortcuts(
        bindings: <ShortcutActivator, VoidCallback>{
          const SingleActivator(LogicalKeyboardKey.keyF, control: true): () {
            _controller.openSearch();
            _searchFocus.requestFocus();
          },
          const SingleActivator(LogicalKeyboardKey.keyF, meta: true): () {
            _controller.openSearch();
            _searchFocus.requestFocus();
          },
          const SingleActivator(LogicalKeyboardKey.escape):
              _controller.closeSearch,
          const SingleActivator(LogicalKeyboardKey.f3): _controller.nextMatch,
          const SingleActivator(LogicalKeyboardKey.f3, shift: true):
              _controller.previousMatch,
        },
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: style.backgroundColor,
            borderRadius: radius,
            border: Border.all(
              color: style.borderColor,
              width: style.borderWidth,
            ),
          ),
          child: Column(
            children: <Widget>[
              if (widget.showToolbar) _buildToolbar(style, labels),
              if (_controller.isSearchOpen) _buildSearchBar(style, labels),
              Expanded(child: _buildBody(style, labels)),
              if (widget.showStatusBar) _buildStatusBar(style, labels),
            ],
          ),
        ),
      ),
    );
  }

  Widget _toolbarButton({
    required String tooltip,
    required IconData icon,
    required TrJsonViewStyle style,
    VoidCallback? onPressed,
    bool selected = false,
  }) {
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        selected: selected,
        child: IconButton(
          icon: Icon(icon, size: 18),
          color: selected ? style.accentColor : style.mutedTextColor,
          hoverColor: style.hoverColor,
          constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
          padding: EdgeInsets.zero,
          onPressed: onPressed,
        ),
      ),
    );
  }

  Widget _buildToolbar(TrJsonViewStyle style, TrJsonViewLabels labels) {
    final mode = _controller.mode;
    final editable = !widget.readOnly;
    return Container(
      decoration: BoxDecoration(
        color: style.toolbarColor,
        border: Border(
          bottom: BorderSide(
            color: style.borderColor,
            width: style.borderWidth,
          ),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: <Widget>[
            const SizedBox(width: 6),
            _toolbarButton(
              tooltip: labels.treeView,
              icon: Icons.account_tree_outlined,
              style: style,
              selected: mode == TrJsonViewMode.tree,
              onPressed: () => _controller.setMode(TrJsonViewMode.tree),
            ),
            _toolbarButton(
              tooltip: labels.textView,
              icon: Icons.code,
              style: style,
              selected: mode == TrJsonViewMode.text,
              onPressed: () => _controller.setMode(TrJsonViewMode.text),
            ),
            _verticalDivider(style),
            _toolbarButton(
              tooltip: labels.format,
              icon: Icons.format_align_left,
              style: style,
              onPressed: editable && _controller.isValid
                  ? _controller.format
                  : null,
            ),
            _toolbarButton(
              tooltip: labels.minify,
              icon: Icons.compress,
              style: style,
              onPressed: editable && _controller.isValid
                  ? _controller.minify
                  : null,
            ),
            _toolbarButton(
              tooltip: labels.sortKeys,
              icon: Icons.sort_by_alpha,
              style: style,
              onPressed: editable && _controller.isValid
                  ? _controller.sortKeys
                  : null,
            ),
            _verticalDivider(style),
            _toolbarButton(
              tooltip: labels.expandAll,
              icon: Icons.unfold_more,
              style: style,
              onPressed: mode == TrJsonViewMode.tree
                  ? _controller.expandAll
                  : null,
            ),
            _toolbarButton(
              tooltip: labels.collapseAll,
              icon: Icons.unfold_less,
              style: style,
              onPressed: mode == TrJsonViewMode.tree
                  ? _controller.collapseAll
                  : null,
            ),
            _verticalDivider(style),
            _toolbarButton(
              tooltip: labels.undo,
              icon: Icons.undo,
              style: style,
              onPressed: editable && _controller.canUndo
                  ? _controller.undo
                  : null,
            ),
            _toolbarButton(
              tooltip: labels.redo,
              icon: Icons.redo,
              style: style,
              onPressed: editable && _controller.canRedo
                  ? _controller.redo
                  : null,
            ),
            _toolbarButton(
              tooltip: labels.searchHint,
              icon: Icons.search,
              style: style,
              selected: _controller.isSearchOpen,
              onPressed: () {
                _controller.openSearch();
                _searchFocus.requestFocus();
              },
            ),
            if (widget.toolbarActions != null) ...widget.toolbarActions!,
            const SizedBox(width: 6),
          ],
        ),
      ),
    );
  }

  Widget _verticalDivider(TrJsonViewStyle style) {
    return Container(
      width: 1,
      height: 22,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      color: style.borderColor,
    );
  }

  Widget _buildSearchBar(TrJsonViewStyle style, TrJsonViewLabels labels) {
    final count = _controller.matchCount;
    final label = count == 0
        ? '0/0'
        : '${_controller.currentMatchIndex + 1}/$count';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: style.surfaceColor,
        border: Border(
          bottom: BorderSide(
            color: style.borderColor,
            width: style.borderWidth,
          ),
        ),
      ),
      child: Row(
        children: <Widget>[
          const Icon(Icons.search, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: SizedBox(
              height: 34,
              child: TextField(
                controller: _searchCtrl,
                focusNode: _searchFocus,
                style: style.baseTextStyle,
                decoration: InputDecoration(
                  hintText: labels.searchHint,
                  isDense: true,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 8,
                  ),
                ),
                onChanged: _controller.setQuery,
                onSubmitted: (_) => _controller.nextMatch(),
              ),
            ),
          ),
          Text(label, style: style.statusTextStyle),
          const SizedBox(width: 4),
          _toolbarButton(
            tooltip: labels.previousMatch,
            icon: Icons.keyboard_arrow_up,
            style: style,
            onPressed: count > 0 ? _controller.previousMatch : null,
          ),
          _toolbarButton(
            tooltip: labels.nextMatch,
            icon: Icons.keyboard_arrow_down,
            style: style,
            onPressed: count > 0 ? _controller.nextMatch : null,
          ),
          _toolbarButton(
            tooltip: labels.closeSearch,
            icon: Icons.close,
            style: style,
            onPressed: _controller.closeSearch,
          ),
        ],
      ),
    );
  }

  Widget _buildBody(TrJsonViewStyle style, TrJsonViewLabels labels) {
    if (_controller.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            labels.emptyDocument,
            textAlign: TextAlign.center,
            style: style.mutedTextColor == style.textColor
                ? style.baseTextStyle
                : style.baseTextStyle.copyWith(color: style.mutedTextColor),
          ),
        ),
      );
    }
    if (_controller.mode == TrJsonViewMode.text) {
      return _buildTextView(style, labels);
    }
    return _buildTreeView(style, labels);
  }

  // --- Vista em árvore ------------------------------------------------------

  List<_Node> _flatten(Object? value) {
    final nodes = <_Node>[];
    void visit(
      TrJsonPath path,
      String? keyLabel,
      Object? nodeValue,
      int depth,
    ) {
      nodes.add(
        _Node(path: path, keyLabel: keyLabel, value: nodeValue, depth: depth),
      );
      final expanded = _controller.isExpanded(path);
      if (!expanded) return;
      if (nodeValue is Map) {
        nodeValue.forEach((key, childValue) {
          visit(path.child('$key'), '$key', childValue, depth + 1);
        });
      } else if (nodeValue is List) {
        for (var i = 0; i < nodeValue.length; i++) {
          visit(path.child(i), '$i', nodeValue[i], depth + 1);
        }
      }
    }

    visit(TrJsonPath.root, null, value, 0);
    return nodes;
  }

  Widget _buildTreeView(TrJsonViewStyle style, TrJsonViewLabels labels) {
    final value = _controller.value;
    final showBanner = !_controller.isValid && value != null;
    return Column(
      children: <Widget>[
        if (showBanner)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            color: style.matchColor,
            child: Row(
              children: <Widget>[
                Icon(
                  Icons.warning_amber_outlined,
                  size: 16,
                  color: style.errorColor,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    labels.lastValidDocument,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: style.statusTextStyle.copyWith(
                      color: style.textColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (value == null) {
                return Center(
                  child: Text(labels.emptyDocument, style: style.baseTextStyle),
                );
              }
              final nodes = _flatten(value);
              return ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 6),
                itemCount: nodes.length,
                itemBuilder: (context, index) =>
                    _buildNodeRow(nodes[index], style, labels),
              );
            },
          ),
        ),
      ],
    );
  }

  bool _matchesSearch(_Node node) {
    final query = _controller.query.trim().toLowerCase();
    if (query.isEmpty) return false;
    final key = node.keyLabel ?? '';
    final preview = _previewText(node.value);
    return key.toLowerCase().contains(query) ||
        preview.toLowerCase().contains(query);
  }

  String _previewText(Object? value) {
    if (value is Map) return '${trJsonNodeTypeLabel(value)} ${value.length}';
    if (value is List) return '${trJsonNodeTypeLabel(value)} ${value.length}';
    if (value is String) return value;
    return '$value';
  }

  TextStyle _styleForValue(Object? value, TrJsonViewStyle style) {
    return switch (trJsonNodeTypeOf(value)) {
      TrJsonNodeType.string => style.stringTextStyle,
      TrJsonNodeType.number => style.numberTextStyle,
      TrJsonNodeType.boolean => style.booleanTextStyle,
      TrJsonNodeType.nullValue => style.nullTextStyle,
      _ => style.bracketTextStyle,
    };
  }

  Widget _buildNodeRow(
    _Node node,
    TrJsonViewStyle style,
    TrJsonViewLabels labels,
  ) {
    final value = node.value;
    final path = node.path;
    final isContainer = value is Map || value is List;
    final expanded = _controller.isExpanded(path);
    final selected = _controller.selectedPath == path;
    final editing = _editingPath == path;
    final keyText = node.keyLabel == null
        ? '\$'
        : (path.lastSegment is int
              ? '[${node.keyLabel}]'
              : '"${node.keyLabel}"');

    final background = selected
        ? style.selectedColor
        : (_matchesSearch(node) ? style.matchColor : Colors.transparent);

    final preview = value is Map
        ? '${trJsonNodeTypeLabel(value)} • ${value.length} ${value.length == 1 ? 'item' : 'itens'}'
        : value is List
        ? '${trJsonNodeTypeLabel(value)} • ${value.length} ${value.length == 1 ? 'item' : 'itens'}'
        : value is String
        ? '"$value"'
        : '$value';

    return Semantics(
      button: true,
      label: '${node.keyLabel ?? 'raiz'}: $preview',
      selected: selected,
      child: InkWell(
        onTap: () => _controller.selectPath(path),
        onDoubleTap: (!widget.readOnly && !editing)
            ? () => _startEdit(path, value)
            : null,
        hoverColor: style.hoverColor,
        child: Container(
          height: style.rowHeight,
          color: background,
          padding: EdgeInsets.only(
            left: 6 + node.depth * style.indentWidth,
            right: 4,
          ),
          child: Row(
            children: <Widget>[
              if (isContainer)
                IconButton(
                  icon: Icon(
                    expanded ? Icons.expand_more : Icons.chevron_right,
                    size: 18,
                    color: style.mutedTextColor,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 28,
                    minHeight: 28,
                  ),
                  padding: EdgeInsets.zero,
                  tooltip: expanded ? labels.collapseAll : labels.expandAll,
                  onPressed: () => _controller.toggleExpanded(path),
                )
              else
                const SizedBox(width: 28),
              Flexible(
                child: editing
                    ? SizedBox(
                        height: style.rowHeight - 4,
                        child: TextField(
                          controller: _editCtrl,
                          autofocus: true,
                          style: style.baseTextStyle,
                          decoration: const InputDecoration(
                            isDense: true,
                            border: OutlineInputBorder(),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                          ),
                          onSubmitted: (_) => _commitEdit(path, value),
                        ),
                      )
                    : RichText(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        text: TextSpan(
                          children: <InlineSpan>[
                            TextSpan(
                              text: node.keyLabel == null
                                  ? '\$ '
                                  : '$keyText: ',
                              style: node.keyLabel == null
                                  ? style.bracketTextStyle
                                  : style.keyTextStyle,
                            ),
                            TextSpan(
                              text: preview,
                              style: isContainer
                                  ? style.bracketTextStyle
                                  : _styleForValue(value, style),
                            ),
                          ],
                        ),
                      ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: style.surfaceColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  trJsonNodeTypeLabel(value),
                  style: style.statusTextStyle.copyWith(fontSize: 10),
                ),
              ),
              if (!widget.readOnly && !editing) ...<Widget>[
                if (isContainer)
                  _nodeAction(
                    tooltip: labels.addChild,
                    icon: Icons.add,
                    style: style,
                    onPressed: () => _controller.addChild(path),
                  ),
                if (!isContainer)
                  _nodeAction(
                    tooltip: labels.editValue,
                    icon: Icons.edit_outlined,
                    style: style,
                    onPressed: () => _startEdit(path, value),
                  ),
                _nodeAction(
                  tooltip: labels.duplicate,
                  icon: Icons.copy_outlined,
                  style: style,
                  onPressed: path.isRoot
                      ? null
                      : () => _controller.duplicate(path),
                ),
                _nodeAction(
                  tooltip: labels.copyValue,
                  icon: Icons.content_copy,
                  style: style,
                  onPressed: () {
                    Clipboard.setData(
                      ClipboardData(
                        text: trJsonEncode(value, indent: widget.indent),
                      ),
                    );
                  },
                ),
                _nodeAction(
                  tooltip: labels.remove,
                  icon: Icons.delete_outline,
                  style: style,
                  onPressed: path.isRoot
                      ? null
                      : () => _controller.removeAt(path),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _nodeAction({
    required String tooltip,
    required IconData icon,
    required TrJsonViewStyle style,
    VoidCallback? onPressed,
  }) {
    return Tooltip(
      message: tooltip,
      child: IconButton(
        icon: Icon(icon, size: 16),
        color: style.mutedTextColor,
        constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
        padding: EdgeInsets.zero,
        onPressed: onPressed,
      ),
    );
  }

  // --- Vista de texto --------------------------------------------------------

  Widget _buildTextView(TrJsonViewStyle style, TrJsonViewLabels labels) {
    final text = _controller.text;
    final lines = text.split('\n').length;
    final errorLines = _controller.diagnostics.map((d) => d.line).toSet();
    final lineHeight = style.fontSize * 1.45;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (widget.showLineNumbers)
          Container(
            width: 52,
            decoration: BoxDecoration(
              color: style.surfaceColor,
              border: Border(
                right: BorderSide(
                  color: style.borderColor,
                  width: style.borderWidth,
                ),
              ),
            ),
            child: NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                _syncScroll(
                  _gutterScroll,
                  _textScroll,
                  notification.metrics.pixels,
                );
                return false;
              },
              child: ListView.builder(
                controller: _gutterScroll,
                padding: const EdgeInsets.symmetric(vertical: 10),
                itemCount: lines,
                itemExtent: lineHeight,
                itemBuilder: (context, index) {
                  final lineNumber = index + 1;
                  final hasError = errorLines.contains(lineNumber);
                  final selected =
                      _controller.selectedDiagnostic?.line == lineNumber;
                  return Container(
                    height: lineHeight,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 8),
                    color: selected ? style.matchColor : Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: <Widget>[
                        if (hasError)
                          Icon(Icons.error, size: 10, color: style.errorColor),
                        const SizedBox(width: 2),
                        Flexible(
                          child: Text(
                            '$lineNumber',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: style.baseTextStyle.copyWith(
                              color: hasError
                                  ? style.errorColor
                                  : style.mutedTextColor,
                              fontWeight: hasError
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        Expanded(
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              _syncScroll(
                _textScroll,
                _gutterScroll,
                notification.metrics.pixels,
              );
              return false;
            },
            child: TextField(
              controller: _textCtrl,
              scrollController: _textScroll,
              readOnly: widget.readOnly,
              expands: true,
              maxLines: null,
              minLines: null,
              keyboardType: TextInputType.multiline,
              textAlignVertical: TextAlignVertical.top,
              style: style.baseTextStyle.copyWith(height: 1.45),
              cursorColor: style.accentColor,
              decoration: InputDecoration(
                border: InputBorder.none,
                filled: false,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                hintText: _controller.isEmpty ? '{}' : null,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _syncScroll(ScrollController from, ScrollController to, double pixels) {
    if (_syncingScroll || !to.hasClients || !from.hasClients) return;
    final current = to.position.pixels;
    if ((current - pixels).abs() < 0.5) return;
    _syncingScroll = true;
    try {
      to.jumpTo(
        pixels.clamp(to.position.minScrollExtent, to.position.maxScrollExtent),
      );
    } catch (_) {
      // Gutter/texto ainda montando — sincroniza no próximo frame.
    } finally {
      _syncingScroll = false;
    }
  }

  // --- Status ----------------------------------------------------------------

  Widget _buildStatusBar(TrJsonViewStyle style, TrJsonViewLabels labels) {
    final diagnostics = _controller.diagnostics;
    final valid = _controller.isValid;
    final first = diagnostics.isEmpty ? null : diagnostics.first;
    final message = valid
        ? '${labels.valid} • ${trJsonCountNodes(_controller.value)} nós'
        : first == null
        ? labels.invalid
        : '${labels.invalid} — Linha ${first.line}, coluna ${first.column}: ${first.message}'
              '${diagnostics.length > 1 ? ' (+${diagnostics.length - 1})' : ''}';

    return Container(
      decoration: BoxDecoration(
        color: style.toolbarColor,
        border: Border(
          top: BorderSide(color: style.borderColor, width: style.borderWidth),
        ),
      ),
      child: InkWell(
        onTap: diagnostics.isEmpty ? null : () => _controller.goToDiagnostic(0),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          child: Row(
            children: <Widget>[
              Icon(
                valid ? Icons.check_circle_outline : Icons.error_outline,
                size: 16,
                color: valid ? style.stringColor : style.errorColor,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style.statusTextStyle.copyWith(
                    color: valid ? style.textColor : style.errorColor,
                  ),
                ),
              ),
              if (!valid && diagnostics.isNotEmpty)
                Icon(Icons.open_in_new, size: 14, color: style.mutedTextColor),
            ],
          ),
        ),
      ),
    );
  }
}

class _Node {
  const _Node({
    required this.path,
    required this.keyLabel,
    required this.value,
    required this.depth,
  });

  final TrJsonPath path;
  final String? keyLabel;
  final Object? value;
  final int depth;
}
