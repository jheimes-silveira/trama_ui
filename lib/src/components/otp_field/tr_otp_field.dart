import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/src/components/label/label.dart';
import 'package:trama_ui/src/components/otp_field/tr_otp_field_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Campo de entrada segmentado de senha de uso único (OTP) com suporte a
/// [length] configurável (padrão 6), filtragem apenas numérica por padrão,
/// distribuição automática de código completo colado, navegação por teclado
/// (backspace e setas) e callback [onCompleted].
class TrOtpField extends StatefulWidget {
  /// Cria um [TrOtpField].
  const TrOtpField({
    this.length = 6,
    this.initialValue,
    this.onChanged,
    this.onCompleted,
    this.enabled = true,
    this.obscureText = false,
    this.numericOnly = true,
    this.inputFormatters,
    this.keyboardType,
    this.autofocus = false,
    this.label,
    this.description,
    this.error,
    this.style,
    this.semanticsLabel,
    super.key,
  }) : assert(length > 0, 'length must be positive');

  /// Número de espaços para dígitos OTP. O padrão é `6`.
  final int length;

  /// Código OTP inicial opcional distribuído entre os espaços.
  final String? initialValue;

  /// Chamado sempre que o código OTP concatenado muda.
  final ValueChanged<String>? onChanged;

  /// Chamado uma vez quando todos os [length] espaços são preenchidos com um código completo.
  final ValueChanged<String>? onCompleted;

  /// Indica se os espaços OTP aceitam entrada do usuário.
  final bool enabled;

  /// Indica se os caracteres digitados devem ser ocultados.
  final bool obscureText;

  /// Quando `true` (padrão), rejeita todos os caracteres não numéricos via
  /// [FilteringTextInputFormatter.digitsOnly] e sanitização ao colar.
  final bool numericOnly;

  /// [TextInputFormatter]s opcionais adicionais aplicados a cada espaço.
  final List<TextInputFormatter>? inputFormatters;

  /// Sobrescrita opcional do tipo de teclado. O padrão é [TextInputType.number]
  /// quando [numericOnly] é `true`, caso contrário [TextInputType.text].
  final TextInputType? keyboardType;

  /// Indica se o primeiro espaço solicita foco automaticamente ao ser montado.
  final bool autofocus;

  /// Widget de rótulo opcional exibido acima dos espaços OTP.
  final Widget? label;

  /// Texto auxiliar opcional exibido abaixo dos espaços OTP.
  final Widget? description;

  /// Widget de erro de validação opcional exibido abaixo de [description].
  final Widget? error;

  /// Sobrescrita opcional de estilo visual. O padrão é [TrOtpFieldStyle.inherit].
  final TrOtpFieldStyle? style;

  /// Rótulo de acessibilidade opcional anunciado por leitores de tela.
  final String? semanticsLabel;

  @override
  State<TrOtpField> createState() => _TrOtpFieldState();
}

class _TrOtpFieldState extends State<TrOtpField> {
  static final RegExp _nonDigits = RegExp(r'[^0-9]');

  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;
  String _lastValue = '';
  String? _lastCompletedValue;
  bool _isUpdatingProgrammatically = false;

  @override
  void initState() {
    super.initState();
    _initSlots();
    if (widget.initialValue != null && widget.initialValue!.isNotEmpty) {
      _applyInitialValue(widget.initialValue!);
    }
  }

  void _initSlots() {
    _controllers = List<TextEditingController>.generate(
      widget.length,
      (_) => TextEditingController(),
    );
    _focusNodes = List<FocusNode>.generate(widget.length, (index) {
      final node = FocusNode(
        onKeyEvent: (node, event) => _handleKeyEvent(index, event),
      );
      node.addListener(_handleFocusChanged);
      return node;
    });
  }

  void _disposeSlots() {
    for (final node in _focusNodes) {
      node.removeListener(_handleFocusChanged);
      node.dispose();
    }
    for (final controller in _controllers) {
      controller.dispose();
    }
  }

