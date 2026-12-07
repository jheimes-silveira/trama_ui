import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/select_tile_group/tr_select_tile_group_style.dart';
import 'package:trama_ui/src/components/tile/tile.dart';
import 'package:trama_ui/src/components/tile_group/tile_group.dart';
import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Controlador que gerencia os valores selecionados de um [TrSelectTileGroup].
class TrSelectTileGroupController<T> extends ChangeNotifier {
  /// Cria um [TrSelectTileGroupController].
  ///
  /// Quando [multiSelect] é `false`, no máximo o primeiro elemento de [initialValue]
  /// é mantido.
  TrSelectTileGroupController({
    Set<T>? initialValue,
    this.multiSelect = false,
  }) : _value = _normalizeInitial(initialValue, multiSelect);

  /// Cria um controlador de seleção única (rádio).
  TrSelectTileGroupController.radio({T? initialValue})
    : multiSelect = false,
      _value = initialValue == null ? <T>{} : <T>{initialValue};

  /// Cria um controlador de seleção múltipla.
  TrSelectTileGroupController.multi({Set<T>? initialValue})
    : multiSelect = true,
      _value = initialValue == null ? <T>{} : Set<T>.of(initialValue);

  /// Indica se múltiplas opções podem ser selecionadas simultaneamente.
  final bool multiSelect;

  Set<T> _value;

  static Set<T> _normalizeInitial<T>(Set<T>? initial, bool multiSelect) {
    if (initial == null || initial.isEmpty) {
      return <T>{};
    }
    if (multiSelect) {
      return Set<T>.of(initial);
    }
    return <T>{initial.first};
  }

  /// Visão não modificável dos valores atualmente selecionados.
  Set<T> get value => UnmodifiableSetView<T>(_value);

  /// Retorna `true` se [item] estiver atualmente selecionado.
  bool contains(T item) => _value.contains(item);

  /// Seleciona ou alterna [item].
  ///
  /// No modo de seleção única (`multiSelect == false`), selecionar [item]
  /// substitui a seleção anterior por `{item}`. Quando [selected] é `false`,
  /// [item] é removido se estiver presente.
  ///
  /// No modo de seleção múltipla (`multiSelect == true`), omitir [selected]
  /// alterna [item]; passar `true`/`false` define sua pertinência explicitamente.
  void select(T item, [bool? selected]) {
    final next = Set<T>.of(_value);
    if (multiSelect) {
      final shouldSelect = selected ?? !next.contains(item);
      if (shouldSelect) {
        next.add(item);
      } else {
        next.remove(item);
      }
    } else {
      final shouldSelect = selected ?? true;
      if (shouldSelect) {
        next
          ..clear()
          ..add(item);
      } else {
        next.remove(item);
      }
    }

    if (setEquals(_value, next)) {
      return;
    }
    _value = next;
    notifyListeners();
  }

  /// Substitui todo o conjunto selecionado por [newValue].
  void update(Set<T> newValue) {
    final normalized = _normalizeInitial(newValue, multiSelect);
    if (setEquals(_value, normalized)) {
      return;
    }
    _value = normalized;
    notifyListeners();
  }

  /// Limpa todos os valores selecionados.
  void clear() {
    if (_value.isEmpty) {
      return;
    }
    _value = <T>{};
    notifyListeners();
  }
}

/// Descritor de opção renderizado como um tile selecionável dentro de [TrSelectTileGroup].
@immutable
class TrSelectTile<T> {
  /// Cria um [TrSelectTile].
  const TrSelectTile({
    required this.value,
    required this.title,
    this.subtitle,
    this.details,
    this.prefix,
    this.suffix,
    this.checkedIcon,
    this.uncheckedIcon,
    this.enabled = true,
    this.semanticsLabel,
  });

  /// Valor lógico representado por este tile.
  final T value;

  /// Widget de rótulo primário.
  final Widget title;

  /// Linha secundária opcional exibida abaixo de [title].
  final Widget? subtitle;

  /// Widget opcional de metadados no final.
  final Widget? details;

  /// Widget inicial opcional de ícone/avatar.
  final Widget? prefix;

  /// Widget final personalizado opcional que substitui o indicador de marcação padrão.
  final Widget? suffix;

  /// Ícone personalizado opcional exibido quando selecionado.
  final Widget? checkedIcon;

  /// Ícone personalizado opcional exibido quando não selecionado.
  final Widget? uncheckedIcon;

  /// Indica se esta opção aceita interação do usuário.
  final bool enabled;

  /// Rótulo acessível opcional para esta opção.
  final String? semanticsLabel;
}

/// Lista agrupada de [TrTile]s selecionáveis com suporte a seleção única ou múltipla,
/// [TrSelectTileGroupController] externo e validação via [FormField].
class TrSelectTileGroup<T> extends StatefulWidget {
  /// Cria um [TrSelectTileGroup].
  const TrSelectTileGroup({
    required this.children,
    this.controller,
    this.initialValue,
    this.multiSelect = false,
    this.onChange,
    this.enabled = true,
    this.label,
    this.description,
    this.error,
    this.showDividers = true,
    this.validator,
    this.onSaved,
    this.autovalidateMode = AutovalidateMode.disabled,
    this.style,
    this.semanticsLabel,
    super.key,
  });

