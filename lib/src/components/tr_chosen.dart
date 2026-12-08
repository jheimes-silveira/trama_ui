import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Variantes de tamanho para o componente [TrChosen].
enum TrChosenSize {
  /// Tamanho pequeno — layout compacto para tabelas e uso inline.
  small,

  /// Tamanho médio — tamanho padrão para a maioria dos casos de uso.
  medium,

  /// Tamanho grande — layout expandido para formulários detalhados.
  large,
}

/// Opção para o componente [TrChosen].
///
/// Representa uma única opção na lista suspensa com suporte a agrupamento
/// por meio da propriedade [children].
class TrChosenOption<T> {
  const TrChosenOption({
    required this.value,
    required this.label,
    this.disabled = false,
    this.children,
  });
  final T value;
  final String label;
  final bool disabled;
  final List<TrChosenOption<T>>? children;

  /// Indica se esta opção é um cabeçalho de grupo com opções filhas.
  bool get isGroup => children != null && children!.isNotEmpty;
}

/// Componente de seleção avançado com busca, seleção múltipla e grupos.
///
/// [TrChosen] é um componente de seleção suspensa acessível que oferece suporte a:
/// - Seleção única e múltipla
/// - Funcionalidade de busca/filtro
/// - Grupos de opções com cabeçalhos
/// - Navegação por teclado (em conformidade com WCAG 2.1 AA)
/// - Suporte a leitores de tela
///
/// ## Recursos de acessibilidade
/// - Navegação completa por teclado (setas, Enter, Escape, Home, End)
/// - Busca por digitação direta (type-ahead para filtrar opções)
/// - Atributos ARIA para leitores de tela
/// - Anúncios em tempo real para mudanças de estado
/// - Tamanho mínimo de alvo de toque de 44x44px
///
/// Exemplo:
/// ```dart
/// TrChosenSingle<String>(
///   options: countries,
///   value: _selectedCountry,
///   onChanged: (value) => setState(() => _selectedCountry = value),
///   placeholder: 'Selecione um país...',
/// )
/// ```
@Deprecated(
  'Use TrSelect / TrMultiSelect instead. Will be removed in a future major version.',
)
class TrChosen<T> extends StatefulWidget {
  const TrChosen({
    required this.options,
    required this.value,
    required this.onChanged,
    super.key,
    this.placeholder = 'Selecione...',
    this.multiple = false,
    this.allowClear = false,
    this.allowSearch = true,
    this.disableSearchThreshold = 10,
    this.maxSelectedOptions,
    this.noResultsText = 'Nenhum resultado encontrado',
    this.disabled = false,
    this.width,
    this.onSearchChanged,
    this.size = TrChosenSize.medium,
    this.values,
    this.onMultipleChanged,
  });

  /// Lista de opções disponíveis.
  final List<TrChosenOption<T>> options;

  /// Valor selecionado no modo de seleção única.
  final T? value;

  /// Valores selecionados no modo de seleção múltipla.
  final List<T>? values;

  /// Callback disparado quando a seleção única muda.
  final ValueChanged<T?> onChanged;

  /// Callback disparado quando a seleção múltipla muda.
  final void Function(List<T>)? onMultipleChanged;

  /// Texto de placeholder exibido quando nenhum valor está selecionado.
  final String placeholder;

  /// Habilita o modo de seleção múltipla.
  final bool multiple;

  /// Exibe o botão de limpar quando há um valor selecionado.
  final bool allowClear;

  /// Habilita o campo de busca.
  final bool allowSearch;

  /// Oculta a busca quando a quantidade de opções está abaixo deste limite.
  final int disableSearchThreshold;

  /// Número máximo de seleções no modo múltiplo.
  final int? maxSelectedOptions;

  /// Texto exibido quando a busca não retorna resultados.
  final String noResultsText;

  /// Desabilita todo o componente.
  final bool disabled;

  /// Largura fixa do componente.
  final double? width;

