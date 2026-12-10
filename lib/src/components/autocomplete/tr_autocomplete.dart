import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/src/components/autocomplete/tr_autocomplete_controller.dart';
import 'package:trama_ui/src/components/autocomplete/tr_autocomplete_style.dart';
import 'package:trama_ui/src/components/popover/popover.dart';
import 'package:trama_ui/src/components/text_field/tr_text_field.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Assinatura para filtrar sugestões de autocompletar com base em [query].
typedef TrAutocompleteFilter = List<String> Function(
  String query,
  List<String> options,
);

/// Campo de texto com sugestões filtradas em tempo real renderizadas em um
/// [TrPopover] ancorado, com suporte a navegação por teclado (`ArrowDown`, `ArrowUp`,
/// `Enter`, `Escape`), seleção por ponteiro e estados vazios localizados via
/// [TrLocalizations].
class TrAutocomplete extends StatefulWidget {
  /// Cria um [TrAutocomplete].
  const TrAutocomplete({
    required this.options,
    this.filter,
    this.controller,
    this.focusNode,
    this.onSelected,
    this.onChanged,
    this.label,
    this.description,
    this.error,
    this.hint,
    this.emptyText,
    this.enabled = true,
    this.clearable = false,
    this.openOnFocus = false,
    this.style,
    this.semanticsLabel,
    super.key,
  });

  /// Lista completa de sugestões candidatas.
  final List<String> options;

  /// Função de filtro personalizada opcional. O padrão é correspondência de
  /// prefixo sem diferenciação de maiúsculas e minúsculas.
  final TrAutocompleteFilter? filter;

  /// Controlador externo opcional. Se omitido, um controlador interno é usado.
  final TrAutocompleteController? controller;

  /// [FocusNode] externo opcional. Se omitido, um nó interno é usado.
  final FocusNode? focusNode;

  /// Chamado quando o usuário seleciona uma sugestão por clique ou pela tecla `Enter`.
  final ValueChanged<String>? onSelected;

  /// Chamado quando o texto bruto é alterado.
  final ValueChanged<String>? onChanged;

  /// Rótulo opcional renderizado acima do campo via [TrLabel].
  final Widget? label;

  /// Descrição auxiliar opcional renderizada abaixo do campo via [TrLabel].
  final Widget? description;

  /// Widget opcional de erro de validação renderizado abaixo do campo via [TrLabel].
  final Widget? error;

  /// Texto de placeholder opcional exibido quando o campo está vazio.
  final String? hint;

  /// Mensagem opcional exibida quando nenhuma sugestão corresponde. O padrão é
  /// [TrLocalizations.emptySearchResults].
  final String? emptyText;

  /// Se este componente de autocompletar é interativo.
  final bool enabled;

  /// Se um botão de limpar é exibido quando o campo não está vazio.
  final bool clearable;

  /// Se focar o campo abre imediatamente o popover de sugestões mesmo
  /// quando a consulta está vazia.
  final bool openOnFocus;

  /// Sobrescrita opcional de estilo visual. O padrão é [TrAutocompleteStyle.inherit].
  final TrAutocompleteStyle? style;

  /// Rótulo acessível opcional para o campo de entrada.
  final String? semanticsLabel;

  @override
  State<TrAutocomplete> createState() => _TrAutocompleteState();
}

class _TrAutocompleteState extends State<TrAutocomplete> {
  final TrPopoverController _popoverController = TrPopoverController();
  final ValueNotifier<String> _queryNotifier = ValueNotifier<String>('');
  final ValueNotifier<int> _highlightedIndexNotifier = ValueNotifier<int>(-1);
  TrAutocompleteController? _internalController;
  FocusNode? _internalFocusNode;

  TrAutocompleteController get _effectiveController =>
      widget.controller ?? _internalController!;

