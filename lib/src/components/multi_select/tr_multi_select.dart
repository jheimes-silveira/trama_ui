import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/label/tr_label.dart';
import 'package:trama_ui/src/components/multi_select/tr_multi_select_controller.dart';
import 'package:trama_ui/src/components/multi_select/tr_multi_select_style.dart';
import 'package:trama_ui/src/components/popover/popover.dart';
import 'package:trama_ui/src/components/select/tr_select.dart';
import 'package:trama_ui/src/components/text_field/tr_text_field.dart';
import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Componente dropdown de seleção múltipla que exibe chips removíveis para os
/// valores selecionados, com suporte a filtragem por busca, cabeçalhos agrupados
/// de [TrSelectSection], limites `min`/`max`, estados vazios localizados via
/// [TrLocalizations] e sobreposição ancorada via [TrPopover].
class TrMultiSelect<T> extends StatefulWidget {
  /// Cria um [TrMultiSelect].
  const TrMultiSelect({
    this.options = const <Never>[],
    this.sections = const <Never>[],
    this.controller,
    this.initialValue,
    this.onChanged,
    this.min = 0,
    this.max,
    this.searchable = false,
    this.searchPlaceholder,
    this.emptyText,
    this.placeholder,
    this.clearable = false,
    this.label,
    this.description,
    this.error,
    this.enabled = true,
    this.style,
    this.semanticsLabel,
    this.format,
    super.key,
  }) : assert(
         controller == null || initialValue == null,
         'Cannot provide both a controller and an initialValue to TrMultiSelect.',
       ),
       assert(min >= 0, 'min must be >= 0'),
       assert(max == null || max >= min, 'max must be >= min');

  /// Cria um [TrMultiSelect] pesquisável com filtragem habilitada por padrão.
  const TrMultiSelect.search({
    this.options = const <Never>[],
    this.sections = const <Never>[],
    this.controller,
    this.initialValue,
    this.onChanged,
    this.min = 0,
    this.max,
    this.searchPlaceholder,
    this.emptyText,
    this.placeholder,
    this.clearable = false,
    this.label,
    this.description,
    this.error,
    this.enabled = true,
    this.style,
    this.semanticsLabel,
    this.format,
    super.key,
  }) : searchable = true,
       assert(
         controller == null || initialValue == null,
         'Cannot provide both a controller and an initialValue to TrMultiSelect.',
       ),
       assert(min >= 0, 'min must be >= 0'),
       assert(max == null || max >= min, 'max must be >= min');

  /// Lista não agrupada de opções selecionáveis.
  final List<TrSelectOption<T>> options;

  /// Seções agrupadas de opções selecionáveis com cabeçalhos.
  final List<TrSelectSection<T>> sections;

  /// Controlador externo opcional. Se omitido, um controlador interno é utilizado.
  final TrMultiSelectController<T>? controller;

  /// Valores iniciais selecionados opcionais quando [controller] é omitido.
  final Set<T>? initialValue;

  /// Chamado quando o conjunto de valores selecionados muda.
  final ValueChanged<Set<T>>? onChanged;

  /// Número mínimo de itens selecionados permitido ao usar um controlador interno.
  final int min;

  /// Número máximo opcional de itens selecionados permitido ao usar um
  /// controlador interno.
  final int? max;

  /// Indica se um campo de busca é exibido no topo do popover.
  final bool searchable;

  /// Placeholder opcional para o campo de busca. O padrão é
  /// [TrLocalizations.searchPlaceholder].
  final String? searchPlaceholder;

  /// Mensagem opcional exibida quando a busca não retorna resultados. O padrão é
  /// [TrLocalizations.emptySearchResults].
  final String? emptyText;

  /// Placeholder opcional exibido quando nada está selecionado. O padrão é
  /// [TrLocalizations.selectPlaceholder].
  final String? placeholder;

  /// Indica se um botão para limpar tudo é exibido quando há itens selecionados.
  final bool clearable;

  /// Rótulo opcional renderizado acima do campo via [TrLabel].
  final Widget? label;

  /// Descrição auxiliar opcional renderizada abaixo do campo via [TrLabel].
  final Widget? description;

  /// Widget de erro de validação opcional renderizado abaixo do campo via [TrLabel].
  final Widget? error;

  /// Indica se este seletor múltiplo é interativo.
  final bool enabled;

  /// Sobrescrita opcional de estilo visual. O padrão é [TrMultiSelectStyle.inherit].
  final TrMultiSelectStyle? style;

