import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/collapsible/tr_collapsible_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Widget que anima suavemente a extensão revelada de seu filho entre
/// recolhido (`0.0`) e expandido (`1.0`) sem causar overflow intermediário de
/// layout.
class TrCollapsible extends StatefulWidget {
  /// Cria um [TrCollapsible] controlado pelo [value] normalizado (`0.0..1.0`).
  const TrCollapsible({
    required this.value,
    required this.child,
    this.style,
    this.axis = Axis.vertical,
    this.alignment,
    this.clipBehavior,
    super.key,
  }) : assert(
         value >= 0.0 && value <= 1.0,
         'TrCollapsible value must be between 0.0 and 1.0',
       );

  /// Fator de expansão normalizado de `0.0` (recolhido) a `1.0` (expandido).
  final double value;

  /// O widget revelado ou ocultado por este contêiner expansível.
  final Widget child;

  /// Sobrescrita opcional de estilo. O padrão é [TrCollapsibleStyle.inherit].
  final TrCollapsibleStyle? style;

  /// Eixo ao longo do qual o filho se expande e recolhe.
  final Axis axis;

  /// Alinhamento de [child] dentro dos limites recortados durante as transições.
  final AlignmentGeometry? alignment;

  /// Sobrescrita opcional de recorte. Recai em [TrCollapsibleStyle.clipBehavior].
  final Clip? clipBehavior;

  @override
  State<TrCollapsible> createState() => _TrCollapsibleState();
}

class _TrCollapsibleState extends State<TrCollapsible>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      value: widget.value,
    );
  }

  @override
  void didUpdateWidget(covariant TrCollapsible oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      final disableAnimations =
          MediaQuery.maybeDisableAnimationsOf(context) ?? false;
      final style =
          widget.style ?? TrCollapsibleStyle.inherit(TrTheme.of(context));

      if (disableAnimations || style.duration <= Duration.zero) {
        _controller.value = widget.value;
      } else {
        _controller.animateTo(
          widget.value,
          duration: style.duration,
          curve: style.curve,
        );
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrCollapsibleStyle.inherit(theme);
    final effectiveClip = widget.clipBehavior ?? effectiveStyle.clipBehavior;
    final effectiveAlignment =
        widget.alignment ??
        (widget.axis == Axis.vertical
            ? AlignmentDirectional.topCenter
            : AlignmentDirectional.centerStart);

    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        final factor = _controller.value.clamp(0.0, 1.0);
        final isCollapsed = factor == 0.0;

        return ClipRect(
          clipBehavior: effectiveClip,
          child: Align(
            alignment: effectiveAlignment,
            heightFactor: widget.axis == Axis.vertical ? factor : null,
            widthFactor: widget.axis == Axis.horizontal ? factor : null,
            child: ExcludeFocus(
              excluding: isCollapsed,
              child: ExcludeSemantics(
                excluding: isCollapsed,
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}
