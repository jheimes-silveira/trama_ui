import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/focused_outline/focused_outline.dart';
import 'package:trama_ui/src/components/resizable/tr_resizable_controller.dart';
import 'package:trama_ui/src/components/resizable/tr_resizable_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Contêiner multipainel com alças divisoras arrastáveis e acessíveis por teclado.
///
/// As proporções dos painéis permanecem sempre normalizadas com soma igual a `1.0` e respeitam
/// os limites de [minExtents] / [minExtent] por meio do [TrResizableController].
class TrResizable extends StatefulWidget {
  /// Cria um [TrResizable].
  const TrResizable({
    required this.children,
    this.axis = Axis.horizontal,
    this.controller,
    this.style,
    this.initialRatios,
    this.minExtents,
    this.minExtent = 0.0,
    this.handleSemanticsLabelBuilder,
    super.key,
  }) : assert(
         children.length >= 2,
         'TrResizable requires at least 2 children.',
       ),
       assert(minExtent >= 0.0, 'minExtent must not be negative.');

  /// Widgets renderizados dentro de cada painel redimensionável.
  final List<Widget> children;

  /// Direção da divisão (`Axis.horizontal` renderiza lado a lado; `Axis.vertical`
  /// empilha os painéis verticalmente).
  final Axis axis;

  /// Controlador externo opcional que gerencia as proporções dos painéis.
  final TrResizableController? controller;

  /// Substituição opcional de estilo visual. Por padrão usa [TrResizableStyle.inherit].
  final TrResizableStyle? style;

  /// Proporções iniciais opcionais usadas quando [controller] é omitido.
  final List<double>? initialRatios;

  /// Extensão mínima opcional por painel em pixels lógicos.
  final List<double>? minExtents;

  /// Extensão mínima padrão em pixels lógicos para painéis sem entrada em
  /// [minExtents].
  final double minExtent;

  /// Construtor opcional que fornece um rótulo semântico acessível para a alça `i`.
  final String Function(int index)? handleSemanticsLabelBuilder;

  @override
  State<TrResizable> createState() => _TrResizableState();
}

class _TrResizableState extends State<TrResizable> {
  TrResizableController? _internalController;
  final List<FocusNode> _focusNodes = <FocusNode>[];
  int? _hoveredHandleIndex;
  int? _draggingHandleIndex;
  int? _focusedHandleIndex;
  double _dragStartLeftRatio = 0.0;
  double _dragAccumulatedDelta = 0.0;

  TrResizableController get _effectiveController =>
      widget.controller ??
      (_internalController ??= _createInternalController());

  TrResizableController _createInternalController() {
    final ratios =
        widget.initialRatios ??
        List<double>.filled(
          widget.children.length,
          1.0 / widget.children.length,
        );
    return TrResizableController(
      initialRatios: ratios,
      minExtents: widget.minExtents,
      minExtent: widget.minExtent,
    );
  }

  void _syncFocusNodes() {
    final needed = widget.children.length - 1;
    while (_focusNodes.length < needed) {
      _focusNodes.add(FocusNode());
    }
    while (_focusNodes.length > needed) {
      final removed = _focusNodes.removeLast();
      removed.dispose();
    }
  }

  @override
  void initState() {
    super.initState();
    _syncFocusNodes();
  }

