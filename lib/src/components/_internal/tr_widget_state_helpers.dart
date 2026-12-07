import 'package:flutter/widgets.dart';

/// Constrói um [Set] de valores [WidgetState] a partir de flags interativas comuns.
Set<WidgetState> buildTrWidgetStates({
  bool hovered = false,
  bool focused = false,
  bool pressed = false,
  bool selected = false,
  bool disabled = false,
  bool error = false,
}) {
  return <WidgetState>{
    if (hovered) WidgetState.hovered,
    if (focused) WidgetState.focused,
    if (pressed) WidgetState.pressed,
    if (selected) WidgetState.selected,
    if (disabled) WidgetState.disabled,
    if (error) WidgetState.error,
  };
}

/// Resolve um valor do tipo [T] a partir de [states] usando precedência determinística:
/// `disabled > error > pressed > hovered > focused > selected > defaultValue`.
T resolveTrWidgetState<T>({
  required Set<WidgetState> states,
  required T defaultValue,
  T? disabled,
  T? error,
  T? pressed,
  T? hovered,
  T? focused,
  T? selected,
}) {
  if (states.contains(WidgetState.disabled) && disabled != null) {
    return disabled;
  }
  if (states.contains(WidgetState.error) && error != null) {
    return error;
  }
  if (states.contains(WidgetState.pressed) && pressed != null) {
    return pressed;
  }
  if (states.contains(WidgetState.hovered) && hovered != null) {
    return hovered;
  }
  if (states.contains(WidgetState.focused) && focused != null) {
    return focused;
  }
  if (states.contains(WidgetState.selected) && selected != null) {
    return selected;
  }
  return defaultValue;
}

/// Cria uma [WidgetStateProperty] baseada em [resolveTrWidgetState].
WidgetStateProperty<T> trWidgetStateProperty<T>({
  required T defaultValue,
  T? disabled,
  T? error,
  T? pressed,
  T? hovered,
  T? focused,
  T? selected,
}) {
  return WidgetStateProperty.resolveWith<T>(
    (states) => resolveTrWidgetState<T>(
      states: states,
      defaultValue: defaultValue,
      disabled: disabled,
      error: error,
      pressed: pressed,
      hovered: hovered,
      focused: focused,
      selected: selected,
    ),
  );
}

/// Getters booleanos de conveniência sobre um `Set<WidgetState>`.
extension TrWidgetStatesX on Set<WidgetState> {
  bool get isDisabled => contains(WidgetState.disabled);
  bool get isHovered => contains(WidgetState.hovered);
  bool get isFocused => contains(WidgetState.focused);
  bool get isPressed => contains(WidgetState.pressed);
  bool get isSelected => contains(WidgetState.selected);
  bool get isError => contains(WidgetState.error);
}
