import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/_internal/tr_local_date.dart';
import 'package:trama_ui/src/components/calendar/calendar.dart';
import 'package:trama_ui/src/components/date_field/tr_date_field_controller.dart';
import 'package:trama_ui/src/components/date_field/tr_date_field_style.dart';
import 'package:trama_ui/src/components/popover/popover.dart';
import 'package:trama_ui/src/components/text_field/tr_text_field.dart';
import 'package:trama_ui/src/iconography/tr_icon_button.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Campo de data que combina entrada textual localizada (`dd/MM/yyyy` em `pt_BR`,
/// `MM/dd/yyyy` em `en`), um [TrPopover] contendo [TrCalendar] e validação de
/// [FormField] com mensagens de erro localizadas.
class TrDateField extends StatefulWidget {
  /// Cria um [TrDateField].
  const TrDateField({
    this.controller,
    this.initialDate,
    this.start,
    this.end,
    this.today,
    this.selectableDayPredicate,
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

  /// Controlador externo opcional que gerencia a [TrLocalDate] selecionada.
  final TrDateFieldController? controller;

  /// Data inicial opcional quando [controller] é omitido.
  final TrLocalDate? initialDate;

  /// Data mínima selecionável opcional (inclusiva).
  final TrLocalDate? start;

  /// Data máxima selecionável opcional (inclusiva).
  final TrLocalDate? end;

  /// Data de referência fixa opcional destacada no [TrCalendar].
  final TrLocalDate? today;

  /// Predicado opcional para desabilitar dias individuais do calendário.
  final TrCalendarDayPredicate? selectableDayPredicate;

  /// Rótulo opcional renderizado acima do campo.
  final Widget? label;

  /// Descrição auxiliar opcional renderizada abaixo do campo.
  final Widget? description;

  /// Texto de placeholder opcional (usa o padrão de data localizado por padrão).
  final String? hint;

  /// Sobrescrita opcional de estilo visual. Usa [TrDateFieldStyle.inherit] por padrão.
  final TrDateFieldStyle? style;

  /// Chamado quando uma data válida é selecionada ou limpa.
  final ValueChanged<TrLocalDate?>? onChanged;

  /// Validador de formulário opcional invocado após a validação interna do calendário.
  final FormFieldValidator<TrLocalDate>? validator;

  /// Callback opcional ao salvar o formulário.
  final FormFieldSetter<TrLocalDate>? onSaved;

  /// Modo opcional de autovalidação do formulário.
  final AutovalidateMode? autovalidateMode;

  /// Indica se o campo é interativo.
  final bool enabled;

  /// Indica se a edição está bloqueada.
  final bool readOnly;

  /// Indica se um botão de limpar é exibido quando o campo não está vazio.
  final bool clearable;

  /// Rótulo semântico opcional.
  final String? semanticsLabel;

  @override
  State<TrDateField> createState() => _TrDateFieldState();
}

class _TrDateFieldState extends State<TrDateField> {
  final GlobalKey<FormFieldState<TrLocalDate>> _formFieldKey =
      GlobalKey<FormFieldState<TrLocalDate>>();
  final TrPopoverController _popoverController = TrPopoverController();
  late final TextEditingController _textController;
  TrDateFieldController? _internalController;
  bool _hasParseError = false;
  bool _hasRangeError = false;
  bool _didInitializeText = false;

  TrDateFieldController get _effectiveController =>
      widget.controller ?? _internalController!;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TrDateFieldController(
        initialDate: widget.initialDate,
      );
    }
    _textController = TextEditingController();
    _effectiveController.addListener(_onDateControllerChanged);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didInitializeText) {
      _didInitializeText = true;
      final current = _effectiveController.value;
      if (current != null) {
        _textController.text = TrLocalizations.of(context).formatDate(current);
      }
    }
  }

  @override
  void didUpdateWidget(covariant TrDateField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_onDateControllerChanged);
      if (widget.controller != null) {
        _internalController?.dispose();
        _internalController = null;
      } else {
        _internalController = TrDateFieldController(
          initialDate: widget.initialDate,
        );
      }
      _effectiveController.addListener(_onDateControllerChanged);
      _syncTextFromController();
    }
  }

  @override
  void dispose() {
    _effectiveController.removeListener(_onDateControllerChanged);
    _internalController?.dispose();
    _internalController = null;
    _popoverController.dispose();
    _textController.dispose();
    super.dispose();
  }

  void _onDateControllerChanged() {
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
    final formatted = TrLocalizations.of(context).formatDate(current);
    if (_textController.text != formatted) {
      _textController.text = formatted;
    }
  }

  TrLocalDate? _tryParseLocalizedDate(String raw, TrLocalizations l10n) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    final parts = trimmed.split('/');
    if (parts.length != 3) {
      return null;
    }
    final p0 = int.tryParse(parts[0]);
    final p1 = int.tryParse(parts[1]);
    final p2 = int.tryParse(parts[2]);
    if (p0 == null || p1 == null || p2 == null || parts[2].length != 4) {
      return null;
    }

    final isMonthFirst = l10n.dateFormatPattern.startsWith('MM');
    final int day = isMonthFirst ? p1 : p0;
    final int month = isMonthFirst ? p0 : p1;
    final int year = p2;

    try {
      return TrLocalDate(year, month, day);
    } on RangeError {
      return null;
    }
  }

  bool _isInRange(TrLocalDate date) {
    if (widget.start != null && date < widget.start!) {
      return false;
    }
    if (widget.end != null && date > widget.end!) {
      return false;
    }
    if (widget.selectableDayPredicate != null &&
        !widget.selectableDayPredicate!(date)) {
      return false;
    }
    return true;
  }

  void _handleTextChanged(String raw) {
    final l10n = TrLocalizations.of(context);
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      setState(() {
        _hasParseError = false;
        _hasRangeError = false;
      });
      _effectiveController.select(null);
      widget.onChanged?.call(null);
      return;
    }

    final parsed = _tryParseLocalizedDate(trimmed, l10n);
    if (parsed == null) {
      setState(() {
        _hasParseError = true;
        _hasRangeError = false;
      });
      return;
    }

    if (!_isInRange(parsed)) {
      setState(() {
        _hasParseError = false;
        _hasRangeError = true;
      });
      return;
    }

    setState(() {
      _hasParseError = false;
      _hasRangeError = false;
    });
    _effectiveController.select(parsed);
    widget.onChanged?.call(parsed);
  }

  void _handleCalendarSelect(TrLocalDate date) {
    setState(() {
      _hasParseError = false;
      _hasRangeError = false;
    });
    _effectiveController.select(date);
    _textController.text = TrLocalizations.of(context).formatDate(date);
    _formFieldKey.currentState?.didChange(date);
    widget.onChanged?.call(date);
    _popoverController.hide();
  }

  String? _validate(TrLocalDate? value) {
    final l10n = TrLocalizations.of(context);
    if (_textController.text.trim().isNotEmpty) {
      final parsed = _tryParseLocalizedDate(_textController.text, l10n);
      if (parsed == null) {
        return l10n.invalidDateError;
      }
      if (!_isInRange(parsed)) {
        return l10n.dateOutOfRangeError;
      }
    } else if (_hasParseError) {
      return l10n.invalidDateError;
    } else if (_hasRangeError) {
      return l10n.dateOutOfRangeError;
    }
    return widget.validator?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final l10n = TrLocalizations.of(context);
    final effectiveStyle = widget.style ?? TrDateFieldStyle.inherit(theme);

    return FormField<TrLocalDate>(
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
            return _TrDateFieldCalendarPopover(
              selectedDate: _effectiveController.value,
              today: widget.today,
              start: widget.start,
              end: widget.end,
              selectableDayPredicate: widget.selectableDayPredicate,
              popoverWidth: effectiveStyle.popoverWidth,
              calendarStyle: effectiveStyle.calendarStyle,
              onDayPressed: _handleCalendarSelect,
            );
          },
          child: TrTextField(
            controller: _textController,
            label: widget.label,
            description: widget.description,
            error: errorWidget,
            hint: widget.hint ?? l10n.dateFormatPattern,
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
                icon: TrIcons.calendar,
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

class _TrDateFieldCalendarPopover extends StatefulWidget {
  const _TrDateFieldCalendarPopover({
    required this.selectedDate,
    required this.today,
    required this.start,
    required this.end,
    required this.selectableDayPredicate,
    required this.popoverWidth,
    required this.calendarStyle,
    required this.onDayPressed,
  });

  final TrLocalDate? selectedDate;
  final TrLocalDate? today;
  final TrLocalDate? start;
  final TrLocalDate? end;
  final TrCalendarDayPredicate? selectableDayPredicate;
  final double popoverWidth;
  final TrCalendarStyle calendarStyle;
  final ValueChanged<TrLocalDate> onDayPressed;

  @override
  State<_TrDateFieldCalendarPopover> createState() =>
      _TrDateFieldCalendarPopoverState();
}

class _TrDateFieldCalendarPopoverState
    extends State<_TrDateFieldCalendarPopover> {
  late TrSingleCalendarController _calendarController;

  TrSingleCalendarController _createController({TrLocalDate? displayedMonth}) {
    return TrCalendarController.date(
      initialDate: widget.selectedDate,
      initialMonth: displayedMonth ?? widget.selectedDate ?? widget.today,
      start: widget.start,
      end: widget.end,
      selectableDayPredicate: widget.selectableDayPredicate,
    );
  }

  @override
  void initState() {
    super.initState();
    _calendarController = _createController();
  }

  @override
  void didUpdateWidget(covariant _TrDateFieldCalendarPopover oldWidget) {
    super.didUpdateWidget(oldWidget);
    final constraintsChanged =
        widget.start != oldWidget.start ||
        widget.end != oldWidget.end ||
        widget.selectableDayPredicate != oldWidget.selectableDayPredicate;
    if (constraintsChanged) {
      final previousMonth = _calendarController.displayedMonth;
      _calendarController.dispose();
      _calendarController = _createController(displayedMonth: previousMonth);
      return;
    }

    if (widget.selectedDate != oldWidget.selectedDate &&
        _calendarController.value != widget.selectedDate) {
      final nextDate = widget.selectedDate;
      if (nextDate == null) {
        _calendarController.clear();
      } else {
        _calendarController.select(nextDate);
        _calendarController.setDisplayedMonth(nextDate);
      }
    }
  }

  @override
  void dispose() {
    _calendarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.popoverWidth,
      child: TrCalendar(
        controller: _calendarController,
        style: widget.calendarStyle,
        today: widget.today,
        start: widget.start,
        end: widget.end,
        selectableDayPredicate: widget.selectableDayPredicate,
        onDayPressed: widget.onDayPressed,
      ),
    );
  }
}
