import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/label/tr_label.dart';
import 'package:trama_ui/src/components/popover/popover.dart';
import 'package:trama_ui/src/components/select/tr_select_controller.dart';
import 'package:trama_ui/src/components/select/tr_select_style.dart';
import 'package:trama_ui/src/components/text_field/tr_text_field.dart';
import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Uma opção selecionável usada por [TrSelect] e [TrMultiSelect].
@immutable
class TrSelectOption<T> {
  /// Cria um [TrSelectOption].
  const TrSelectOption({
    required this.value,
    required this.label,
    this.subtitle,
    this.leading,
    this.enabled = true,
  });

  /// Valor de domínio subjacente representado por esta opção.
  final T value;

  /// Rótulo legível exibido na lista e no gatilho.
  final String label;

  /// Descrição secundária opcional exibida abaixo de [label].
  final String? subtitle;

  /// Widget inicial opcional (ex.: ícone ou avatar).
  final Widget? leading;

  /// Indica se esta opção pode ser selecionada.
  final bool enabled;
}

/// Um grupo com título de itens [TrSelectOption] usado por [TrSelect] e
/// [TrMultiSelect].
@immutable
class TrSelectSection<T> {
  /// Cria um [TrSelectSection].
  const TrSelectSection({required this.label, required this.options});

  /// Texto de cabeçalho renderizado acima de [options].
  final String label;

  /// Opções pertencentes a esta seção.
  final List<TrSelectOption<T>> options;
}

/// Componente dropdown de seleção única com filtragem por busca opcional, cabeçalhos
/// agrupados [TrSelectSection], estados vazios localizados via [TrLocalizations] e
/// overlay ancorado via [TrPopover].
class TrSelect<T> extends StatefulWidget {
  /// Cria um [TrSelect].
  const TrSelect({
    this.options = const <Never>[],
    this.sections = const <Never>[],
    this.controller,
    this.initialValue,
    this.onChanged,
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
         'Cannot provide both a controller and an initialValue to TrSelect.',
       );

  /// Cria um [TrSelect] pesquisável com filtragem habilitada por padrão.
  const TrSelect.search({
    this.options = const <Never>[],
    this.sections = const <Never>[],
    this.controller,
    this.initialValue,
    this.onChanged,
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
         'Cannot provide both a controller and an initialValue to TrSelect.',
       );

  /// Lista não agrupada de opções selecionáveis.
  final List<TrSelectOption<T>> options;

  /// Seções agrupadas de opções selecionáveis com cabeçalhos.
  final List<TrSelectSection<T>> sections;

  /// Controlador externo opcional. Se omitido, um controlador interno é utilizado.
  final TrSelectController<T>? controller;

  /// Valor inicial selecionado opcional quando [controller] é omitido.
  final T? initialValue;

  /// Chamado quando o valor selecionado muda.
  final ValueChanged<T?>? onChanged;

  /// Indica se um campo de busca é exibido no topo do popover.
  final bool searchable;

  /// Placeholder opcional para o campo de busca. Por padrão usa
  /// [TrLocalizations.searchPlaceholder].
  final String? searchPlaceholder;

  /// Mensagem opcional exibida quando a busca não retorna correspondências. Por padrão usa
  /// [TrLocalizations.emptySearchResults].
  final String? emptyText;

  /// Placeholder opcional exibido quando nada está selecionado. Por padrão usa
  /// [TrLocalizations.selectPlaceholder].
  final String? placeholder;

  /// Indica se um botão de limpar é exibido quando há um valor selecionado.
  final bool clearable;

  /// Rótulo opcional renderizado acima do campo via [TrLabel].
  final Widget? label;

  /// Descrição auxiliar opcional renderizada abaixo do campo via [TrLabel].
  final Widget? description;

  /// Widget de erro de validação opcional renderizado abaixo do campo via [TrLabel].
  final Widget? error;

  /// Indica se este seletor é interativo.
  final bool enabled;

  /// Substituição opcional de estilo visual. Por padrão usa [TrSelectStyle.inherit].
  final TrSelectStyle? style;

  /// Rótulo acessível opcional para o gatilho.
  final String? semanticsLabel;

  /// Formatador opcional para exibir o valor selecionado quando nenhum rótulo de
  /// opção correspondente for encontrado.
  final String Function(T value)? format;

  @override
  State<TrSelect<T>> createState() => _TrSelectState<T>();
}

class _TrSelectState<T> extends State<TrSelect<T>> {
  final TrPopoverController _popoverController = TrPopoverController();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final ValueNotifier<String> _searchQueryNotifier = ValueNotifier<String>('');
  TrSelectController<T>? _internalController;

  TrSelectController<T> get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TrSelectController<T>(value: widget.initialValue);
    }
    _effectiveController.addListener(_onValueChanged);
    _popoverController.addListener(_onPopoverChanged);
  }

