import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/checkbox/tr_checkbox.dart';
import 'package:trama_ui/src/components/label/tr_label.dart';
import 'package:trama_ui/src/components/radio/tr_radio.dart';
import 'package:trama_ui/src/components/select_group/tr_select_group_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Modo de seleção para [TrSelectGroup].
enum TrSelectGroupMode {
  /// Seleção única mutuamente exclusiva renderizada com [TrRadio].
  radio,

  /// Seleção múltipla renderizada com [TrCheckbox].
  checkbox,
}

/// Controlador que gerencia os valores selecionados de um [TrSelectGroup].
class TrSelectGroupController<T> extends ValueNotifier<Set<T>> {
  /// Cria um [TrSelectGroupController].
  TrSelectGroupController({
    Set<T>? value,
    this.mode = TrSelectGroupMode.checkbox,
    this.min = 0,
    this.max,
  }) : assert(min >= 0, 'min must be >= 0'),
       assert(max == null || max >= min, 'max must be >= min'),
       super(Set<T>.unmodifiable(value ?? <T>{}));

  /// Cria um controlador configurado para o modo rádio (escolha única).
  factory TrSelectGroupController.radio({T? value}) {
    return TrSelectGroupController<T>(
      value: value != null ? <T>{value} : <T>{},
      mode: TrSelectGroupMode.radio,
      max: 1,
    );
  }

  /// Cria um controlador configurado para o modo checkbox (múltipla escolha).
  factory TrSelectGroupController.checkbox({
    Set<T>? value,
    int min = 0,
    int? max,
  }) {
    return TrSelectGroupController<T>(
      value: value,
      mode: TrSelectGroupMode.checkbox,
      min: min,
      max: max,
    );
  }

  /// Indica se este controlador aplica semântica de rádio ou checkbox.
  final TrSelectGroupMode mode;

  /// Número mínimo de itens selecionados (modo checkbox).
  final int min;

  /// Número máximo opcional de itens selecionados (modo checkbox).
  final int? max;

  /// Retorna `true` quando [item] está atualmente selecionado.
  bool contains(T item) => value.contains(item);

  /// Seleciona [item] respeitando [mode] e [max].
  void select(T item) {
    if (mode == TrSelectGroupMode.radio) {
      if (value.length == 1 && value.contains(item)) return;
      value = Set<T>.unmodifiable(<T>{item});
      return;
    }
    if (value.contains(item)) return;
    if (max != null && value.length >= max!) return;
    value = Set<T>.unmodifiable(<T>{...value, item});
  }

  /// Desmarca [item] respeitando [min].
  void deselect(T item) {
    if (!value.contains(item)) return;
    if (value.length <= min) return;
    final next = Set<T>.of(value)..remove(item);
    value = Set<T>.unmodifiable(next);
  }

  /// Alterna [item] respeitando [mode], [min] e [max].
  void toggle(T item) {
    if (mode == TrSelectGroupMode.radio) {
      select(item);
      return;
    }
    if (value.contains(item)) {
      deselect(item);
    } else {
      select(item);
    }
  }

  /// Limpa todos os itens selecionados quando [min] é `0`.
  void clear() {
    if (min > 0 || value.isEmpty) return;
    value = Set<T>.unmodifiable(<T>{});
  }
}

/// Um item de opção dentro de um [TrSelectGroup].
@immutable
class TrSelectGroupItem<T> {
  /// Cria um [TrSelectGroupItem].
  const TrSelectGroupItem({
    required this.value,
    required this.label,
    this.description,
    this.enabled = true,
  });

  /// Valor de domínio subjacente para este item.
  final T value;

  /// Rótulo primário exibido ao lado do controle de rádio/checkbox.
  final Widget label;

  /// Texto auxiliar secundário opcional exibido abaixo de [label].
  final Widget? description;

  /// Indica se este item individual é interativo.
  final bool enabled;
}

