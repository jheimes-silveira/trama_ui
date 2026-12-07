import 'package:flutter/material.dart';
import 'package:trama_ui/src/components/_internal/tr_local_time.dart';
import 'package:trama_ui/src/components/popover/popover.dart';
import 'package:trama_ui/src/components/text_field/tr_text_field.dart';
import 'package:trama_ui/src/components/time_field/tr_time_field_controller.dart';
import 'package:trama_ui/src/components/time_field/tr_time_field_style.dart';
import 'package:trama_ui/src/components/time_picker/time_picker.dart';
import 'package:trama_ui/src/iconography/tr_icon_button.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Entrada de horário que combina digitação textual (`HH:mm` ou `hh:mm AM/PM`),
/// um [TrPopover] hospedando [TrTimePicker] e validação de [FormField] com
/// mensagens de erro localizadas.
class TrTimeField extends StatefulWidget {
  /// Cria um [TrTimeField].
  const TrTimeField({
    this.controller,
    this.initialTime,
    this.hour24 = true,
    this.hourInterval = 1,
    this.minuteInterval = 1,
    this.label,
    this.description,
    this.hint,
    this.style,
    this.onChanged,
    this.validator,
    this.onSaved,
    this.autovalidateMode,
    this.enabled = true,
    this.readOnly = false,
    this.clearable = false,
    this.semanticsLabel,
    super.key,
  });

  /// Controlador externo opcional que gerencia o [TrLocalTime] selecionado.
  final TrTimeFieldController? controller;

  /// Horário inicial opcional quando [controller] é omitido.
  final TrLocalTime? initialTime;

  /// Se deve usar o formato de 24 horas (`true`) ou 12 horas (`false`).
  final bool hour24;

  /// Intervalo de passo de horas encaminhado para [TrTimePicker].
  final int hourInterval;

  /// Intervalo de passo de minutos encaminhado para [TrTimePicker].
  final int minuteInterval;

  /// Rótulo opcional renderizado acima do campo.
  final Widget? label;

  /// Descrição auxiliar opcional renderizada abaixo do campo.
  final Widget? description;

  /// Texto de placeholder opcional (o padrão é `'HH:mm'` ou `'hh:mm AM'`).
  final String? hint;

  /// Sobrescrita opcional de estilo visual. O padrão é [TrTimeFieldStyle.inherit].
  final TrTimeFieldStyle? style;

  /// Chamado quando um horário válido é selecionado ou limpo.
  final ValueChanged<TrLocalTime?>? onChanged;

  /// Validador opcional de formulário invocado após a validação nativa de horário.
  final FormFieldValidator<TrLocalTime>? validator;

  /// Callback opcional de salvamento do formulário.
  final FormFieldSetter<TrLocalTime>? onSaved;

  /// Modo opcional de autovalidação do formulário.
  final AutovalidateMode? autovalidateMode;

  /// Se o campo é interativo.
  final bool enabled;

  /// Se a edição está bloqueada.
  final bool readOnly;

  /// Se um botão de limpeza é exibido quando não vazio.
  final bool clearable;

  /// Rótulo semântico opcional.
  final String? semanticsLabel;

  @override
  State<TrTimeField> createState() => _TrTimeFieldState();
}

class _TrTimeFieldState extends State<TrTimeField> {
  final GlobalKey<FormFieldState<TrLocalTime>> _formFieldKey =
      GlobalKey<FormFieldState<TrLocalTime>>();
  final TrPopoverController _popoverController = TrPopoverController();
  late final TextEditingController _textController;
  TrTimeFieldController? _internalController;
  bool _hasParseError = false;
  bool _didInitializeText = false;