  @override
  void didUpdateWidget(covariant TrResizable oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != null && _internalController != null) {
      _internalController!.dispose();
      _internalController = null;
    } else if (_internalController != null &&
        widget.children.length != oldWidget.children.length) {
      _internalController!.dispose();
      _internalController = _createInternalController();
    } else if (_internalController != null &&
        (widget.minExtents != oldWidget.minExtents)) {
      _internalController!.updateMinExtents(widget.minExtents);
    }
    _syncFocusNodes();
  }

  @override
  void dispose() {
    for (final node in _focusNodes) {
      node.dispose();
    }
    _focusNodes.clear();
    _internalController?.dispose();
    _internalController = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrResizableStyle.inherit(theme);
    final controller = _effectiveController;
    final textDirection = Directionality.maybeOf(context) ?? TextDirection.ltr;

    assert(
      controller.panelCount == widget.children.length,
      'TrResizableController panelCount (${controller.panelCount}) must match '
      'children.length (${widget.children.length}).',
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final totalExtent = widget.axis == Axis.horizontal
            ? (constraints.maxWidth.isFinite ? constraints.maxWidth : 400.0)
            : (constraints.maxHeight.isFinite ? constraints.maxHeight : 300.0);
        final crossExtent = widget.axis == Axis.horizontal
            ? (constraints.maxHeight.isFinite ? constraints.maxHeight : null)
            : (constraints.maxWidth.isFinite ? constraints.maxWidth : null);

        return AnimatedBuilder(
          animation: controller,
          builder: (context, _) {
            final ratios = controller.ratios;
            final panelSizes = _computePanelSizes(ratios, totalExtent);

            final panels = <Widget>[
              for (var i = 0; i < widget.children.length; i++)
                SizedBox(
                  width: widget.axis == Axis.horizontal
                      ? panelSizes[i]
                      : crossExtent,
                  height: widget.axis == Axis.vertical
                      ? panelSizes[i]
                      : crossExtent,
                  child: ClipRect(child: widget.children[i]),
                ),
            ];

            final mainFlex = widget.axis == Axis.horizontal
                ? Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: crossExtent != null
                        ? CrossAxisAlignment.stretch
                        : CrossAxisAlignment.start,
                    children: panels,
                  )
                : Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: crossExtent != null
                        ? CrossAxisAlignment.stretch
                        : CrossAxisAlignment.start,
                    children: panels,
                  );

            final handles = <Widget>[];
            var cumulativeOffset = 0.0;
            for (var i = 0; i < widget.children.length - 1; i++) {
              cumulativeOffset += panelSizes[i];
              handles.add(
                _buildHandle(
                  context: context,
                  index: i,
                  boundaryOffset: cumulativeOffset,
                  totalExtent: totalExtent,
                  ratios: ratios,
                  style: effectiveStyle,
                  controller: controller,
                  textDirection: textDirection,
                ),
              );
            }

            return SizedBox(
              width: widget.axis == Axis.horizontal ? totalExtent : crossExtent,
              height: widget.axis == Axis.vertical ? totalExtent : crossExtent,
              child: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[mainFlex, ...handles],
              ),
            );
          },
        );
      },
    );
  }

  List<double> _computePanelSizes(List<double> ratios, double totalExtent) {
    final sizes = List<double>.filled(ratios.length, 0.0);
    var used = 0.0;
    for (var i = 0; i < ratios.length - 1; i++) {
      final size = (ratios[i] * totalExtent).clamp(0.0, totalExtent - used);
      sizes[i] = size;
      used += size;
    }
    sizes[ratios.length - 1] = math.max(0.0, totalExtent - used);
    return sizes;
  }

  Widget _buildHandle({
    required BuildContext context,
    required int index,
    required double boundaryOffset,
    required double totalExtent,
    required List<double> ratios,
    required TrResizableStyle style,
    required TrResizableController controller,
    required TextDirection textDirection,
  }) {
    final isHorizontal = widget.axis == Axis.horizontal;
    final isRtl = isHorizontal && textDirection == TextDirection.rtl;
    final hitExtent = math.min(style.handleHitExtent, totalExtent);
    final rawStart = boundaryOffset - (hitExtent / 2);
    final clampedStart = rawStart
        .clamp(0.0, math.max(0.0, totalExtent - hitExtent))
        .toDouble();

    final isActive =
        _hoveredHandleIndex == index ||
        _draggingHandleIndex == index ||
        _focusedHandleIndex == index;
    final lineColor = isActive ? style.activeDividerColor : style.dividerColor;

    final semanticLabel =
        widget.handleSemanticsLabelBuilder?.call(index) ??
        'Divisor redimensionável ${index + 1}';
    final leftPercent = (ratios[index] * 100).round();
    final stepPercent = totalExtent > 0
        ? math.max(1, ((style.keyboardStep / totalExtent) * 100).round())
        : 5;
    final increasedPercent = math.min(100, leftPercent + stepPercent);
    final decreasedPercent = math.max(0, leftPercent - stepPercent);

    void stepResize(double pixelDelta) {
      controller.resizeByPixels(
        index,
        pixelDelta,
        totalExtent,
        minExtents: widget.minExtents,
        minExtentOverride: widget.minExtent,
      );
    }

    final handleVisual = Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Positioned.fill(
          child: Center(
            child: Container(
              width: isHorizontal ? style.dividerThickness : double.infinity,
              height: isHorizontal ? double.infinity : style.dividerThickness,
              color: lineColor,
            ),
          ),
        ),
        TrFocusedOutline(
          focused: _focusedHandleIndex == index,
          style: style.focusedOutlineStyle,
          borderRadius: style.borderRadius,
          child: Container(
            width: isHorizontal ? style.handleWidth + 4 : style.handleLength,
            height: isHorizontal ? style.handleLength : style.handleWidth + 4,
            decoration: BoxDecoration(
              color: style.handleBackgroundColor,
              borderRadius: style.borderRadius,
            ),
            child: Center(
              child: Container(
                width: isHorizontal
                    ? style.handleWidth
                    : style.handleLength - 8,
                height: isHorizontal
                    ? style.handleLength - 8
                    : style.handleWidth,
                decoration: BoxDecoration(
                  color: isActive
                      ? style.activeDividerColor
                      : style.handleColor,
                  borderRadius: style.borderRadius,
                ),
              ),
            ),
          ),
        ),
      ],
    );

    final interactive = Semantics(
      slider: true,
      label: semanticLabel,
      value: '$leftPercent%',
      increasedValue: '$increasedPercent%',
      decreasedValue: '$decreasedPercent%',
      onIncrease: () => stepResize(style.keyboardStep),
      onDecrease: () => stepResize(-style.keyboardStep),
      child: MouseRegion(
        cursor: isHorizontal
            ? SystemMouseCursors.resizeLeftRight
            : SystemMouseCursors.resizeUpDown,
        onEnter: (_) => setState(() => _hoveredHandleIndex = index),
        onExit: (_) {
          if (_hoveredHandleIndex == index) {
            setState(() => _hoveredHandleIndex = null);
          }
        },
        child: Focus(
          focusNode: _focusNodes[index],
          onFocusChange: (focused) {
            setState(() {
              if (focused) {
                _focusedHandleIndex = index;
              } else if (_focusedHandleIndex == index) {
                _focusedHandleIndex = null;
              }
            });
          },
          onKeyEvent: (node, event) {
            if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
              return KeyEventResult.ignored;
            }
            if (isHorizontal) {
              if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
                stepResize(isRtl ? -style.keyboardStep : style.keyboardStep);
                return KeyEventResult.handled;
              }
              if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
                stepResize(isRtl ? style.keyboardStep : -style.keyboardStep);
                return KeyEventResult.handled;
              }
            } else {
              if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                stepResize(style.keyboardStep);
                return KeyEventResult.handled;
              }
              if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                stepResize(-style.keyboardStep);
                return KeyEventResult.handled;
              }
            }
            return KeyEventResult.ignored;
          },
          child: GestureDetector(
            excludeFromSemantics: true,
            behavior: HitTestBehavior.opaque,
            dragStartBehavior: DragStartBehavior.down,
            onHorizontalDragStart: isHorizontal
                ? (_) {
                    _draggingHandleIndex = index;
                    _dragStartLeftRatio = controller.ratios[index];
                    _dragAccumulatedDelta = 0.0;
                    setState(() {});
                  }
                : null,
            onHorizontalDragUpdate: isHorizontal
                ? (details) {
                    final delta = details.primaryDelta ?? 0.0;
                    _dragAccumulatedDelta += isRtl ? -delta : delta;
                    if (totalExtent > 0) {
                      controller.setPairRatio(
                        index,
                        _dragStartLeftRatio +
                            (_dragAccumulatedDelta / totalExtent),
                        totalExtent: totalExtent,
                        minExtents: widget.minExtents,
                        minExtentOverride: widget.minExtent,
                      );
                    }
                  }
                : null,
            onHorizontalDragEnd: isHorizontal
                ? (_) => setState(() => _draggingHandleIndex = null)
                : null,
            onHorizontalDragCancel: isHorizontal
                ? () => setState(() => _draggingHandleIndex = null)
                : null,
            onVerticalDragStart: !isHorizontal
                ? (_) {
                    _draggingHandleIndex = index;
                    _dragStartLeftRatio = controller.ratios[index];
                    _dragAccumulatedDelta = 0.0;
                    setState(() {});
                  }
                : null,
            onVerticalDragUpdate: !isHorizontal
                ? (details) {
                    _dragAccumulatedDelta += details.primaryDelta ?? 0.0;
                    if (totalExtent > 0) {
                      controller.setPairRatio(
                        index,
                        _dragStartLeftRatio +
                            (_dragAccumulatedDelta / totalExtent),
                        totalExtent: totalExtent,
                        minExtents: widget.minExtents,
                        minExtentOverride: widget.minExtent,
                      );
                    }
                  }
                : null,
            onVerticalDragEnd: !isHorizontal
                ? (_) => setState(() => _draggingHandleIndex = null)
                : null,
            onVerticalDragCancel: !isHorizontal
                ? () => setState(() => _draggingHandleIndex = null)
                : null,
            child: handleVisual,
          ),
        ),
      ),
    );

    if (isHorizontal) {
      return PositionedDirectional(
        start: clampedStart,
        top: 0,
        bottom: 0,
        width: hitExtent,
        child: interactive,
      );
    }

    return Positioned(
      top: clampedStart,
      left: 0,
      right: 0,
      height: hitExtent,
      child: interactive,
    );
  }
}