/// Campo de formulário de seleção agrupada com suporte a controles mutuamente exclusivos [TrRadio]
/// ou de seleção múltipla [TrCheckbox] compostos com [TrLabel] e integrados à
/// validação de [Form] do Flutter.
class TrSelectGroup<T> extends FormField<Set<T>> {
  /// Cria um [TrSelectGroup].
  TrSelectGroup({
    required List<TrSelectGroupItem<T>> items,
    TrSelectGroupController<T>? controller,
    Set<T>? initialValue,
    TrSelectGroupMode? mode,
    ValueChanged<Set<T>>? onChanged,
    Widget? label,
    Widget? description,
    Widget? error,
    TrSelectGroupStyle? style,
    String? semanticsLabel,
    super.onSaved,
    super.validator,
    super.autovalidateMode,
    super.enabled = true,
    super.key,
  }) : assert(
         controller == null || initialValue == null,
         'Cannot provide both a controller and an initialValue to TrSelectGroup.',
       ),
       super(
         initialValue: controller != null
             ? controller.value
             : Set<T>.unmodifiable(initialValue ?? <T>{}),
         builder: (FormFieldState<Set<T>> field) {
           final effectiveMode =
               mode ?? controller?.mode ?? TrSelectGroupMode.checkbox;
           return _TrSelectGroupBody<T>(
             field: field,
             items: items,
             controller: controller,
             mode: effectiveMode,
             onChanged: onChanged,
             label: label,
             description: description,
             error: error,
             style: style,
             enabled: enabled,
             semanticsLabel: semanticsLabel,
           );
         },
       );

  /// Cria um [TrSelectGroup] no modo rádio mutuamente exclusivo.
  factory TrSelectGroup.radio({
    required List<TrSelectGroupItem<T>> items,
    TrSelectGroupController<T>? controller,
    T? initialValue,
    ValueChanged<Set<T>>? onChanged,
    Widget? label,
    Widget? description,
    Widget? error,
    TrSelectGroupStyle? style,
    String? semanticsLabel,
    FormFieldSetter<Set<T>>? onSaved,
    FormFieldValidator<Set<T>>? validator,
    AutovalidateMode? autovalidateMode,
    bool enabled = true,
    Key? key,
  }) {
    return TrSelectGroup<T>(
      key: key,
      items: items,
      controller: controller,
      initialValue: controller == null
          ? (initialValue != null ? <T>{initialValue} : <T>{})
          : null,
      mode: TrSelectGroupMode.radio,
      onChanged: onChanged,
      label: label,
      description: description,
      error: error,
      style: style,
      semanticsLabel: semanticsLabel,
      onSaved: onSaved,
      validator: validator,
      autovalidateMode: autovalidateMode,
      enabled: enabled,
    );
  }

  /// Cria um [TrSelectGroup] no modo checkbox de seleção múltipla.
  factory TrSelectGroup.checkbox({
    required List<TrSelectGroupItem<T>> items,
    TrSelectGroupController<T>? controller,
    Set<T>? initialValue,
    ValueChanged<Set<T>>? onChanged,
    Widget? label,
    Widget? description,
    Widget? error,
    TrSelectGroupStyle? style,
    String? semanticsLabel,
    FormFieldSetter<Set<T>>? onSaved,
    FormFieldValidator<Set<T>>? validator,
    AutovalidateMode? autovalidateMode,
    bool enabled = true,
    Key? key,
  }) {
    return TrSelectGroup<T>(
      key: key,
      items: items,
      controller: controller,
      initialValue: controller == null ? initialValue : null,
      mode: TrSelectGroupMode.checkbox,
      onChanged: onChanged,
      label: label,
      description: description,
      error: error,
      style: style,
      semanticsLabel: semanticsLabel,
      onSaved: onSaved,
      validator: validator,
      autovalidateMode: autovalidateMode,
      enabled: enabled,
    );
  }
}

