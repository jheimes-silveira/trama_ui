import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/progress/tr_progress_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Variante visual para [TrProgress].
enum TrProgressVariant {
  /// Indicador de progresso em barra horizontal.
  linear,

  /// Indicador de progresso em anel circular.
  circular,
}

/// Indicador de progresso que suporta os modos determinado (`[0.0, 1.0]` limitado) e
/// indeterminado, nas formas linear e circular.
class TrProgress extends StatefulWidget {
  /// Cria um [TrProgress] linear (ou com a [variant] configurada).
  const TrProgress({
    this.value,
    this.variant = TrProgressVariant.linear,
    this.style,
    this.size,
    this.strokeWidth,
    this.semanticsLabel,
    super.key,
  }) : assert(size == null || size > 0.0, 'size must be positive'),
       assert(
         strokeWidth == null || strokeWidth > 0.0,
         'strokeWidth must be positive',
       );

  /// Cria um [TrProgress] linear.
  const TrProgress.linear({
    this.value,
    this.style,
    this.semanticsLabel,
    super.key,
  }) : variant = TrProgressVariant.linear,
       size = null,
       strokeWidth = null;

  /// Cria um [TrProgress] circular.
  const TrProgress.circular({
    this.value,
    this.style,
    this.size,
    this.strokeWidth,
    this.semanticsLabel,
    super.key,
  }) : variant = TrProgressVariant.circular,
       assert(size == null || size > 0.0, 'size must be positive'),
       assert(
         strokeWidth == null || strokeWidth > 0.0,
         'strokeWidth must be positive',
       );

  /// Fração de progresso opcional (`0.0..1.0`).
  ///
  /// Valores fora de `[0.0, 1.0]` são limitados deterministicamente para `[0.0, 1.0]`.
  /// Quando `null`, exibe uma animação de carregamento indeterminada.
  final double? value;

  /// Formato de renderização (`linear` ou `circular`).
  final TrProgressVariant variant;

  /// Substituição opcional de estilo visual. Por padrão usa [TrProgressStyle.inherit].
  final TrProgressStyle? style;

  /// Substituição opcional de diâmetro quando [variant] é [TrProgressVariant.circular].
  final double? size;

  /// Substituição opcional da espessura do traço quando [variant] é [TrProgressVariant.circular].
  final double? strokeWidth;

  /// Descrição semântica opcional anunciada por leitores de tela.
  final String? semanticsLabel;

  /// Limita [raw] deterministicamente em `[0.0, 1.0]`, retornando `null` se
  /// indeterminado.
  static double? clampValue(double? raw) {
    if (raw == null) {
      return null;
    }
    if (raw.isNaN) {
      return 0.0;
    }
    if (raw.isInfinite) {
      return raw.isNegative ? 0.0 : 1.0;
    }
    return raw.clamp(0.0, 1.0).toDouble();
  }

  @override
  State<TrProgress> createState() => _TrProgressState();
}