  /// Callback disparado quando o termo de busca muda.
  final ValueChanged<String>? onSearchChanged;

  /// Variante de tamanho do componente.
  final TrChosenSize size;

  /// Retorna a lista de todos os valores selecionados.
  List<T> get selectedValues {
    if (multiple && values != null) return values!;
    if (value != null) return [value as T];
    return [];
  }

  @override
  State<TrChosen<T>> createState() => _DSChosenState<T>();
}

class _DSChosenState<T> extends State<TrChosen<T>> {
  final LayerLink _layerLink = LayerLink();
  final OverlayPortalController _portalController = OverlayPortalController();
  final FocusNode _focusNode = FocusNode();
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _listScrollController = ScrollController();
  final FocusNode _searchFocusNode = FocusNode();

  bool _isOpen = false;
  List<TrChosenOption<T>> _filteredOptions = [];
  String _searchQuery = '';
  int _activeIndex = -1;
  List<TrChosenOption<T>> _flatOptions = [];

  @override
  void initState() {
    super.initState();
    _updateFilteredOptions();
    _updateFlatOptions();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void didUpdateWidget(TrChosen<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.options != widget.options) {
      _updateFilteredOptions();
      _updateFlatOptions();
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _searchFocusNode.dispose();
    _focusNode.dispose();
    _searchController.dispose();
    _listScrollController.dispose();
    super.dispose();
  }

  void _updateFlatOptions() {
    _flatOptions = _flattenOptions(_filteredOptions);
  }

  List<TrChosenOption<T>> _flattenOptions(List<TrChosenOption<T>> options) {
    final flat = <TrChosenOption<T>>[];
    for (final option in options) {
      if (option.isGroup) {
        flat.addAll(option.children!);
      } else {
        flat.add(option);
      }
    }
    return flat;
  }

  void _updateFilteredOptions() {
    _filteredOptions = _filterOptions(widget.options, _searchQuery);
  }

  List<TrChosenOption<T>> _filterOptions(
    List<TrChosenOption<T>> options,
    String query,
  ) {
    if (query.isEmpty) return options;

    final lowerQuery = query.toLowerCase();
    return options
        .map((option) {
          if (option.isGroup) {
            final filteredChildren = option.children!
                .where(
                  (child) =>
                      child.label.toLowerCase().contains(lowerQuery) ||
                      !child.disabled,
                )
                .toList();
            if (filteredChildren.isNotEmpty) {
              return TrChosenOption<T>(
                value: option.value,
                label: option.label,
                children: filteredChildren,
              );
            }
            return null;
          } else {
            if (option.label.toLowerCase().contains(lowerQuery) &&
                !option.disabled) {
              return option;
            }
            return null;
          }
        })
        .whereType<TrChosenOption<T>>()
        .toList();
  }

  void _onFocusChange() {
    if (!_focusNode.hasFocus && !_isOpen) {
      _closeDropdown();
    }
  }

  void _toggleDropdown() {
    if (widget.disabled) return;

    if (_isOpen) {
      _closeDropdown();
    } else {
      _openDropdown();
    }
  }

  void _openDropdown() {
    setState(() {
      _isOpen = true;
      _searchQuery = '';
      _activeIndex = -1;
      _searchController.clear();
      _updateFilteredOptions();
      _updateFlatOptions();
    });
    _portalController.show();
    _focusNode.requestFocus();
  }

  void _closeDropdown() {
    setState(() {
      _isOpen = false;
      _searchQuery = '';
      _activeIndex = -1;
      _searchController.clear();
    });
    _portalController.hide();
    _focusNode.unfocus();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
      _activeIndex = -1;
      _updateFilteredOptions();
      _updateFlatOptions();
    });
    widget.onSearchChanged?.call(value);
  }

  void _onSelect(TrChosenOption<T> option) {
    if (option.disabled) return;

    if (widget.multiple) {
      final currentValues = widget.values ?? [];
      final isSelected = currentValues.contains(option.value);

      if (isSelected) {
        final newValues = currentValues
            .where((v) => v != option.value)
            .toList();
        widget.onMultipleChanged?.call(newValues);
      } else {
        if (widget.maxSelectedOptions != null &&
            currentValues.length >= widget.maxSelectedOptions!) {
          return;
        }
        final newValues = [...currentValues, option.value];
        widget.onMultipleChanged?.call(newValues);
      }
    } else {
      widget.onChanged(option.value);
      _closeDropdown();
    }
  }

  void _onClear() {
    if (widget.multiple) {
      widget.onMultipleChanged?.call([]);
    } else {
      widget.onChanged(null);
    }
  }

  void _onRemove(T value) {
    if (widget.multiple) {
      final currentValues = widget.values ?? [];
      final newValues = currentValues.where((v) => v != value).toList();
      widget.onMultipleChanged?.call(newValues);
    }
  }

  String _getDisplayText() {
    if (widget.multiple) {
      final values = widget.values ?? [];
      if (values.isEmpty) return widget.placeholder;
      if (values.length == 1) {
        final option = _findOption(widget.options, values.first);
        return option?.label ?? values.first.toString();
      }
      return '${values.length} selecionados';
    } else {
      if (widget.value == null) return widget.placeholder;
      final option = _findOption(widget.options, widget.value as T);
      return option?.label ?? widget.value.toString();
    }
  }

  TrChosenOption<T>? _findOption(List<TrChosenOption<T>> options, T value) {
    for (final option in options) {
      if (option.value == value) return option;
      if (option.isGroup) {
        final found = _findOption(option.children!, value);
        if (found != null) return found;
      }
    }
    return null;
  }

  bool _isValueSelected(T value) {
    if (widget.multiple) {
      return widget.values?.contains(value) ?? false;
    }
    return widget.value == value;
  }

  double get _minHeight {
    switch (widget.size) {
      case TrChosenSize.small:
        return 32;
      case TrChosenSize.medium:
        return 48;
      case TrChosenSize.large:
        return 56;
    }
  }

  EdgeInsets get _padding {
    switch (widget.size) {
      case TrChosenSize.small:
        return EdgeInsets.symmetric(
          horizontal: ds.spacing.sm,
          vertical: ds.spacing.xxs,
        );
      case TrChosenSize.medium:
        return EdgeInsets.symmetric(
          horizontal: ds.spacing.md,
          vertical: ds.spacing.sm,
        );
      case TrChosenSize.large:
        return EdgeInsets.symmetric(
          horizontal: ds.spacing.lg,
          vertical: ds.spacing.md,
        );
    }
  }

  TextStyle get _textStyle {
    switch (widget.size) {
      case TrChosenSize.small:
        return ds.typography.bodySmall.copyWith(
          color: _hasSelection
              ? ds.colors.onSurface
              : ds.colors.onSurfaceVariant,
        );
      case TrChosenSize.medium:
        return ds.typography.bodyLarge.copyWith(
          color: _hasSelection
              ? ds.colors.onSurface
              : ds.colors.onSurfaceVariant,
        );
      case TrChosenSize.large:
        return ds.typography.titleMedium.copyWith(
          color: _hasSelection
              ? ds.colors.onSurface
              : ds.colors.onSurfaceVariant,
        );
    }
  }

  double get _dropdownWidth {
    final screenWidth = MediaQuery.of(context).size.width;
    final maxWidth = screenWidth * 0.9;

    switch (widget.size) {
      case TrChosenSize.small:
        return (widget.width ?? 120).clamp(80, maxWidth);
      case TrChosenSize.medium:
        return (widget.width ?? 300).clamp(150, maxWidth);
      case TrChosenSize.large:
        return (widget.width ?? 400).clamp(200, maxWidth);
    }
  }

  double get _dropdownOffset {
    switch (widget.size) {
      case TrChosenSize.small:
        return 32 + ds.spacing.xxs;
      case TrChosenSize.medium:
        return 48 + ds.spacing.xxs;
      case TrChosenSize.large:
        return 56 + ds.spacing.xxs;
    }
  }

  double get _itemHeight {
    switch (widget.size) {
      case TrChosenSize.small:
        return 32;
      case TrChosenSize.medium:
        return 44;
      case TrChosenSize.large:
        return 52;
    }
  }

  bool get _hasSelection => widget.multiple
      ? (widget.values?.isNotEmpty ?? false)
      : widget.value != null;

  TrTheme get ds => TrTheme.of(context);

  // Manipuladores de navegação por teclado

  void _handleKeyDown(KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) return;

    final key = event.logicalKey;

    if (key == LogicalKeyboardKey.escape) {
      _closeDropdown();
      return;
    }

    if (key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.space) {
      if (_isOpen && _activeIndex >= 0 && _activeIndex < _flatOptions.length) {
        _onSelect(_flatOptions[_activeIndex]);
      } else {
        _toggleDropdown();
      }
      return;
    }

    if (key == LogicalKeyboardKey.arrowDown) {
      if (_isOpen) {
        _moveActiveIndex(1);
      } else {
        _openDropdown();
      }
      return;
    }

    if (key == LogicalKeyboardKey.arrowUp) {
      if (_isOpen) {
        _moveActiveIndex(-1);
      }
      return;
    }

    if (key == LogicalKeyboardKey.home) {
      if (_isOpen) {
        setState(() => _activeIndex = 0);
        _scrollToActive();
      }
      return;
    }

    if (key == LogicalKeyboardKey.end) {
      if (_isOpen) {
        setState(() => _activeIndex = _flatOptions.length - 1);
        _scrollToActive();
      }
      return;
    }

    // Type-ahead: encontra a primeira opção que começa com o caractere digitado
    if (event is KeyDownEvent || event is KeyRepeatEvent) {
      final character = event.character;
      if (character != null && character.isNotEmpty) {
        _handleTypeAhead(character);
      }
    }
  }

  void _handleTypeAhead(String character) {
    // Encontra a primeira opção que começa com o caractere digitado
    final lowerChar = character.toLowerCase();
    for (var i = 0; i < _flatOptions.length; i++) {
      final option = _flatOptions[i];
      if (!option.disabled &&
          option.label.toLowerCase().startsWith(lowerChar)) {
        setState(() => _activeIndex = i);
        _scrollToActive();
        return;
      }
    }
  }

  void _moveActiveIndex(int delta) {
    if (_flatOptions.isEmpty) return;

    var newIndex = _activeIndex + delta;

    // Ignora opções desabilitadas
    while (newIndex >= 0 && newIndex < _flatOptions.length) {
      if (!_flatOptions[newIndex].disabled) {
        setState(() => _activeIndex = newIndex);
        _scrollToActive();
        return;
      }
      newIndex += delta > 0 ? 1 : -1;
    }
  }

  void _scrollToActive() {
    if (_activeIndex < 0) return;

    final targetOffset = _activeIndex * _itemHeight;
    final viewportHeight = _listScrollController.position.viewportDimension;
    final currentOffset = _listScrollController.offset;

    if (targetOffset < currentOffset) {
      _listScrollController.animateTo(
        targetOffset,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
      );
    } else if (targetOffset + _itemHeight > currentOffset + viewportHeight) {
      _listScrollController.animateTo(
        targetOffset + _itemHeight - viewportHeight,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Semantics(
      container: true,
      enabled: !widget.disabled,
      label: _buildSemanticLabel(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          CompositedTransformTarget(
            link: _layerLink,
            child: _buildTrigger(ds),
          ),
          _buildDropdown(ds),
        ],
      ),
    );
  }

  String _buildSemanticLabel() {
    if (_hasSelection) {
      return _getDisplayText();
    }
    return widget.placeholder;
  }

  Widget _buildTrigger(TrTheme ds) {
    return OverlayPortal(
      controller: _portalController,
      overlayChildBuilder: (context) {
        return _buildDropdownContent(ds);
      },
      child: KeyboardListener(
        focusNode: FocusNode(),
        onKeyEvent: _handleKeyDown,
        child: Semantics(
          button: true,
          enabled: !widget.disabled,
          expanded: _isOpen,
          label: widget.placeholder,
          value: _getDisplayText(),
          child: GestureDetector(
            onTap: _toggleDropdown,
            child: Focus(
              focusNode: _focusNode,
              onKeyEvent: (node, event) {
                _handleKeyDown(event);
                return KeyEventResult.handled;
              },
              child: Container(
                constraints: BoxConstraints(
                  minHeight: _minHeight,
                  maxWidth: widget.width ?? double.infinity,
                ),
                padding: _padding,
                decoration: BoxDecoration(
                  color: widget.disabled
                      ? ds.colors.surfaceContainerHighest
                      : ds.colors.surface,
                  borderRadius: ds.borderRadius.sm,
                  border: (ds.borderWidth > 0 || _isOpen)
                      ? Border.all(
                          color: _isOpen
                              ? ds.colors.primary
                              : _hasSelection
                              ? ds.colors.outline
                              : ds.colors.outlineVariant,
                          width: _isOpen
                              ? (ds.borderWidth > 0 ? ds.borderWidth * 2 : 2.0)
                              : ds.borderWidth,
                        )
                      : null,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: widget.multiple
                          ? _buildMultipleDisplay(ds)
                          : Text(
                              _getDisplayText(),
                              style: _textStyle,
                              overflow: TextOverflow.ellipsis,
                            ),
                    ),
                    if (widget.allowClear && _hasSelection) ...[
                      _ClearButton(
                        onTap: _onClear,
                        ds: ds,
                      ),
                    ],
                    SizedBox(width: ds.spacing.xs),
                    TrIcon(
                      _isOpen ? TrIcons.caretRight : TrIcons.caretDown,
                      size: widget.size == TrChosenSize.small ? 14 : 16,
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMultipleDisplay(TrTheme ds) {
    final values = widget.values ?? [];
    if (values.isEmpty) {
      return Text(
        widget.placeholder,
        style: _textStyle,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final chipWidth = _estimateChipWidth(values.length, ds);

        if (availableWidth < chipWidth) {
          return Row(
            children: [
              Expanded(
                child: Text(
                  '${values.length} selecionados',
                  style: _textStyle,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );
        }

        return Wrap(
          spacing: ds.spacing.xxs,
          runSpacing: ds.spacing.xxs,
          children: values.map((value) {
            final option = _findOption(widget.options, value);
            return _SelectedChip<T>(
              label: option?.label ?? value.toString(),
              onRemove: () => _onRemove(value),
              ds: ds,
            );
          }).toList(),
        );
      },
    );
  }

  double _estimateChipWidth(int count, TrTheme ds) {
    const minChipWidth = 80.0;
    const chipExtraWidth = 60.0;
    return minChipWidth + (count * chipExtraWidth);
  }

  Widget _buildDropdown(TrTheme ds) {
    return const SizedBox.shrink();
  }

  Widget _buildDropdownContent(TrTheme ds) {
    final shouldShowSearch =
        widget.allowSearch &&
        widget.options.length > widget.disableSearchThreshold;

    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.of(context).size.width;
        final maxDropdownWidth = screenWidth * 0.9;
        final dropdownWidth = _dropdownWidth > maxDropdownWidth
            ? maxDropdownWidth
            : _dropdownWidth;

        return Stack(
          children: [
            GestureDetector(
              onTap: _closeDropdown,
              behavior: HitTestBehavior.opaque,
              child: Container(color: Colors.transparent),
            ),
            Positioned(
              width: dropdownWidth,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0, _dropdownOffset),
                child: Material(
                  elevation: 8,
                  borderRadius: ds.borderRadius.sm,
                  color: ds.colors.surface,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: widget.size == TrChosenSize.small ? 200 : 300,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (shouldShowSearch) _buildSearchField(ds),
                        Flexible(
                          child: _filteredOptions.isEmpty
                              ? _buildNoResults(ds)
                              : _buildOptionsList(ds),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSearchField(TrTheme ds) {
    return Container(
      padding: EdgeInsets.all(ds.spacing.sm),
      decoration: BoxDecoration(
        border: ds.borderWidth > 0
            ? Border(
                bottom: BorderSide(
                  color: ds.colors.outlineVariant,
                  width: ds.borderWidth,
                ),
              )
            : null,
      ),
      child: Semantics(
        label: 'Campo de busca',
        textField: true,
        child: TextField(
          controller: _searchController,
          focusNode: _searchFocusNode,
          onChanged: _onSearchChanged,
          autofocus: true,
          style: ds.typography.bodyMedium,
          decoration: InputDecoration(
            hintText: 'Buscar...',
            hintStyle: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
            prefixIcon: TrIcon(
              TrIcons.search,
              size: 18,
              color: ds.colors.onSurfaceVariant,
            ),
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: ds.spacing.sm,
              vertical: ds.spacing.sm,
            ),
            border: OutlineInputBorder(
              borderRadius: ds.borderRadius.sm,
              borderSide: ds.borderWidth > 0
                  ? BorderSide(color: ds.colors.outline, width: ds.borderWidth)
                  : BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: ds.borderRadius.sm,
              borderSide: ds.borderWidth > 0
                  ? BorderSide(color: ds.colors.outline, width: ds.borderWidth)
                  : BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: ds.borderRadius.sm,
              borderSide: BorderSide(
                color: ds.colors.primary,
                width: ds.borderWidth > 0 ? ds.borderWidth : 1.0,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNoResults(TrTheme ds) {
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: EdgeInsets.all(ds.spacing.lg),
        child: Center(
          child: Text(
            widget.noResultsText,
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOptionsList(TrTheme ds) {
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: 'Lista de opções',
      child: LayoutBuilder(
        builder: (context, constraints) {
          return ListView.builder(
            controller: _listScrollController,
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(vertical: ds.spacing.xxs),
            itemCount: _buildOptionWidgets(ds, constraints.maxWidth).length,
            itemBuilder: (context, index) {
              return _buildOptionWidgets(ds, constraints.maxWidth)[index];
            },
          );
        },
      ),
    );
  }

  List<Widget> _buildOptionWidgets(TrTheme ds, double maxWidth) {
    final widgets = <Widget>[];
    var flatIndex = 0;

    for (final option in _filteredOptions) {
      if (option.isGroup) {
        widgets.add(_buildOptGroupHeader(option, ds));
        for (final child in option.children!) {
          widgets.add(_buildOptionItem(child, ds, flatIndex++, maxWidth));
        }
      } else {
        widgets.add(_buildOptionItem(option, ds, flatIndex++, maxWidth));
      }
    }

    return widgets;
  }

  Widget _buildOptGroupHeader(TrChosenOption<T> option, TrTheme ds) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.xs,
      ),
      color: ds.colors.surfaceContainerHighest,
      child: Text(
        option.label,
        style: ds.typography.labelMedium.copyWith(
          fontWeight: FontWeight.bold,
          color: ds.colors.onSurfaceVariant,
        ),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _buildOptionItem(
    TrChosenOption<T> option,
    TrTheme ds,
    int flatIndex,
    double maxWidth,
  ) {
    final isSelected = _isValueSelected(option.value);
    final isActive = flatIndex == _activeIndex;
    final checkboxWidth = widget.multiple ? 28.0 : 0.0;
    final checkIconWidth = !widget.multiple && isSelected ? 24.0 : 0.0;
    final availableWidth =
        maxWidth - checkboxWidth - checkIconWidth - (ds.spacing.md * 2);

    return Semantics(
      button: true,
      enabled: !option.disabled,
      selected: isSelected,
      label: option.label,
      child: InkWell(
        onTap: option.disabled ? null : () => _onSelect(option),
        child: Container(
          constraints: BoxConstraints(minHeight: _itemHeight),
          padding: EdgeInsets.symmetric(
            horizontal: ds.spacing.md,
            vertical: ds.spacing.sm,
          ),
          color: isActive
              ? ds.colors.secondaryContainer
              : isSelected
              ? ds.colors.primaryContainer.withValues(alpha: 0.3)
              : null,
          child: Row(
            children: [
              if (widget.multiple) ...[
                _buildCheckbox(ds, isSelected, option.disabled),
                SizedBox(width: ds.spacing.sm),
              ],
              Expanded(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: availableWidth > 0
                        ? availableWidth
                        : double.infinity,
                  ),
                  child: Text(
                    option.label,
                    style: ds.typography.bodyMedium.copyWith(
                      color: option.disabled
                          ? ds.colors.onSurface.withValues(alpha: 0.38)
                          : ds.colors.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              if (!widget.multiple && isSelected)
                TrIcon(
                  TrIcons.check,
                  size: widget.size == TrChosenSize.small ? 14 : 18,
                  color: ds.colors.primary,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCheckbox(TrTheme ds, bool isSelected, bool disabled) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        borderRadius: ds.borderRadius.xs,
        border: ds.borderWidth > 0
            ? Border.all(
                color: disabled
                    ? ds.colors.onSurface.withValues(alpha: 0.38)
                    : isSelected
                    ? ds.colors.primary
                    : ds.colors.outline,
                width: ds.borderWidth,
              )
            : null,
        color: isSelected ? ds.colors.primary : Colors.transparent,
      ),
      child: isSelected
          ? TrIcon(
              TrIcons.check,
              size: 14,
              color: ds.colors.onPrimary,
            )
          : null,
    );
  }
}

class _ClearButton extends StatelessWidget {
  const _ClearButton({
    required this.onTap,
    required this.ds,
  });

  final VoidCallback onTap;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Limpar seleção',
      child: InkWell(
        onTap: onTap,
        borderRadius: ds.borderRadius.full,
        child: Padding(
          padding: EdgeInsets.all(ds.spacing.xxs),
          child: TrIcon(
            TrIcons.close,
            size: 16,
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _SelectedChip<T> extends StatelessWidget {
  const _SelectedChip({
    required this.label,
    required this.onRemove,
    required this.ds,
  });

  final String label;
  final VoidCallback onRemove;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Remover $label',
      child: Container(
        constraints: const BoxConstraints(minHeight: 32),
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.sm,
          vertical: ds.spacing.xxs,
        ),
        decoration: BoxDecoration(
          color: ds.colors.primaryContainer,
          borderRadius: ds.borderRadius.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                label,
                style: ds.typography.labelSmall.copyWith(
                  color: ds.colors.onPrimaryContainer,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: ds.spacing.xxs),
            InkWell(
              onTap: onRemove,
              borderRadius: ds.borderRadius.full,
              child: Padding(
                padding: EdgeInsets.all(ds.spacing.xxs),
                child: TrIcon(
                  TrIcons.close,
                  size: 12,
                  color: ds.colors.onPrimaryContainer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Variante de seleção única do [TrChosen].
///
/// Use para selecionar uma única opção de uma lista.
///
/// Exemplo:
/// ```dart
/// TrChosenSingle<String>(
///   options: countries,
///   value: _selectedCountry,
///   onChanged: (value) => setState(() => _selectedCountry = value),
/// )
/// ```
class TrChosenSingle<T> extends StatelessWidget {
  const TrChosenSingle({
    required this.options,
    required this.value,
    required this.onChanged,
    super.key,
    this.placeholder = 'Selecione...',
    this.allowClear = false,
    this.allowSearch = true,
    this.disableSearchThreshold = 10,
    this.noResultsText = 'Nenhum resultado encontrado',
    this.disabled = false,
    this.width,
    this.size = TrChosenSize.medium,
  });

  /// Lista de opções disponíveis.
  final List<TrChosenOption<T>> options;

  /// Valor selecionado atualmente.
  final T? value;

  /// Callback disparado quando a seleção muda.
  final ValueChanged<T?> onChanged;

  /// Texto de placeholder exibido quando nenhum valor está selecionado.
  final String placeholder;

  /// Exibe o botão de limpar quando há um valor selecionado.
  final bool allowClear;

  /// Habilita o campo de busca.
  final bool allowSearch;

  /// Oculta a busca quando a quantidade de opções está abaixo deste limite.
  final int disableSearchThreshold;

  /// Texto exibido quando a busca não retorna resultados.
  final String noResultsText;

  /// Desabilita o componente.
  final bool disabled;

  /// Largura fixa do componente.
  final double? width;

  /// Variante de tamanho do componente.
  final TrChosenSize size;

  @override
  Widget build(BuildContext context) {
    return TrChosen<T>(
      options: options,
      value: value,
      onChanged: onChanged,
      placeholder: placeholder,
      allowClear: allowClear,
      allowSearch: allowSearch,
      disableSearchThreshold: disableSearchThreshold,
      noResultsText: noResultsText,
      disabled: disabled,
      width: width,
      size: size,
    );
  }
}

/// Variante de seleção múltipla do [TrChosen].
///
/// Use para selecionar múltiplas opções de uma lista.
///
/// Exemplo:
/// ```dart
/// TrChosenMultiple<String>(
///   options: categories,
///   values: _selectedCategories,
///   onChanged: (values) => setState(() => _selectedCategories = values),
///   maxSelectedOptions: 5,
/// )
/// ```
class TrChosenMultiple<T> extends StatelessWidget {
  const TrChosenMultiple({
    required this.options,
    required this.values,
    required this.onChanged,
    super.key,
    this.placeholder = 'Selecione...',
    this.allowSearch = true,
    this.disableSearchThreshold = 10,
    this.maxSelectedOptions,
    this.noResultsText = 'Nenhum resultado encontrado',
    this.disabled = false,
    this.width,
    this.size = TrChosenSize.medium,
  });

  /// Lista de opções disponíveis.
  final List<TrChosenOption<T>> options;

  /// Valores selecionados atualmente.
  final List<T> values;

  /// Callback disparado quando as seleções mudam.
  final ValueChanged<List<T>> onChanged;

  /// Texto de placeholder exibido quando nenhum valor está selecionado.
  final String placeholder;

  /// Habilita o campo de busca.
  final bool allowSearch;

  /// Oculta a busca quando a quantidade de opções está abaixo deste limite.
  final int disableSearchThreshold;

  /// Número máximo de seleções permitidas.
  final int? maxSelectedOptions;

  /// Texto exibido quando a busca não retorna resultados.
  final String noResultsText;

  /// Desabilita o componente.
  final bool disabled;

  /// Largura fixa do componente.
  final double? width;

  /// Variante de tamanho do componente.
  final TrChosenSize size;

  @override
  Widget build(BuildContext context) {
    return TrChosen<T>(
      options: options,
      value: values.isNotEmpty ? values.first : null,
      values: values,
      onChanged: (value) {},
      onMultipleChanged: onChanged,
      placeholder: placeholder,
      multiple: true,
      allowSearch: allowSearch,
      disableSearchThreshold: disableSearchThreshold,
      maxSelectedOptions: maxSelectedOptions,
      noResultsText: noResultsText,
      disabled: disabled,
      width: width,
      size: size,
    );
  }
}