class _TrSelectGroupBody<T> extends StatefulWidget {
  const _TrSelectGroupBody({
    required this.field,
    required this.items,
    required this.mode,
    required this.enabled,
    this.controller,
    this.onChanged,
    this.label,
    this.description,
    this.error,
    this.style,
    this.semanticsLabel,
  });

  final FormFieldState<Set<T>> field;
  final List<TrSelectGroupItem<T>> items;
  final TrSelectGroupController<T>? controller;
  final TrSelectGroupMode mode;
  final ValueChanged<Set<T>>? onChanged;
  final Widget? label;
  final Widget? description;
  final Widget? error;
  final TrSelectGroupStyle? style;
  final bool enabled;
  final String? semanticsLabel;

  @override
  State<_TrSelectGroupBody<T>> createState() => _TrSelectGroupBodyState<T>();
}

class _TrSelectGroupBodyState<T> extends State<_TrSelectGroupBody<T>> {
  TrSelectGroupController<T>? _internalController;

  TrSelectGroupController<T> get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TrSelectGroupController<T>(
        value: widget.field.value,
        mode: widget.mode,
      );
    }
    _effectiveController.addListener(_onControllerChanged);
  }

  @override
  void didUpdateWidget(covariant _TrSelectGroupBody<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_onControllerChanged);

      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      } else {
        _internalController = TrSelectGroupController<T>(
          value: widget.field.value,
          mode: widget.mode,
        );
      }
      _effectiveController.addListener(_onControllerChanged);
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onControllerChanged);
    _internalController?.dispose();
    _internalController = null;
    super.dispose();
  }

  void _onControllerChanged() {
    final current = _effectiveController.value;
    if (!setEquals(widget.field.value, current)) {
      widget.field.didChange(current);
    }
    if (mounted) {
      setState(() {});
    }
  }

  void _handleToggle(T item) {
    if (!widget.enabled) return;
    final before = _effectiveController.value;
    _effectiveController.toggle(item);
    final after = _effectiveController.value;
    if (!setEquals(before, after)) {
      widget.field.didChange(after);
      widget.onChanged?.call(after);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrSelectGroupStyle.inherit(theme);
    final selected = _effectiveController.value;
    final Widget? resolvedError =
        widget.error ??
        (widget.field.errorText != null
            ? Text(
                widget.field.errorText!,
                style: effectiveStyle.errorTextStyle,
              )
            : null);
    final hasError = resolvedError != null;

    final children = <Widget>[];
    for (var i = 0; i < widget.items.length; i++) {
      final item = widget.items[i];
      final itemEnabled = widget.enabled && item.enabled;

      if (widget.mode == TrSelectGroupMode.radio) {
        final T? groupValue = selected.isEmpty ? null : selected.first;
        children.add(
          TrRadio<T>(
            value: item.value,
            groupValue: groupValue,
            enabled: itemEnabled,
            label: item.label,
            description: item.description,
            style: effectiveStyle.radioStyle,
            onChanged: itemEnabled ? _handleToggle : null,
          ),
        );
      } else {
        children.add(
          TrCheckbox(
            value: selected.contains(item.value),
            enabled: itemEnabled,
            label: item.label,
            description: item.description,
            style: effectiveStyle.checkboxStyle,
            onChanged: itemEnabled ? (_) => _handleToggle(item.value) : null,
          ),
        );
      }

      if (i < widget.items.length - 1) {
        children.add(SizedBox(height: effectiveStyle.itemSpacing));
      }
    }

    final Widget group = Semantics(
      container: true,
      label: widget.semanticsLabel,
      enabled: widget.enabled,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );

    if (widget.label == null && widget.description == null && !hasError) {
      return group;
    }

    final TrLabelState labelState = !widget.enabled
        ? TrLabelState.disabled
        : (hasError ? TrLabelState.error : TrLabelState.normal);

    return TrLabel(
      axis: TrLabelAxis.vertical,
      state: labelState,
      label: widget.label,
      description: widget.description,
      error: resolvedError,
      style: effectiveStyle.labelStyle,
      expands: true,
      child: group,
    );
  }
}