class _TrProgressState extends State<TrProgress>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  bool _disableAnimations = false;

  bool get _isIndeterminate => widget.value == null;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _disableAnimations = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    _syncAnimation();
  }

  @override
  void didUpdateWidget(covariant TrProgress oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.style?.indeterminateDuration !=
            oldWidget.style?.indeterminateDuration &&
        _controller != null) {
      _controller!.duration =
          widget.style?.indeterminateDuration ??
          const Duration(milliseconds: 1400);
    }
    _syncAnimation();
  }

  void _syncAnimation() {
    final shouldAnimate = _isIndeterminate && !_disableAnimations;
    if (shouldAnimate) {
      final duration =
          widget.style?.indeterminateDuration ??
          const Duration(milliseconds: 1400);
      final ctrl = _controller ??= AnimationController(
        vsync: this,
        duration: duration,
      );
      if (!ctrl.isAnimating) {
        ctrl.repeat();
      }
    } else {
      _controller?.stop();
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrProgressStyle.inherit(theme);
    final clamped = TrProgress.clampValue(widget.value);
    final semanticValue = clamped != null
        ? '${(clamped * 100).round()}%'
        : null;

    final Widget body = switch (widget.variant) {
      TrProgressVariant.linear => _buildLinear(
        context,
        effectiveStyle,
        clamped,
      ),
      TrProgressVariant.circular => _buildCircular(effectiveStyle, clamped),
    };

    return Semantics(
      container: true,
      label: widget.semanticsLabel,
      value: semanticValue,
      child: body,
    );
  }

  Widget _buildLinear(
    BuildContext context,
    TrProgressStyle style,
    double? clamped,
  ) {
    final track = DecoratedBox(
      decoration: BoxDecoration(
        color: style.trackColor,
        borderRadius: style.borderRadius,
      ),
      child: clamped != null
          ? Align(
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                alignment: AlignmentDirectional.centerStart,
                widthFactor: clamped,
                heightFactor: 1.0,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: style.fillColor,
                    borderRadius: style.borderRadius,
                  ),
                ),
              ),
            )
          : _buildLinearIndeterminate(context, style),
    );

    return LimitedBox(
      maxWidth: 200,
      child: SizedBox(
        width: double.infinity,
        height: style.height,
        child: ClipRRect(borderRadius: style.borderRadius, child: track),
      ),
    );
  }

  Widget _buildLinearIndeterminate(
    BuildContext context,
    TrProgressStyle style,
  ) {
    final textDirection = Directionality.maybeOf(context) ?? TextDirection.ltr;

    Widget buildBar(double t) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth.isFinite
              ? constraints.maxWidth
              : 200.0;
          final segmentWidth = width * 0.35;
          final travel = width + segmentWidth;
          final startOffset = -segmentWidth + (travel * t);
          final left = textDirection == TextDirection.rtl
              ? width - startOffset - segmentWidth
              : startOffset;

          return Stack(
            clipBehavior: Clip.hardEdge,
            children: <Widget>[
              Positioned(
                left: left,
                top: 0,
                bottom: 0,
                width: segmentWidth,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: style.fillColor,
                    borderRadius: style.borderRadius,
                  ),
                ),
              ),
            ],
          );
        },
      );
    }

    final controller = _controller;
    if (_disableAnimations || controller == null) {
      return buildBar(0.32);
    }

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) =>
          buildBar(Curves.easeInOut.transform(controller.value)),
    );
  }

  Widget _buildCircular(TrProgressStyle style, double? clamped) {
    final diameter = widget.size ?? style.circularSize;
    final effectiveStroke = widget.strokeWidth ?? style.strokeWidth;

    if (clamped != null) {
      return SizedBox(
        width: diameter,
        height: diameter,
        child: CustomPaint(
          painter: _TrCircularProgressPainter(
            value: clamped,
            rotationProgress: 0.0,
            trackColor: style.trackColor,
            fillColor: style.fillColor,
            strokeWidth: effectiveStroke,
          ),
        ),
      );
    }

    final controller = _controller;
    if (_disableAnimations || controller == null) {
      return SizedBox(
        width: diameter,
        height: diameter,
        child: CustomPaint(
          painter: _TrCircularProgressPainter(
            value: null,
            rotationProgress: 0.15,
            trackColor: style.trackColor,
            fillColor: style.fillColor,
            strokeWidth: effectiveStroke,
          ),
        ),
      );
    }

    return SizedBox(
      width: diameter,
      height: diameter,
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _TrCircularProgressPainter(
              value: null,
              rotationProgress: controller.value,
              trackColor: style.trackColor,
              fillColor: style.fillColor,
              strokeWidth: effectiveStroke,
            ),
          );
        },
      ),
    );
  }
}

class _TrCircularProgressPainter extends CustomPainter {
  const _TrCircularProgressPainter({
    required this.value,
    required this.rotationProgress,
    required this.trackColor,
    required this.fillColor,
    required this.strokeWidth,
  });

  final double? value;
  final double rotationProgress;
  final Color trackColor;
  final Color fillColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = math.max(
      0.0,
      (math.min(size.width, size.height) - strokeWidth) / 2,
    );
    if (radius <= 0.0) {
      return;
    }
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    final fillPaint = Paint()
      ..color = fillColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    if (value != null) {
      final sweep = 2 * math.pi * value!;
      if (sweep > 0) {
        canvas.drawArc(rect, -math.pi / 2, sweep, false, fillPaint);
      }
      return;
    }

    final startAngle = (-math.pi / 2) + (2 * math.pi * rotationProgress);
    const indeterminateSweep = 1.35 * math.pi;
    canvas.drawArc(rect, startAngle, indeterminateSweep, false, fillPaint);
  }

  @override
  bool shouldRepaint(covariant _TrCircularProgressPainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.rotationProgress != rotationProgress ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.fillColor != fillColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