  @override
  void didUpdateWidget(covariant TrSelect<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_onValueChanged);

      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      } else {
        _internalController = TrSelectController<T>(value: widget.initialValue);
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

  void _handleSelect(TrSelectOption<T> option) {
    if (!option.enabled || !widget.enabled) return;
    _effectiveController.select(option.value);
    widget.onChanged?.call(option.value);
    _popoverController.hide();
  }

  void _handleClear() {
    if (!widget.enabled) return;
    _effectiveController.clear();
    widget.onChanged?.call(null);
  }

  String? _resolveSelectedLabel(T? selected) {
    if (selected == null) return null;
    for (final option in widget.options) {
      if (option.value == selected) return option.label;
    }
    for (final section in widget.sections) {
      for (final option in section.options) {
        if (option.value == selected) return option.label;
      }
    }
    return widget.format?.call(selected) ?? selected.toString();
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

  Widget _buildOptionTile(
    BuildContext context,
    TrSelectOption<T> option,
    TrSelectStyle style,
    T? selectedValue,
  ) {
    final isSelected = option.value == selectedValue;
    final isEnabled = option.enabled;

    return Semantics(
      button: true,
      selected: isSelected,
      enabled: isEnabled,
      label: option.label,
      child: InkWell(
        onTap: isEnabled ? () => _handleSelect(option) : null,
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
    TrSelectStyle style,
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
              return ValueListenableBuilder<T?>(
                valueListenable: _effectiveController,
                builder: (context, selectedValue, _) {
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
                      _buildOptionTile(context, option, style, selectedValue),
                    for (final section in filteredSections) ...<Widget>[
                      Padding(
                        padding: style.sectionHeaderPadding,
                        child: Text(
                          section.label,
                          style: style.sectionHeaderTextStyle,
                        ),
                      ),
                      for (final option in section.options)
                        _buildOptionTile(context, option, style, selectedValue),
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
    final effectiveStyle = widget.style ?? TrSelectStyle.inherit(theme);
    final hasError = widget.error != null;
    final isOpen = _popoverController.isShowing;
    final selectedValue = _effectiveController.value;
    final selectedLabel = _resolveSelectedLabel(selectedValue);
    final displayText =
        selectedLabel ?? widget.placeholder ?? l10n.selectPlaceholder;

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

    final TextStyle textStyle = !widget.enabled
        ? effectiveStyle.disabledTextStyle
        : (selectedLabel != null
              ? effectiveStyle.textStyle
              : effectiveStyle.placeholderTextStyle);

    final Widget trigger = TrPopover(
      controller: _popoverController,
      style: effectiveStyle.popoverStyle,
      autofocus: false,
      popoverBuilder: (overlayContext, _) {
        final overlayTheme = TrTheme.of(overlayContext);
        final overlayL10n = TrLocalizations.of(overlayContext);
        final overlayStyle =
            widget.style ?? TrSelectStyle.inherit(overlayTheme);
        return _buildPopoverContent(overlayContext, overlayStyle, overlayL10n);
      },
      child: Semantics(
        button: true,
        enabled: widget.enabled,
        expanded: isOpen,
        label:
            widget.semanticsLabel ??
            widget.placeholder ??
            l10n.selectPlaceholder,
        value: selectedLabel ?? '',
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
                Expanded(
                  child: Text(
                    displayText,
                    style: textStyle,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (widget.clearable &&
                    widget.enabled &&
                    selectedValue != null) ...<Widget>[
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

/// Um wrapper [FormField] que integra [TrSelect] com o [Form] do Flutter.
class TrSelectFormField<T> extends FormField<T> {
  /// Cria um [TrSelectFormField].
  TrSelectFormField({
    List<TrSelectOption<T>> options = const <Never>[],
    List<TrSelectSection<T>> sections = const <Never>[],
    TrSelectController<T>? controller,
    T? initialValue,
    ValueChanged<T?>? onChanged,
    bool searchable = false,
    String? searchPlaceholder,
    String? emptyText,
    String? placeholder,
    bool clearable = false,
    Widget? label,
    Widget? description,
    TrSelectStyle? style,
    String? semanticsLabel,
    String Function(T value)? format,
    super.onSaved,
    super.validator,
    super.autovalidateMode,
    super.enabled = true,
    super.key,
  }) : super(
         initialValue: controller != null ? controller.value : initialValue,
         builder: (FormFieldState<T> field) {
           return TrSelect<T>(
             options: options,
             sections: sections,
             controller: controller,
             initialValue: controller == null ? field.value : null,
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
