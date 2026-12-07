import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/focused_outline/focused_outline.dart';
import 'package:trama_ui/src/components/label/label.dart';
import 'package:trama_ui/src/components/slider/tr_slider_controller.dart';
import 'package:trama_ui/src/components/slider/tr_slider_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

class _SliderIncreaseIntent extends Intent {
  const _SliderIncreaseIntent();
}

class _SliderDecreaseIntent extends Intent {
  const _SliderDecreaseIntent();
}

class _SliderMinIntent extends Intent {
  const _SliderMinIntent();
}

class _SliderMaxIntent extends Intent {
  const _SliderMaxIntent();
}

/// Um controle deslizante contínuo ou com passos que suporta limitação estrita
/// em `[min..max]`, marcas de passo opcionais, navegação por teclado
/// (`ArrowLeft`/`ArrowRight`) e [Semantics] acessível.
class TrSlider extends StatefulWidget {
  /// Cria um [TrSlider].
  const TrSlider({
    this.controller,
    this.value,
    this.min = 0.0,
    this.max = 1.0,
    this.step,
    this.marks,
    this.onChanged,
    this.onChangeEnd,
    this.enabled = true,
    this.label,
    this.description,
    this.error,
    this.style,
    this.focusNode,
    this.autofocus = false,
    this.semanticsLabel,
    super.key,
  }) : assert(
         controller != null || max > min,
         'max must be strictly greater than min',
       ),
       assert(step == null || step > 0.0, 'step must be positive');

  /// [TrSliderController] externo opcional.
  final TrSliderController? controller;

  /// Valor controlado quando [controller] não é fornecido.
  final double? value;

  /// Limite inferior quando [controller] não é fornecido.
  final double min;

  /// Limite superior quando [controller] não é fornecido.
  final double max;

  /// Passo discreto opcional quando [controller] não é fornecido.
  final double? step;

  /// Posições opcionais de marcas (em unidades de domínio `[min..max]`) renderizadas na trilha.
  final List<double>? marks;

  /// Chamado sempre que o valor do controle deslizante muda por interação do usuário.
  final ValueChanged<double>? onChanged;

  /// Chamado quando o usuário termina de arrastar o polegar do controle deslizante.
  final ValueChanged<double>? onChangeEnd;

  /// Se o controle deslizante aceita interação do usuário.
  final bool enabled;

  /// Widget de rótulo opcional exibido acima do controle deslizante.
  final Widget? label;

  /// Texto auxiliar opcional exibido abaixo do controle deslizante.
  final Widget? description;

  /// Widget de erro de validação opcional exibido abaixo de [description].
  final Widget? error;

  /// Sobrescrita opcional de estilo visual. O padrão é [TrSliderStyle.inherit].
  final TrSliderStyle? style;

  /// [FocusNode] externo opcional.
  final FocusNode? focusNode;

  /// Se este controle deslizante solicita foco automaticamente ao ser montado.
  final bool autofocus;

  /// Rótulo de acessibilidade opcional anunciado por leitores de tela.
  final String? semanticsLabel;

  @override
  State<TrSlider> createState() => _TrSliderState();
}

class _TrSliderState extends State<TrSlider> {
  static const Map<ShortcutActivator, Intent> _shortcuts =
      <ShortcutActivator, Intent>{
        SingleActivator(LogicalKeyboardKey.arrowRight): _SliderIncreaseIntent(),
        SingleActivator(LogicalKeyboardKey.arrowUp): _SliderIncreaseIntent(),
        SingleActivator(LogicalKeyboardKey.arrowLeft): _SliderDecreaseIntent(),
        SingleActivator(LogicalKeyboardKey.arrowDown): _SliderDecreaseIntent(),
        SingleActivator(LogicalKeyboardKey.home): _SliderMinIntent(),
        SingleActivator(LogicalKeyboardKey.end): _SliderMaxIntent(),
      };

  TrSliderController? _internalController;
  FocusNode? _internalFocusNode;
  bool _focused = false;

  TrSliderController get _controller =>
      widget.controller ?? _internalController!;

  FocusNode get _focusNode =>
      widget.focusNode ?? (_internalFocusNode ??= FocusNode());