  @override
  void didUpdateWidget(covariant TrOtpField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.length != oldWidget.length) {
      _disposeSlots();
      _lastValue = '';
      _lastCompletedValue = null;
      _initSlots();
      if (widget.initialValue != null && widget.initialValue!.isNotEmpty) {
        _applyInitialValue(widget.initialValue!);
      }
    }
  }

  @override
  void dispose() {
    _disposeSlots();
    super.dispose();
  }

  void _handleFocusChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  String _sanitize(String raw) {
    if (widget.numericOnly) {
      return raw.replaceAll(_nonDigits, '');
    }
    return raw;
  }

  void _applyInitialValue(String raw) {
    final sanitized = _sanitize(raw);
    _isUpdatingProgrammatically = true;
    for (var i = 0; i < widget.length; i++) {
      _controllers[i].text = i < sanitized.length ? sanitized[i] : '';
    }
    _isUpdatingProgrammatically = false;
    _lastValue = _currentCode;
  }

  String get _currentCode => _controllers.map((c) => c.text).join();

  bool get _isComplete =>
      _controllers.every((c) => c.text.length == 1) &&
      _currentCode.length == widget.length;

  void _notifyIfChanged() {
    final code = _currentCode;
    if (code != _lastValue) {
      _lastValue = code;
      widget.onChanged?.call(code);
    }
    if (_isComplete) {
      if (_lastCompletedValue != code) {
        _lastCompletedValue = code;
        widget.onCompleted?.call(code);
      }
    } else {
      _lastCompletedValue = null;
    }
  }

  void _handleSlotChanged(int index, String raw) {
    if (_isUpdatingProgrammatically || !widget.enabled) return;

    final sanitized = _sanitize(raw);
    if (sanitized.isEmpty) {
      if (_controllers[index].text.isNotEmpty) {
        _isUpdatingProgrammatically = true;
        _controllers[index].clear();
        _isUpdatingProgrammatically = false;
      }
      _notifyIfChanged();
      return;
    }

    if (sanitized.length > 1) {
      // Entrada de múltiplos caracteres (colar): distribui entre os espaços.
      _isUpdatingProgrammatically = true;
      final startIndex = sanitized.length >= widget.length ? 0 : index;
      var lastFilledIndex = startIndex;
      for (var offset = 0; offset < sanitized.length; offset++) {
        final target = startIndex + offset;
        if (target >= widget.length) break;
        final char = sanitized[offset];
        _controllers[target].value = TextEditingValue(
          text: char,
          selection: const TextSelection.collapsed(offset: 1),
        );
        lastFilledIndex = target;
      }
      _isUpdatingProgrammatically = false;

      final nextFocus = lastFilledIndex + 1 < widget.length
          ? lastFilledIndex + 1
          : widget.length - 1;
      _focusNodes[nextFocus].requestFocus();
      _notifyIfChanged();
      return;
    }

    // Único caractere válido inserido.
    if (_controllers[index].text != sanitized) {
      _isUpdatingProgrammatically = true;
      _controllers[index].value = TextEditingValue(
        text: sanitized,
        selection: const TextSelection.collapsed(offset: 1),
      );
      _isUpdatingProgrammatically = false;
    }

    if (index + 1 < widget.length) {
      _focusNodes[index + 1].requestFocus();
    }
    _notifyIfChanged();
  }

  KeyEventResult _handleKeyEvent(int index, KeyEvent event) {
    if (!widget.enabled || event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.backspace) {
      if (_controllers[index].text.isEmpty && index > 0) {
        _isUpdatingProgrammatically = true;
        _controllers[index - 1].clear();
        _isUpdatingProgrammatically = false;
        _focusNodes[index - 1].requestFocus();
        _notifyIfChanged();
        return KeyEventResult.handled;
      }
    } else if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
      if (index > 0) {
        _focusNodes[index - 1].requestFocus();
        return KeyEventResult.handled;
      }
    } else if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
      if (index + 1 < widget.length) {
        _focusNodes[index + 1].requestFocus();
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrOtpFieldStyle.inherit(theme);
    final hasError = widget.error != null && widget.enabled;
    final formatters = <TextInputFormatter>[
      if (widget.numericOnly) FilteringTextInputFormatter.digitsOnly,
      ...?widget.inputFormatters,
    ];
    final effectiveKeyboardType = widget.keyboardType ??
        (widget.numericOnly ? TextInputType.number : TextInputType.text);

    final slots = Semantics(
      container: true,
      enabled: widget.enabled,
      label: widget.semanticsLabel,
      child: Wrap(
        spacing: effectiveStyle.spacing,
        runSpacing: effectiveStyle.spacing,
        children: List<Widget>.generate(widget.length, (index) {
          final isFocused = _focusNodes[index].hasFocus && widget.enabled;
          final borderColor = !widget.enabled
              ? effectiveStyle.disabledBorderColor
              : hasError
                  ? effectiveStyle.errorBorderColor
                  : isFocused
                      ? effectiveStyle.focusedBorderColor
                      : effectiveStyle.borderColor;
          final borderWidth = isFocused
              ? effectiveStyle.focusedBorderWidth
              : effectiveStyle.borderWidth;

          return SizedBox(
            width: effectiveStyle.boxWidth,
            height: effectiveStyle.boxHeight,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: widget.enabled
                    ? effectiveStyle.backgroundColor
                    : effectiveStyle.disabledBackgroundColor,
                borderRadius: effectiveStyle.borderRadius,
                border: borderWidth > 0
                    ? Border.all(
                        color: borderColor,
                        width: borderWidth,
                      )
                    : null,
              ),
              child: Center(
                child: TextField(
                  controller: _controllers[index],
                  focusNode: _focusNodes[index],
                  enabled: widget.enabled,
                  autofocus: widget.autofocus && index == 0,
                  obscureText: widget.obscureText,
                  keyboardType: effectiveKeyboardType,
                  textAlign: TextAlign.center,
                  textInputAction: index + 1 < widget.length
                      ? TextInputAction.next
                      : TextInputAction.done,
                  inputFormatters: formatters,
                  cursorColor: effectiveStyle.cursorColor,
                  style: widget.enabled
                      ? effectiveStyle.textStyle
                      : effectiveStyle.disabledTextStyle,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    counterText: '',
                  ),
                  onChanged: (value) => _handleSlotChanged(index, value),
                ),
              ),
            ),
          );
        }),
      ),
    );

    if (widget.label == null &&
        widget.description == null &&
        widget.error == null) {
      return slots;
    }

    return TrLabel(
      axis: TrLabelAxis.vertical,
      state: !widget.enabled
          ? TrLabelState.disabled
          : hasError
              ? TrLabelState.error
              : TrLabelState.normal,
      label: widget.label,
      description: widget.description,
      error: widget.error,
      style: effectiveStyle.labelStyle,
      child: slots,
    );
  }
}