  /// Definições ordenadas de tiles selecionáveis.
  final List<TrSelectTile<T>> children;

  /// Controlador externo opcional que gerencia os valores selecionados.
  final TrSelectTileGroupController<T>? controller;

  /// Valores iniciais selecionados usados quando [controller] não é fornecido.
  final Set<T>? initialValue;

  /// Indica se múltiplos tiles podem ser selecionados simultaneamente ao usar um
  /// controlador interno.
  final bool multiSelect;

  /// Callback invocado sempre que o conjunto selecionado muda por interação do usuário.
  final ValueChanged<Set<T>>? onChange;

  /// Indica se o grupo como um todo aceita interação do usuário.
  final bool enabled;

  /// Rótulo opcional renderizado acima do contêiner do grupo.
  final Widget? label;

  /// Texto auxiliar opcional renderizado abaixo do contêiner do grupo.
  final Widget? description;

  /// Widget de erro explícito opcional que substitui o erro de validação do [FormField].
  final Widget? error;

  /// Indica se [TrDivider]s são inseridos entre tiles adjacentes.
  final bool showDividers;

  /// [FormFieldValidator] opcional para integração com [Form].
  final FormFieldValidator<Set<T>>? validator;

  /// [FormFieldSetter] opcional para integração com [Form].
  final FormFieldSetter<Set<T>>? onSaved;

  /// Controla quando [validator] é avaliado dentro de um [Form].
  final AutovalidateMode autovalidateMode;

  /// Substituição opcional de estilo. Por padrão usa [TrSelectTileGroupStyle.inherit].
  final TrSelectTileGroupStyle? style;

  /// Rótulo acessível opcional que descreve o grupo selecionável.
  final String? semanticsLabel;

  @override
  State<TrSelectTileGroup<T>> createState() => _TrSelectTileGroupState<T>();
}

class _TrSelectTileGroupState<T> extends State<TrSelectTileGroup<T>> {
  TrSelectTileGroupController<T>? _internalController;
  final GlobalKey<FormFieldState<Set<T>>> _formFieldKey =
      GlobalKey<FormFieldState<Set<T>>>();

  TrSelectTileGroupController<T> get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TrSelectTileGroupController<T>(
        initialValue: widget.initialValue,
        multiSelect: widget.multiSelect,
      );
    }
    _effectiveController.addListener(_handleControllerChanged);
  }

  @override
  void didUpdateWidget(covariant TrSelectTileGroup<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      (oldWidget.controller ?? _internalController)?.removeListener(
        _handleControllerChanged,
      );
      if (widget.controller == null) {
        _internalController ??= TrSelectTileGroupController<T>(
          initialValue: widget.initialValue,
          multiSelect: widget.multiSelect,
        );
      } else {
        _internalController?.dispose();
        _internalController = null;
      }
      _effectiveController.addListener(_handleControllerChanged);
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_handleControllerChanged);
    _internalController?.dispose();
    super.dispose();
  }

  void _handleControllerChanged() {
    _formFieldKey.currentState?.didChange(_effectiveController.value);
    if (mounted) {
      setState(() {});
    }
  }

  void _handleSelect(TrSelectTile<T> tile) {
    if (!widget.enabled || !tile.enabled) {
      return;
    }
    final previous = Set<T>.of(_effectiveController.value);
    _effectiveController.select(tile.value);
    final current = _effectiveController.value;
    if (!setEquals(previous, current)) {
      widget.onChange?.call(current);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle =
        widget.style ?? TrSelectTileGroupStyle.inherit(theme);

    return FormField<Set<T>>(
      key: _formFieldKey,
      initialValue: _effectiveController.value,
      validator: widget.validator,
      onSaved: widget.onSaved,
      enabled: widget.enabled,
      autovalidateMode: widget.autovalidateMode,
      builder: (field) {
        final effectiveError =
            widget.error ??
            (field.errorText != null ? Text(field.errorText!) : null);

        return TrTileGroup(
          style: effectiveStyle.tileGroupStyle,
          label: widget.label,
          description: widget.description,
          error: effectiveError,
          showDividers: widget.showDividers,
          semanticsLabel: widget.semanticsLabel,
          children: widget.children.map((tile) {
            final isSelected = _effectiveController.contains(tile.value);
            final isItemEnabled = widget.enabled && tile.enabled;

            final Widget? trailing =
                tile.suffix ??
                (isSelected
                    ? (tile.checkedIcon ??
                          TrIcon(
                            TrIcons.check,
                            size: effectiveStyle.checkIconSize,
                            color: isItemEnabled
                                ? effectiveStyle.checkIconColor
                                : effectiveStyle.disabledCheckIconColor,
                          ))
                    : tile.uncheckedIcon);

            return TrTile(
              title: tile.title,
              subtitle: tile.subtitle,
              details: tile.details,
              prefix: tile.prefix,
              suffix: trailing,
              enabled: isItemEnabled,
              selected: isSelected,
              checked: isSelected,
              style: effectiveStyle.tileStyle,
              semanticsLabel: tile.semanticsLabel,
              onPress: isItemEnabled ? () => _handleSelect(tile) : null,
            );
          }).toList(),
        );
      },
    );
  }
}