  TrTimeFieldController get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TrTimeFieldController(
        initialTime: widget.initialTime,
      );
    }
    _textController = TextEditingController();
    _effectiveController.addListener(_onTimeControllerChanged);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didInitializeText) {
      _didInitializeText = true;
      final current = _effectiveController.value;
      if (current != null) {
        _textController.text = TrLocalizations.of(context).formatTime(
          current,
          use24HourFormat: widget.hour24,
        );
      }
    }
  }

  @override
  void didUpdateWidget(covariant TrTimeField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_onTimeControllerChanged);
      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      } else {
        _internalController = TrTimeFieldController(
          initialTime: widget.initialTime,
        );
      }
      _effectiveController.addListener(_onTimeControllerChanged);
      _syncTextFromController();
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onTimeControllerChanged);
    _internalController?.dispose();
    _internalController = null;
    _popoverController.dispose();
    _textController.dispose();
    super.dispose();
  }

  void _onTimeControllerChanged() {
    _syncTextFromController();
    _formFieldKey.currentState?.didChange(_effectiveController.value);
  }

  void _syncTextFromController() {
    final current = _effectiveController.value;
    if (current == null) {
      if (!_hasParseError && _textController.text.isNotEmpty) {
        _textController.text = '';
      }
      return;
    }
    final formatted = TrLocalizations.of(context).formatTime(
      current,
      use24HourFormat: widget.hour24,
    );
    if (_textController.text != formatted) {
      _textController.text = formatted;
    }
  }

  TrLocalTime? _tryParseTime(String raw) {
    final trimmed = raw.trim().toUpperCase();
    if (trimmed.isEmpty) {
      return null;
    }
    if (widget.hour24) {
      final match = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(trimmed);
      if (match == null) return null;
      final hour = int.tryParse(match.group(1)!);
      final minute = int.tryParse(match.group(2)!);
      if (hour == null || minute == null) return null;
      try {
        return TrLocalTime(hour, minute);
      } on RangeError {
        return null;
      }
    }

    final match12 = RegExp(
      r'^(\d{1,2}):(\d{2})\s*(AM|PM)$',
    ).firstMatch(trimmed);
    if (match12 == null) return null;
    final hour12 = int.tryParse(match12.group(1)!);
    final minute = int.tryParse(match12.group(2)!);
    final period = match12.group(3)!;
    if (hour12 == null || minute == null || hour12 < 1 || hour12 > 12) {
      return null;
    }
    final hour24 = switch ((hour12, period)) {
      (12, 'AM') => 0,
      (12, 'PM') => 12,
      (final h, 'PM') => h + 12,
      (final h, _) => h,
    };
    try {
      return TrLocalTime(hour24, minute);
    } on RangeError {
      return null;
    }
  }

  void _handleTextChanged(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      setState(() => _hasParseError = false);
      _effectiveController.select(null);
      widget.onChanged?.call(null);
      return;
    }

    final parsed = _tryParseTime(trimmed);
    if (parsed == null) {
      setState(() => _hasParseError = true);
      return;
    }

    setState(() => _hasParseError = false);
    _effectiveController.select(parsed);
    widget.onChanged?.call(parsed);
  }

  void _handlePickerChanged(TrLocalTime time) {
    setState(() => _hasParseError = false);
    _effectiveController.select(time);
    _textController.text = TrLocalizations.of(context).formatTime(
      time,
      use24HourFormat: widget.hour24,
    );
    _formFieldKey.currentState?.didChange(time);
    widget.onChanged?.call(time);
  }

  String? _validate(TrLocalTime? value) {
    final l10n = TrLocalizations.of(context);
    if (_textController.text.trim().isNotEmpty) {
      if (_tryParseTime(_textController.text) == null) {
        return l10n.invalidTimeError;
      }
    } else if (_hasParseError) {
      return l10n.invalidTimeError;
    }
    return widget.validator?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final l10n = TrLocalizations.of(context);
    final effectiveStyle = widget.style ?? TrTimeFieldStyle.inherit(theme);

    return FormField<TrLocalTime>(
      key: _formFieldKey,
      initialValue: _effectiveController.value,
      validator: _validate,
      onSaved: widget.onSaved,
      autovalidateMode: widget.autovalidateMode,
      enabled: widget.enabled,
      builder: (field) {
        final errorWidget = field.errorText == null
            ? null
            : Text(
                field.errorText!,
                style: theme.typography.bodySmall.copyWith(
                  color: theme.colors.error,
                ),
              );

        return TrPopover(
          controller: _popoverController,
          style: effectiveStyle.popoverStyle,
          popoverBuilder: (context, controller) {
            return _TrTimeFieldPickerPopover(
              selectedTime: _effectiveController.value,
              popoverWidth: effectiveStyle.popoverWidth,
              timePickerStyle: effectiveStyle.timePickerStyle,
              hour24: widget.hour24,
              hourInterval: widget.hourInterval,
              minuteInterval: widget.minuteInterval,
              onChanged: _handlePickerChanged,
            );
          },
          child: TrTextField(
            controller: _textController,
            label: widget.label,
            description: widget.description,
            error: errorWidget,
            hint: widget.hint ?? (widget.hour24 ? 'HH:mm' : 'hh:mm AM'),
            style: effectiveStyle.textFieldStyle,
            enabled: widget.enabled,
            readOnly: widget.readOnly,
            clearable: widget.clearable,
            keyboardType: TextInputType.datetime,
            onChanged: _handleTextChanged,
            semanticsLabel: widget.semanticsLabel,
            suffixBuilder: (context, textFieldStyle) {
              return TrIconButton(
                onPressed: widget.enabled && !widget.readOnly
                    ? _popoverController.toggle
                    : null,
                icon: TrIcons.schedule,
                tooltip: l10n.expandLabel,
                color: widget.enabled
                    ? textFieldStyle.iconColor
                    : textFieldStyle.disabledIconColor,
                size: 20,
                visualDensity: VisualDensity.compact,
                style: IconButton.styleFrom(
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  minimumSize: const Size(32, 32),
                  padding: EdgeInsets.zero,
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _TrTimeFieldPickerPopover extends StatefulWidget {
  const _TrTimeFieldPickerPopover({
    required this.selectedTime,
    required this.popoverWidth,
    required this.timePickerStyle,
    required this.hour24,
    required this.hourInterval,
    required this.minuteInterval,
    required this.onChanged,
  });

  final TrLocalTime? selectedTime;
  final double popoverWidth;
  final TrTimePickerStyle timePickerStyle;
  final bool hour24;
  final int hourInterval;
  final int minuteInterval;
  final ValueChanged<TrLocalTime> onChanged;

  @override
  State<_TrTimeFieldPickerPopover> createState() =>
      _TrTimeFieldPickerPopoverState();
}

class _TrTimeFieldPickerPopoverState extends State<_TrTimeFieldPickerPopover> {
  late final TrTimePickerController _pickerController;

  @override
  void initState() {
    super.initState();
    _pickerController = TrTimePickerController(
      initialTime: widget.selectedTime ?? TrLocalTime(0, 0),
    );
  }

  @override
  void didUpdateWidget(covariant _TrTimeFieldPickerPopover oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedTime != oldWidget.selectedTime) {
      _pickerController.setTime(widget.selectedTime ?? TrLocalTime(0, 0));
    }
  }

  @override
  void dispose() {
    _pickerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.popoverWidth,
      child: TrTimePicker(
        controller: _pickerController,
        style: widget.timePickerStyle,
        hour24: widget.hour24,
        hourInterval: widget.hourInterval,
        minuteInterval: widget.minuteInterval,
        onChanged: widget.onChanged,
      ),
    );
  }
}