  bool get _isInteractive => widget.enabled;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TrSliderController(
        value: widget.value ?? widget.min,
        min: widget.min,
        max: widget.max,
        step: widget.step,
      );
    }
    _controller.addListener(_handleControllerChanged);
  }

  @override
  void didUpdateWidget(covariant TrSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      (oldWidget.controller ?? _internalController)?.removeListener(
        _handleControllerChanged,
      );
      if (widget.controller == null) {
        _internalController ??= TrSliderController(
          value: widget.value ?? widget.min,
          min: widget.min,
          max: widget.max,
          step: widget.step,
        );
      } else {
        _internalController?.dispose();
        _internalController = null;
      }
      _controller.addListener(_handleControllerChanged);
    } else if (widget.controller == null &&
        widget.value != null &&
        widget.value != _internalController!.value) {
      _internalController!.value = widget.value!;
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_handleControllerChanged);
    _internalController?.dispose();
    _internalFocusNode?.dispose();
    super.dispose();
  }

  void _handleControllerChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _updateFromLocalPosition(
    double dx,
    double trackWidth,
    TextDirection textDirection,
  ) {
    if (!_isInteractive || trackWidth <= 0.0) return;
    final rawFraction = (dx / trackWidth).clamp(0.0, 1.0).toDouble();
    final fraction = textDirection == TextDirection.rtl
        ? 1.0 - rawFraction
        : rawFraction;
    final previous = _controller.value;
    _controller.setNormalizedValue(fraction);
    if (_controller.value != previous) {
      widget.onChanged?.call(_controller.value);
    }
  }

  void _handleIncrease() {
    if (!_isInteractive) return;
    final previous = _controller.value;
    _controller.increment();
    if (_controller.value != previous) {
      widget.onChanged?.call(_controller.value);
    }
  }

  void _handleDecrease() {
    if (!_isInteractive) return;
    final previous = _controller.value;
    _controller.decrement();
    if (_controller.value != previous) {
      widget.onChanged?.call(_controller.value);
    }
  }

  void _handleMin() {
    if (!_isInteractive) return;
    final previous = _controller.value;
    _controller.value = _controller.min;
    if (_controller.value != previous) {
      widget.onChanged?.call(_controller.value);
    }
  }

  void _handleMax() {
    if (!_isInteractive) return;
    final previous = _controller.value;
    _controller.value = _controller.max;
    if (_controller.value != previous) {
      widget.onChanged?.call(_controller.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrSliderStyle.inherit(theme);
    final textDirection =
        Directionality.maybeOf(context) ?? TextDirection.ltr;
    final normalized = _controller.normalizedValue;
    final hasError = widget.error != null && widget.enabled;

    final activeTrackColor = widget.enabled
        ? effectiveStyle.activeTrackColor
        : effectiveStyle.disabledActiveTrackColor;
    final inactiveTrackColor = widget.enabled
        ? effectiveStyle.inactiveTrackColor
        : effectiveStyle.disabledInactiveTrackColor;
    final thumbColor = widget.enabled
        ? effectiveStyle.thumbColor
        : effectiveStyle.disabledThumbColor;
    final thumbBorderColor = widget.enabled
        ? effectiveStyle.thumbBorderColor
        : effectiveStyle.disabledThumbColor;

    final sliderBody = LayoutBuilder(
      builder: (context, constraints) {
        final totalWidth = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : 240.0;
        final thumbRadius = effectiveStyle.thumbSize / 2;
        final usableWidth = (totalWidth - effectiveStyle.thumbSize).clamp(
          1.0,
          double.infinity,
        );
        final thumbCenterX = thumbRadius +
            (textDirection == TextDirection.rtl
                ? (1.0 - normalized) * usableWidth
                : normalized * usableWidth);

        final trackLeft = thumbRadius;
        final activeWidth = (normalized * usableWidth).clamp(0.0, usableWidth);

        return MouseRegion(
          cursor: _isInteractive
              ? SystemMouseCursors.click
              : SystemMouseCursors.forbidden,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: _isInteractive
                ? (details) {
                    _focusNode.requestFocus();
                    _updateFromLocalPosition(
                      details.localPosition.dx - thumbRadius,
                      usableWidth,
                      textDirection,
                    );
                    widget.onChangeEnd?.call(_controller.value);
                  }
                : null,
            onHorizontalDragStart: _isInteractive
                ? (details) {
                    _focusNode.requestFocus();
                    _updateFromLocalPosition(
                      details.localPosition.dx - thumbRadius,
                      usableWidth,
                      textDirection,
                    );
                  }
                : null,
            onHorizontalDragUpdate: _isInteractive
                ? (details) {
                    _updateFromLocalPosition(
                      details.localPosition.dx - thumbRadius,
                      usableWidth,
                      textDirection,
                    );
                  }
                : null,
            onHorizontalDragEnd: _isInteractive
                ? (_) => widget.onChangeEnd?.call(_controller.value)
                : null,
            child: SizedBox(
              width: totalWidth,
              height: effectiveStyle.thumbSize + 8.0,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.centerLeft,
                children: <Widget>[
                  // Trilha inativa
                  Positioned(
                    left: trackLeft,
                    right: thumbRadius,
                    child: Container(
                      height: effectiveStyle.trackHeight,
                      decoration: BoxDecoration(
                        color: inactiveTrackColor,
                        borderRadius: theme.borderRadius.full,
                      ),
                    ),
                  ),
                  // Trilha ativa
                  Positioned(
                    left: textDirection == TextDirection.rtl
                        ? trackLeft + (usableWidth - activeWidth)
                        : trackLeft,
                    width: activeWidth,
                    child: Container(
                      height: effectiveStyle.trackHeight,
                      decoration: BoxDecoration(
                        color: activeTrackColor,
                        borderRadius: theme.borderRadius.full,
                      ),
                    ),
                  ),
                  // Marcas opcionais
                  if (widget.marks != null)
                    for (final mark in widget.marks!)
                      if (mark >= _controller.min && mark <= _controller.max)
                        Positioned(
                          left:
                              trackLeft +
                              ((mark - _controller.min) /
                                      (_controller.max - _controller.min)) *
                                  usableWidth -
                              (effectiveStyle.markSize / 2),
                          child: Container(
                            width: effectiveStyle.markSize,
                            height: effectiveStyle.markSize,
                            decoration: BoxDecoration(
                              color: mark <= _controller.value
                                  ? effectiveStyle.activeMarkColor
                                  : effectiveStyle.markColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                  // Polegar
                  Positioned(
                    left: thumbCenterX - thumbRadius,
                    child: TrFocusedOutline(
                      focused: _isInteractive && _focused,
                      style: effectiveStyle.focusedOutlineStyle,
                      borderRadius: theme.borderRadius.full,
                      child: Container(
                        width: effectiveStyle.thumbSize,
                        height: effectiveStyle.thumbSize,
                        decoration: BoxDecoration(
                          color: thumbColor,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: thumbBorderColor,
                            width: effectiveStyle.thumbBorderWidth,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    final increasedValue = TrSliderController.clampValue(
      _controller.value + _controller.keyboardStep,
      min: _controller.min,
      max: _controller.max,
      step: _controller.step,
    );
    final decreasedValue = TrSliderController.clampValue(
      _controller.value - _controller.keyboardStep,
      min: _controller.min,
      max: _controller.max,
      step: _controller.step,
    );

    final interactive = Semantics(
      slider: true,
      enabled: _isInteractive,
      label: widget.semanticsLabel,
      value: _controller.value.toStringAsFixed(1),
      increasedValue: _isInteractive ? increasedValue.toStringAsFixed(1) : null,
      decreasedValue: _isInteractive ? decreasedValue.toStringAsFixed(1) : null,
      onIncrease: _isInteractive ? _handleIncrease : null,
      onDecrease: _isInteractive ? _handleDecrease : null,
      child: Shortcuts(
        shortcuts: _isInteractive
            ? _shortcuts
            : const <ShortcutActivator, Intent>{},
        child: Actions(
          actions: <Type, Action<Intent>>{
            _SliderIncreaseIntent: CallbackAction<_SliderIncreaseIntent>(
              onInvoke: (_) {
                _handleIncrease();
                return null;
              },
            ),
            _SliderDecreaseIntent: CallbackAction<_SliderDecreaseIntent>(
              onInvoke: (_) {
                _handleDecrease();
                return null;
              },
            ),
            _SliderMinIntent: CallbackAction<_SliderMinIntent>(
              onInvoke: (_) {
                _handleMin();
                return null;
              },
            ),
            _SliderMaxIntent: CallbackAction<_SliderMaxIntent>(
              onInvoke: (_) {
                _handleMax();
                return null;
              },
            ),
          },
          child: Focus(
            focusNode: _focusNode,
            autofocus: widget.autofocus,
            canRequestFocus: _isInteractive,
            skipTraversal: !_isInteractive,
            onFocusChange: (focused) {
              if (_focused != focused) {
                setState(() => _focused = focused);
              }
            },
            child: sliderBody,
          ),
        ),
      ),
    );

    if (widget.label == null &&
        widget.description == null &&
        widget.error == null) {
      return interactive;
    }

    return TrLabel(
      axis: TrLabelAxis.vertical,
      expands: true,
      state: !widget.enabled
          ? TrLabelState.disabled
          : hasError
              ? TrLabelState.error
              : TrLabelState.normal,
      label: widget.label,
      description: widget.description,
      error: widget.error,
      style: effectiveStyle.labelStyle,
      child: interactive,
    );
  }
}
