import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/_internal/internal.dart';
import 'package:trama_ui/src/components/focused_outline/tr_focused_outline_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Desenha um anel de contorno de foco acessível ao redor de [child] sem
/// deslocar seus limites de layout.
class TrFocusedOutline extends StatefulWidget {
  /// Cria um [TrFocusedOutline].
  const TrFocusedOutline({
    required this.focused,
    required this.child,
    this.style,
    this.borderRadius,
    this.respectHighlightMode = false,
    super.key,
  });

  /// Indica se o controle envolvido está atualmente focado.
  final bool focused;

  /// O widget ao redor do qual o anel de foco é desenhado.
  final Widget child;

  /// Sobrescrita opcional de estilo. Usa [TrFocusedOutlineStyle.inherit] por padrão.
  final TrFocusedOutlineStyle? style;

  /// Sobrescrita opcional do raio de borda aplicada no lugar de [TrFocusedOutlineStyle.borderRadius].
  final BorderRadiusGeometry? borderRadius;

  /// Quando `true`, exibe o anel apenas sob foco tradicional/teclado
  /// (`FocusHighlightMode.traditional`). O padrão é `false`, desenhando sempre
  /// que [focused] for `true`.
  final bool respectHighlightMode;

  @override
  State<TrFocusedOutline> createState() => _TrFocusedOutlineState();
}

class _TrFocusedOutlineState extends State<TrFocusedOutline> {
  late FocusHighlightMode _highlightMode;

  @override
  void initState() {
    super.initState();
    _highlightMode = FocusManager.instance.highlightMode;
    FocusManager.instance.addHighlightModeListener(_handleHighlightModeChanged);
  }

  void _handleHighlightModeChanged(FocusHighlightMode mode) {
    if (mounted && mode != _highlightMode) {
      setState(() {
        _highlightMode = mode;
      });
    }
  }

  @override
  void dispose() {
    FocusManager.instance.removeHighlightModeListener(
      _handleHighlightModeChanged,
    );
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle =
        widget.style ?? TrFocusedOutlineStyle.inherit(theme);
    final showOutline =
        effectiveStyle.width > 0 &&
        shouldShowTrFocusOutline(
          hasFocus: widget.focused,
          highlightMode: _highlightMode,
          alwaysShow: !widget.respectHighlightMode,
        );

    if (!showOutline) {
      return Stack(
        fit: StackFit.passthrough,
        clipBehavior: Clip.none,
        children: <Widget>[widget.child],
      );
    }

    final textDirection =
        Directionality.maybeOf(context) ?? TextDirection.ltr;
    final outset = effectiveStyle.spacing;
    final effectiveRadius = _expandBorderRadius(
      widget.borderRadius ?? effectiveStyle.borderRadius,
      outset,
      textDirection,
    );

    return Stack(
      fit: StackFit.passthrough,
      clipBehavior: Clip.none,
      children: <Widget>[
        widget.child,
        Positioned(
          left: -outset,
          top: -outset,
          right: -outset,
          bottom: -outset,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: effectiveRadius,
                border: Border.all(
                  color: effectiveStyle.color,
                  width: effectiveStyle.width,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  BorderRadius _expandBorderRadius(
    BorderRadiusGeometry geometry,
    double delta,
    TextDirection textDirection,
  ) {
    final resolved = geometry.resolve(textDirection);
    if (delta <= 0) {
      return resolved;
    }

    Radius expandCorner(Radius corner) {
      if (corner == Radius.zero) {
        return Radius.zero;
      }
      return Radius.elliptical(
        (corner.x + delta).clamp(0.0, double.infinity),
        (corner.y + delta).clamp(0.0, double.infinity),
      );
    }

    return BorderRadius.only(
      topLeft: expandCorner(resolved.topLeft),
      topRight: expandCorner(resolved.topRight),
      bottomLeft: expandCorner(resolved.bottomLeft),
      bottomRight: expandCorner(resolved.bottomRight),
    );
  }
}