  /// Rótulo de acessibilidade opcional para o gatilho.
  final String? semanticsLabel;

  /// Formatador opcional para exibir um valor selecionado quando nenhum rótulo
  /// de opção correspondente é encontrado.
  final String Function(T value)? format;

  @override
  State<TrMultiSelect<T>> createState() => _TrMultiSelectState<T>();
}

class _TrMultiSelectState<T> extends State<TrMultiSelect<T>> {
  final TrPopoverController _popoverController = TrPopoverController();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final ValueNotifier<String> _searchQueryNotifier = ValueNotifier<String>('');
  TrMultiSelectController<T>? _internalController;

  TrMultiSelectController<T> get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TrMultiSelectController<T>(
        value: widget.initialValue,
        min: widget.min,
        max: widget.max,
      );
    }
    _effectiveController.addListener(_onValueChanged);
    _popoverController.addListener(_onPopoverChanged);
  }

  @override
  void didUpdateWidget(covariant TrMultiSelect<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_onValueChanged);

      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      } else {
        _internalController = TrMultiSelectController<T>(
          value: widget.initialValue,
          min: widget.min,
          max: widget.max,
        );
      }
      _effectiveController.addListener(_onValueChanged);
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onValueChanged);
    _popoverController.removeListener(_onPopoverChanged);
    _internalController?.dispose();
    _internalController = null;
    _popoverController.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
    _searchQueryNotifier.dispose();
    super.dispose();
  }

  void _onValueChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _onPopoverChanged() {
    if (!_popoverController.isShowing) {
      _searchController.clear();
      _searchQueryNotifier.value = '';
    }
    if (mounted) {
      setState(() {});
    }
  }

  void _togglePopover() {
    if (!widget.enabled) return;
    if (_popoverController.isShowing) {
      _popoverController.hide();
    } else {
      _searchController.clear();
      _searchQueryNotifier.value = '';
      _popoverController.show();
    }
  }

  void _handleToggleOption(TrSelectOption<T> option) {
    if (!option.enabled || !widget.enabled) return;
    final before = _effectiveController.value;
    _effectiveController.toggle(option.value);
    if (_effectiveController.value != before) {
      widget.onChanged?.call(_effectiveController.value);
    }
  }

  void _handleRemoveChip(T item) {
    if (!widget.enabled) return;
    final before = _effectiveController.value;
    _effectiveController.remove(item);
    if (_effectiveController.value != before) {
      widget.onChanged?.call(_effectiveController.value);
    }
  }

  void _handleClear() {
    if (!widget.enabled) return;
    final before = _effectiveController.value;
    _effectiveController.clear();
    if (_effectiveController.value != before) {
      widget.onChanged?.call(_effectiveController.value);
    }
  }

  String _resolveLabel(T value) {
    for (final option in widget.options) {
      if (option.value == value) return option.label;
    }
    for (final section in widget.sections) {
      for (final option in section.options) {
        if (option.value == value) return option.label;
      }
    }
    return widget.format?.call(value) ?? value.toString();
  }

  List<TrSelectOption<T>> _filterOptions(
    List<TrSelectOption<T>> options,
    String query,
  ) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return options;
    return options
        .where((o) => o.label.toLowerCase().contains(normalized))
        .toList(growable: false);
  }

  List<TrSelectSection<T>> _filterSections(
    List<TrSelectSection<T>> sections,
    String query,
  ) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return sections;
    final result = <TrSelectSection<T>>[];
    for (final section in sections) {
      final matching = section.options
          .where((o) => o.label.toLowerCase().contains(normalized))
          .toList(growable: false);
      if (matching.isNotEmpty) {
        result.add(TrSelectSection<T>(label: section.label, options: matching));
      }
    }
    return result;
  }

  Widget _buildChip(T value, TrMultiSelectStyle style) {
    final label = _resolveLabel(value);
    final canRemove =
        widget.enabled &&
        _effectiveController.value.length > _effectiveController.min;

    return Container(
      padding: style.chipPadding,
      decoration: BoxDecoration(
        color: style.chipBackgroundColor,
        borderRadius: style.chipBorderRadius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(label, style: style.chipTextStyle),
          if (canRemove) ...<Widget>[
            const SizedBox(width: 4),
            Tooltip(
              message: 'Remover $label',
              child: Semantics(
                container: true,
                button: true,
                label: 'Remover $label',
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _handleRemoveChip(value),
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: TrIcon(
                      TrIcons.close,
                      size: 14,
                      color: style.chipDeleteIconColor,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildOptionTile(
    BuildContext context,
    TrSelectOption<T> option,
    TrMultiSelectStyle style,
    Set<T> selectedValues,
  ) {
    final isSelected = selectedValues.contains(option.value);
    final isBlockedByMax = !isSelected && _effectiveController.isFull;
    final isEnabled = option.enabled && !isBlockedByMax;

    return Semantics(
      button: true,
      selected: isSelected,
      enabled: isEnabled,
      label: option.label,
      child: InkWell(
        onTap: isEnabled ? () => _handleToggleOption(option) : null,
        borderRadius: style.borderRadius,
        child: Container(
          padding: style.optionPadding,
          decoration: BoxDecoration(
            color: isSelected
                ? style.selectedOptionBackgroundColor
                : style.optionBackgroundColor,
            borderRadius: style.borderRadius,
          ),
          child: Row(
            children: <Widget>[
              if (option.leading != null) ...<Widget>[
                option.leading!,
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      option.label,
                      style: isSelected
                          ? style.selectedOptionTextStyle
                          : (isEnabled
                                ? style.optionTextStyle
                                : style.disabledTextStyle),
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (option.subtitle != null)
                      Text(
                        option.subtitle!,
                        style: style.placeholderTextStyle,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              if (isSelected)
                TrIcon(
                  TrIcons.check,
                  size: 16,
                  color: style.selectedOptionTextStyle.color ?? style.iconColor,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPopoverContent(
    BuildContext context,
    TrMultiSelectStyle style,
    TrLocalizations l10n,
  ) {
    return Material(
      color: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (widget.searchable)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: TrTextField(
                controller: _searchController,
                focusNode: _searchFocusNode,
                hint: widget.searchPlaceholder ?? l10n.searchPlaceholder,
                clearable: true,
                onChanged: (value) => _searchQueryNotifier.value = value,
                prefixBuilder: (context, fieldStyle) => Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: TrIcon(
                    TrIcons.search,
                    size: 16,
                    color: fieldStyle.iconColor,
                  ),
                ),
              ),
            ),
          ValueListenableBuilder<String>(
            valueListenable: _searchQueryNotifier,
            builder: (context, query, _) {
              return ValueListenableBuilder<Set<T>>(
                valueListenable: _effectiveController,
                builder: (context, selectedValues, _) {
                  final filteredOptions = _filterOptions(widget.options, query);
                  final filteredSections = _filterSections(
                    widget.sections,
                    query,
                  );

                  final hasResults =
                      filteredOptions.isNotEmpty || filteredSections.isNotEmpty;

                  if (!hasResults) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 16,
                      ),
                      child: Text(
                        widget.emptyText ?? l10n.emptySearchResults,
                        style: style.emptyTextStyle,
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  final children = <Widget>[
                    for (final option in filteredOptions)
                      _buildOptionTile(context, option, style, selectedValues),
                    for (final section in filteredSections) ...<Widget>[
                      Padding(
                        padding: style.sectionHeaderPadding,
                        child: Text(
                          section.label,
                          style: style.sectionHeaderTextStyle,
                        ),
                      ),
                      for (final option in section.options)
                        _buildOptionTile(
                          context,
                          option,
                          style,
                          selectedValues,
                        ),
                    ],
                  ];

                  return ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: style.popoverMaxHeight,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: children,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final l10n = TrLocalizations.of(context);
    final effectiveStyle = widget.style ?? TrMultiSelectStyle.inherit(theme);
    final hasError = widget.error != null;
    final isOpen = _popoverController.isShowing;
    final selectedValues = _effectiveController.value;

    final Color borderColor = !widget.enabled
        ? effectiveStyle.disabledBorderColor
        : hasError
        ? effectiveStyle.errorBorderColor
        : isOpen
        ? effectiveStyle.focusedBorderColor
        : effectiveStyle.borderColor;

    final double borderWidth = isOpen
        ? effectiveStyle.focusedBorderWidth
        : effectiveStyle.borderWidth;

    final Widget triggerContent = selectedValues.isEmpty
        ? Text(
            widget.placeholder ?? l10n.selectPlaceholder,
            style: widget.enabled
                ? effectiveStyle.placeholderTextStyle
                : effectiveStyle.disabledTextStyle,
            overflow: TextOverflow.ellipsis,
          )
        : Wrap(
            spacing: effectiveStyle.chipSpacing,
            runSpacing: effectiveStyle.chipSpacing,
            children: selectedValues
                .map((item) => _buildChip(item, effectiveStyle))
                .toList(growable: false),
          );

    final Widget trigger = TrPopover(
      controller: _popoverController,
      style: effectiveStyle.popoverStyle,
      autofocus: false,
      popoverBuilder: (overlayContext, _) {
        final overlayTheme = TrTheme.of(overlayContext);
        final overlayL10n = TrLocalizations.of(overlayContext);
        final overlayStyle =
            widget.style ?? TrMultiSelectStyle.inherit(overlayTheme);
        return _buildPopoverContent(overlayContext, overlayStyle, overlayL10n);
      },
      child: Semantics(
        container: true,
        explicitChildNodes: true,
        button: true,
        enabled: widget.enabled,
        expanded: isOpen,
        label:
            widget.semanticsLabel ??
            widget.placeholder ??
            l10n.selectPlaceholder,
        value: selectedValues.map(_resolveLabel).join(', '),
        child: GestureDetector(
          onTap: widget.enabled ? _togglePopover : null,
          child: Container(
            padding: effectiveStyle.contentPadding,
            decoration: BoxDecoration(
              color: widget.enabled
                  ? effectiveStyle.backgroundColor
                  : effectiveStyle.disabledBackgroundColor,
              borderRadius: effectiveStyle.borderRadius,
              border: borderWidth > 0
                  ? Border.all(color: borderColor, width: borderWidth)
                  : null,
            ),
            child: Row(
              children: <Widget>[
                Expanded(child: triggerContent),
                if (widget.clearable &&
                    widget.enabled &&
                    selectedValues.isNotEmpty &&
                    _effectiveController.min == 0) ...<Widget>[
                  GestureDetector(
                    onTap: _handleClear,
                    child: Semantics(
                      button: true,
                      label: l10n.clearLabel,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: TrIcon(
                          TrIcons.close,
                          size: 16,
                          color: effectiveStyle.iconColor,
                        ),
                      ),
                    ),
                  ),
                ],
                TrIcon(
                  isOpen ? TrIcons.caretUp : TrIcons.caretDown,
                  size: 16,
                  color: widget.enabled
                      ? effectiveStyle.iconColor
                      : effectiveStyle.disabledIconColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (widget.label == null &&
        widget.description == null &&
        widget.error == null) {
      return trigger;
    }

    final TrLabelState labelState = !widget.enabled
        ? TrLabelState.disabled
        : (hasError ? TrLabelState.error : TrLabelState.normal);

    return TrLabel(
      axis: TrLabelAxis.vertical,
      state: labelState,
      label: widget.label,
      description: widget.description,
      error: widget.error,
      style: effectiveStyle.labelStyle,
      expands: true,
      child: trigger,
    );
  }
}

/// Um wrapper de [FormField] que integra [TrMultiSelect] ao [Form] do Flutter.
class TrMultiSelectFormField<T> extends FormField<Set<T>> {
  /// Cria um [TrMultiSelectFormField].
  TrMultiSelectFormField({
    List<TrSelectOption<T>> options = const <Never>[],
    List<TrSelectSection<T>> sections = const <Never>[],
    TrMultiSelectController<T>? controller,
    Set<T>? initialValue,
    ValueChanged<Set<T>>? onChanged,
    int min = 0,
    int? max,
    bool searchable = false,
    String? searchPlaceholder,
    String? emptyText,
    String? placeholder,
    bool clearable = false,
    Widget? label,
    Widget? description,
    TrMultiSelectStyle? style,
    String? semanticsLabel,
    String Function(T value)? format,
    super.onSaved,
    super.validator,
    super.autovalidateMode,
    super.enabled = true,
    super.key,
  }) : super(
         initialValue: controller != null
             ? controller.value
             : (initialValue ?? <T>{}),
         builder: (FormFieldState<Set<T>> field) {
           return TrMultiSelect<T>(
             options: options,
             sections: sections,
             controller: controller,
             initialValue: controller == null ? field.value : null,
             min: min,
             max: max,
             searchable: searchable,
             searchPlaceholder: searchPlaceholder,
             emptyText: emptyText,
             placeholder: placeholder,
             clearable: clearable,
             label: label,
             description: description,
             error: field.errorText != null ? Text(field.errorText!) : null,
             enabled: enabled,
             style: style,
             semanticsLabel: semanticsLabel,
             format: format,
             onChanged: enabled
                 ? (next) {
                     field.didChange(next);
                     onChanged?.call(next);
                   }
                 : null,
           );
         },
       );
}