  FocusNode get _effectiveFocusNode => widget.focusNode ?? _internalFocusNode!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TrAutocompleteController();
    }
    if (widget.focusNode == null) {
      _internalFocusNode = FocusNode();
    }
    _queryNotifier.value = _effectiveController.text;
    _effectiveFocusNode.addListener(_onFocusChanged);
  }

  @override
  void didUpdateWidget(covariant TrAutocomplete oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      } else {
        _internalController = TrAutocompleteController();
      }
      _queryNotifier.value = _effectiveController.text;
    }
    if (widget.focusNode != oldWidget.focusNode) {
      final previousNode = oldWidget.focusNode ?? _internalFocusNode;
      previousNode?.removeListener(_onFocusChanged);
      if (widget.focusNode != null) {
        _internalFocusNode?.dispose();
        _internalFocusNode = null;
      } else {
        _internalFocusNode = FocusNode();
      }
      _effectiveFocusNode.addListener(_onFocusChanged);
    }
  }

  @override
  void dispose() {
    _effectiveFocusNode.removeListener(_onFocusChanged);
    _internalController?.dispose();
    _internalController = null;
    _internalFocusNode?.dispose();
    _internalFocusNode = null;
    _popoverController.dispose();
    _queryNotifier.dispose();
    _highlightedIndexNotifier.dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    if (!widget.enabled) return;
    if (_effectiveFocusNode.hasFocus) {
      if (widget.openOnFocus || _effectiveController.text.isNotEmpty) {
        _queryNotifier.value = _effectiveController.text;
        _popoverController.show();
      }
    }
  }

  List<String> _filteredOptions(String query) {
    if (widget.filter != null) {
      return widget.filter!(query, widget.options);
    }
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return widget.options;
    }
    return widget.options
        .where((option) => option.toLowerCase().startsWith(normalized))
        .toList(growable: false);
  }

  void _handleTextChanged(String value) {
    _queryNotifier.value = value;
    _highlightedIndexNotifier.value = -1;
    widget.onChanged?.call(value);

    if (!widget.enabled) return;
    if (value.isNotEmpty || widget.openOnFocus) {
      _popoverController.show();
    } else {
      _popoverController.hide();
    }
  }

  void _selectSuggestion(String suggestion) {
    _effectiveController.selectSuggestion(suggestion);
    _queryNotifier.value = suggestion;
    _highlightedIndexNotifier.value = -1;
    _popoverController.hide();
    widget.onSelected?.call(suggestion);
    widget.onChanged?.call(suggestion);
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (!widget.enabled) return KeyEventResult.ignored;
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }

    final key = event.logicalKey;
    final filtered = _filteredOptions(_queryNotifier.value);

    if (key == LogicalKeyboardKey.escape) {
      if (_popoverController.isShowing) {
        _popoverController.hide();
        _highlightedIndexNotifier.value = -1;
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    if (key == LogicalKeyboardKey.arrowDown) {
      if (!_popoverController.isShowing) {
        _popoverController.show();
      }
      if (filtered.isNotEmpty) {
        final current = _highlightedIndexNotifier.value;
        _highlightedIndexNotifier.value = current < 0
            ? 0
            : (current + 1) % filtered.length;
      }
      return KeyEventResult.handled;
    }

    if (key == LogicalKeyboardKey.arrowUp) {
      if (_popoverController.isShowing && filtered.isNotEmpty) {
        final current = _highlightedIndexNotifier.value;
        _highlightedIndexNotifier.value = current <= 0
            ? filtered.length - 1
            : current - 1;
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }

    if (key == LogicalKeyboardKey.enter) {
      if (_popoverController.isShowing && filtered.isNotEmpty) {
        final index = _highlightedIndexNotifier.value;
        if (index >= 0 && index < filtered.length) {
          _selectSuggestion(filtered[index]);
          return KeyEventResult.handled;
        }
      }
      return KeyEventResult.ignored;
    }

    return KeyEventResult.ignored;
  }

  Widget _buildPopoverContent(
    BuildContext context,
    TrAutocompleteStyle style,
    TrLocalizations l10n,
  ) {
    return Material(
      color: Colors.transparent,
      child: ValueListenableBuilder<String>(
        valueListenable: _queryNotifier,
        builder: (context, query, _) {
          final filtered = _filteredOptions(query);
          if (filtered.isEmpty) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              child: Text(
                widget.emptyText ?? l10n.emptySearchResults,
                style: style.emptyTextStyle,
                textAlign: TextAlign.center,
              ),
            );
          }

          return ValueListenableBuilder<int>(
            valueListenable: _highlightedIndexNotifier,
            builder: (context, highlightedIndex, _) {
              return ConstrainedBox(
                constraints: BoxConstraints(maxHeight: style.popoverMaxHeight),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      for (var i = 0; i < filtered.length; i++)
                        Semantics(
                          button: true,
                          selected: i == highlightedIndex,
                          label: filtered[i],
                          child: InkWell(
                            onTap: () => _selectSuggestion(filtered[i]),
                            child: Container(
                              padding: style.optionPadding,
                              color: i == highlightedIndex
                                  ? style.highlightedOptionBackgroundColor
                                  : style.optionBackgroundColor,
                              child: Text(
                                filtered[i],
                                style: i == highlightedIndex
                                    ? style.highlightedOptionTextStyle
                                    : style.optionTextStyle,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrAutocompleteStyle.inherit(theme);

    return TrPopover(
      controller: _popoverController,
      style: effectiveStyle.popoverStyle,
      autofocus: false,
      popoverBuilder: (overlayContext, _) {
        final overlayTheme = TrTheme.of(overlayContext);
        final overlayL10n = TrLocalizations.of(overlayContext);
        final overlayStyle =
            widget.style ?? TrAutocompleteStyle.inherit(overlayTheme);
        return _buildPopoverContent(overlayContext, overlayStyle, overlayL10n);
      },
      child: Focus(
        skipTraversal: true,
        onKeyEvent: _handleKeyEvent,
        child: TrTextField(
          controller: _effectiveController,
          focusNode: _effectiveFocusNode,
          label: widget.label,
          description: widget.description,
          error: widget.error,
          hint: widget.hint,
          enabled: widget.enabled,
          clearable: widget.clearable,
          style: effectiveStyle.textFieldStyle,
          semanticsLabel: widget.semanticsLabel,
          onChanged: _handleTextChanged,
        ),
      ),
    );
  }
}
