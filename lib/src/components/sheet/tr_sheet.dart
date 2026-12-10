import 'dart:math' as math;
import 'dart:ui' show SemanticsRole;

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/sheet/tr_sheet_style.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Borda da tela onde um [TrSheet] ou [TrPersistentSheet] é ancorado.
enum TrSheetSide {
  /// Ancorado na borda superior da viewport.
  top,

  /// Ancorado na borda inferior da viewport.
  bottom,

  /// Ancorado na borda esquerda da viewport.
  left,

  /// Ancorado na borda direita da viewport.
  right,
}

class _TrSheetRouteScope extends InheritedWidget {
  const _TrSheetRouteScope({required this.onClose, required super.child});

  final VoidCallback onClose;

  static VoidCallback? maybeOnClose(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_TrSheetRouteScope>()
        ?.onClose;
  }

  @override
  bool updateShouldNotify(covariant _TrSheetRouteScope oldWidget) {
    return onClose != oldWidget.onClose;
  }
}

/// Exibe um [TrSheet] modal ancorado em [side] (`top`, `bottom`, `left` ou
/// `right`) com scrim, fechamento por arraste, suporte à tecla `Escape` e captura de
/// foco com [FocusScope].
Future<T?> showTrSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  TrSheetSide side = TrSheetSide.bottom,
  bool barrierDismissible = true,
  bool draggable = true,
  bool showDragHandle = true,
  Color? barrierColor,
  String? barrierLabel,
  bool useRootNavigator = true,
  RouteSettings? routeSettings,
  BoxConstraints? constraints,
  TrSheetStyle? style,
  bool useSafeArea = true,
}) {
  final theme = TrTheme.of(context);
  final effectiveStyle = style ?? TrSheetStyle.inherit(theme);
  final l10n = TrLocalizations.of(context);
  final disableAnimations =
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  return Navigator.of(context, rootNavigator: useRootNavigator).push<T>(
    RawDialogRoute<T>(
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor ?? effectiveStyle.barrierColor,
      barrierLabel: barrierLabel ?? l10n.closeLabel,
      transitionDuration: disableAnimations
          ? Duration.zero
          : effectiveStyle.transitionDuration,
      settings: routeSettings,
      pageBuilder: (sheetContext, animation, secondaryAnimation) {
        final built = builder(sheetContext);
        final sheetWidget = built is TrSheet
            ? built
            : TrSheet(
                side: side,
                style: style,
                constraints: constraints,
                draggable: draggable,
                showDragHandle: showDragHandle,
                useSafeArea: useSafeArea,
                child: built,
              );

        return Actions(
          actions: <Type, Action<Intent>>{
            DismissIntent: CallbackAction<DismissIntent>(
              onInvoke: (_) {
                if (barrierDismissible) {
                  Navigator.of(sheetContext).maybePop();
                }
                return null;
              },
            ),
          },
          child: _TrSheetRouteScope(
            onClose: () => Navigator.of(sheetContext).maybePop(),
            child: sheetWidget,
          ),
        );
      },
      transitionBuilder: (sheetContext, animation, secondaryAnimation, child) {
        final reduceMotion =
            MediaQuery.maybeDisableAnimationsOf(sheetContext) ??
            disableAnimations;
        if (reduceMotion) {
          return child;
        }
        final beginOffset = switch (side) {
          TrSheetSide.top => const Offset(0.0, -1.0),
          TrSheetSide.bottom => const Offset(0.0, 1.0),
          TrSheetSide.left => const Offset(-1.0, 0.0),
          TrSheetSide.right => const Offset(1.0, 0.0),
        };
        final curved = CurvedAnimation(
          parent: animation,
          curve: effectiveStyle.transitionCurve,
          reverseCurve: effectiveStyle.transitionCurve.flipped,
        );
        return SlideTransition(
          position: Tween<Offset>(
            begin: beginOffset,
            end: Offset.zero,
          ).animate(curved),
          child: child,
        );
      },
    ),
  );
}

/// Sheet modal ancorado à borda com suporte às quatro bordas da viewport (`top`,
/// `bottom`, `left`, `right`), gestos de arrastar para dispensar, captura de foco
/// com [FocusScope] e estilização via [TrTheme].
class TrSheet extends StatefulWidget {
  /// Cria um [TrSheet].
  const TrSheet({
    required this.child,
    this.side = TrSheetSide.bottom,
    this.style,
    this.constraints,
    this.draggable = true,
    this.showDragHandle = true,
    this.useSafeArea = true,
    this.onClose,
    this.semanticsLabel,
    super.key,
  });

  /// Conteúdo principal exibido dentro da superfície do sheet.
  final Widget child;

  /// Borda da tela onde o sheet é ancorado.
  final TrSheetSide side;

  /// Substituição opcional de estilo visual. Por padrão usa [TrSheetStyle.inherit].
  final TrSheetStyle? style;

  /// Restrições de tamanho opcionais que substituem os padrões de [TrSheetStyle].
  final BoxConstraints? constraints;

  /// Indica se arrastar ao longo do eixo de dispensa fecha o sheet.
  final bool draggable;

  /// Indica se deve exibir uma pílula centralizada de alça de arraste na borda interna.
  final bool showDragHandle;

  /// Indica se o conteúdo interno aplica preenchimento respeitando as áreas seguras do sistema nas bordas.
  final bool useSafeArea;

  /// Callback opcional invocado quando o sheet é dispensado por gesto de arraste.
  ///
  /// Quando omitido dentro de [showTrSheet], fecha a rota ativa do sheet.
  final VoidCallback? onClose;

  /// Rótulo acessível opcional da rota. Por padrão usa [TrLocalizations.sheetLabel].
  final String? semanticsLabel;

  @override
  State<TrSheet> createState() => _TrSheetState();
}

class _TrSheetState extends State<TrSheet> with SingleTickerProviderStateMixin {
  final GlobalKey _surfaceKey = GlobalKey();
  late final AnimationController _snapBackController;
  double _dragOffset = 0.0;
  double _snapStartOffset = 0.0;
  bool _closeDispatched = false;

  bool get _isVertical =>
      widget.side == TrSheetSide.top || widget.side == TrSheetSide.bottom;

  @override
  void initState() {
    super.initState();
    _snapBackController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
    )..addListener(_handleSnapTick);
  }

  @override
  void didUpdateWidget(covariant TrSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.side != widget.side) {
      _dragOffset = 0.0;
      _closeDispatched = false;
    }
  }

  void _handleSnapTick() {
    if (!mounted) {
      return;
    }
    final t = Curves.easeOutCubic.transform(_snapBackController.value);
    setState(() {
      _dragOffset = _snapStartOffset * (1.0 - t);
    });
  }

  @override
  void dispose() {
    _snapBackController.removeListener(_handleSnapTick);
    _snapBackController.dispose();
    super.dispose();
  }

  double _dismissDirectionSign() {
    return switch (widget.side) {
      TrSheetSide.bottom || TrSheetSide.right => 1.0,
      TrSheetSide.top || TrSheetSide.left => -1.0,
    };
  }

  void _handleDragUpdate(double primaryDelta) {
    if (!widget.draggable || _closeDispatched) {
      return;
    }
    _snapBackController.stop();
    final sign = _dismissDirectionSign();
    final directedDelta = primaryDelta * sign;
    setState(() {
      _dragOffset = math.max(0.0, _dragOffset + directedDelta);
    });
  }

  void _handleDragEnd(
    double primaryVelocity,
    TrSheetStyle effectiveStyle,
    VoidCallback? onClose,
  ) {
    if (!widget.draggable || _closeDispatched) {
      return;
    }
    final sign = _dismissDirectionSign();
    final directedVelocity = primaryVelocity * sign;

    final box = _surfaceKey.currentContext?.findRenderObject() as RenderBox?;
    final extent = box != null && box.hasSize
        ? (_isVertical ? box.size.height : box.size.width)
        : 240.0;

    final exceedsDistance =
        extent > 0 &&
        (_dragOffset / extent) >= effectiveStyle.dismissDragThreshold;
    final exceedsVelocity =
        directedVelocity >= effectiveStyle.dismissVelocityThreshold;

    if ((exceedsDistance || exceedsVelocity) && onClose != null) {
      _closeDispatched = true;
      onClose();
      return;
    }

    if (_dragOffset > 0.0) {
      final disableAnimations =
          MediaQuery.maybeDisableAnimationsOf(context) ?? false;
      if (disableAnimations) {
        setState(() {
          _dragOffset = 0.0;
        });
      } else {
        _snapStartOffset = _dragOffset;
        _snapBackController.forward(from: 0.0);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrSheetStyle.inherit(theme);
    final l10n = TrLocalizations.of(context);
    final effectiveLabel = widget.semanticsLabel ?? l10n.sheetLabel;
    final effectiveOnClose =
        widget.onClose ?? _TrSheetRouteScope.maybeOnClose(context);
    final textDirection = Directionality.maybeOf(context) ?? TextDirection.ltr;

    final resolvedRadius = _resolveEdgeBorderRadius(
      effectiveStyle.borderRadius.resolve(textDirection),
      widget.side,
    );
    final resolvedBorder = _resolveEdgeBorder(
      effectiveStyle.borderColor,
      effectiveStyle.borderWidth,
      widget.side,
    );

    final alignment = switch (widget.side) {
      TrSheetSide.top => Alignment.topCenter,
      TrSheetSide.bottom => Alignment.bottomCenter,
      TrSheetSide.left => Alignment.centerLeft,
      TrSheetSide.right => Alignment.centerRight,
    };

    final translation = switch (widget.side) {
      TrSheetSide.bottom => Offset(0.0, _dragOffset),
      TrSheetSide.top => Offset(0.0, -_dragOffset),
      TrSheetSide.right => Offset(_dragOffset, 0.0),
      TrSheetSide.left => Offset(-_dragOffset, 0.0),
    };

    return Semantics(
      container: true,
      scopesRoute: true,
      namesRoute: true,
      explicitChildNodes: true,
      role: SemanticsRole.dialog,
      label: effectiveLabel,
      child: LayoutBuilder(
        builder: (context, viewportConstraints) {
          final effectiveConstraints = _resolveSurfaceConstraints(
            viewportConstraints,
            effectiveStyle,
          );

          Widget surface = DecoratedBox(
            key: _surfaceKey,
            decoration: BoxDecoration(
              color: effectiveStyle.backgroundColor,
              borderRadius: resolvedRadius,
              border: resolvedBorder,
              boxShadow: effectiveStyle.shadows,
            ),
            child: ClipRRect(
              borderRadius: resolvedRadius,
              child: Material(
                type: MaterialType.transparency,
                child: _buildInnerContent(
                  context,
                  effectiveStyle,
                  viewportConstraints,
                  theme.borderRadius.full,
                ),
              ),
            ),
          );

          if (widget.draggable) {
            surface = GestureDetector(
              behavior: HitTestBehavior.translucent,
              onVerticalDragUpdate: _isVertical
                  ? (details) => _handleDragUpdate(details.primaryDelta ?? 0.0)
                  : null,
              onVerticalDragEnd: _isVertical
                  ? (details) => _handleDragEnd(
                      details.primaryVelocity ?? 0.0,
                      effectiveStyle,
                      effectiveOnClose,
                    )
                  : null,
              onHorizontalDragUpdate: !_isVertical
                  ? (details) => _handleDragUpdate(details.primaryDelta ?? 0.0)
                  : null,
              onHorizontalDragEnd: !_isVertical
                  ? (details) => _handleDragEnd(
                      details.primaryVelocity ?? 0.0,
                      effectiveStyle,
                      effectiveOnClose,
                    )
                  : null,
              child: surface,
            );
          }

          return Align(
            alignment: alignment,
            child: FocusScope(
              autofocus: true,
              child: Transform.translate(
                offset: translation,
                child: ConstrainedBox(
                  constraints: effectiveConstraints,
                  child: surface,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInnerContent(
    BuildContext context,
    TrSheetStyle effectiveStyle,
    BoxConstraints viewportConstraints,
    BorderRadius dragHandleRadius,
  ) {
    final handle = widget.showDragHandle
        ? _buildDragHandle(effectiveStyle, dragHandleRadius)
        : null;
    final hasBoundedHeight = viewportConstraints.hasBoundedHeight;

    final bodyContent = hasBoundedHeight
        ? Flexible(child: SingleChildScrollView(child: widget.child))
        : widget.child;

    Widget content = Padding(
      padding: effectiveStyle.padding,
      child: _isVertical
          ? Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (widget.side == TrSheetSide.bottom &&
                    handle != null) ...<Widget>[
                  Center(child: handle),
                  SizedBox(height: effectiveStyle.dragHandleGap),
                ],
                bodyContent,
                if (widget.side == TrSheetSide.top &&
                    handle != null) ...<Widget>[
                  SizedBox(height: effectiveStyle.dragHandleGap),
                  Center(child: handle),
                ],
              ],
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: hasBoundedHeight
                  ? CrossAxisAlignment.stretch
                  : CrossAxisAlignment.start,
              children: <Widget>[
                if (widget.side == TrSheetSide.right &&
                    handle != null) ...<Widget>[
                  Center(child: handle),
                  SizedBox(width: effectiveStyle.dragHandleGap),
                ],
                Expanded(
                  child: hasBoundedHeight
                      ? SingleChildScrollView(child: widget.child)
                      : widget.child,
                ),
                if (widget.side == TrSheetSide.left &&
                    handle != null) ...<Widget>[
                  SizedBox(width: effectiveStyle.dragHandleGap),
                  Center(child: handle),
                ],
              ],
            ),
    );

    if (widget.useSafeArea) {
      content = SafeArea(
        top: widget.side != TrSheetSide.bottom,
        bottom: widget.side != TrSheetSide.top,
        left: widget.side != TrSheetSide.right,
        right: widget.side != TrSheetSide.left,
        child: content,
      );
    }

    return content;
  }

  Widget _buildDragHandle(
    TrSheetStyle effectiveStyle,
    BorderRadius dragHandleRadius,
  ) {
    final size = _isVertical
        ? effectiveStyle.dragHandleSize
        : Size(
            effectiveStyle.dragHandleSize.height,
            effectiveStyle.dragHandleSize.width,
          );
    return ExcludeSemantics(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: effectiveStyle.dragHandleColor,
          borderRadius: dragHandleRadius,
        ),
        child: SizedBox(width: size.width, height: size.height),
      ),
    );
  }

  BoxConstraints _resolveSurfaceConstraints(
    BoxConstraints viewportConstraints,
    TrSheetStyle effectiveStyle,
  ) {
    if (widget.constraints != null) {
      return widget.constraints!;
    }
    final hasBoundedWidth = viewportConstraints.hasBoundedWidth;
    final hasBoundedHeight = viewportConstraints.hasBoundedHeight;

    if (_isVertical) {
      final maxHeight = hasBoundedHeight
          ? viewportConstraints.maxHeight * effectiveStyle.maxVerticalRatio
          : double.infinity;
      return BoxConstraints(
        minWidth: hasBoundedWidth ? viewportConstraints.maxWidth : 0.0,
        maxWidth: hasBoundedWidth
            ? viewportConstraints.maxWidth
            : double.infinity,
        maxHeight: maxHeight,
      );
    }

    final maxWidth = hasBoundedWidth
        ? math.min(
            effectiveStyle.maxHorizontalExtent,
            viewportConstraints.maxWidth * 0.9,
          )
        : effectiveStyle.maxHorizontalExtent;
    return BoxConstraints(
      minWidth: math.min(200.0, maxWidth),
      maxWidth: maxWidth,
      minHeight: hasBoundedHeight ? viewportConstraints.maxHeight : 0.0,
      maxHeight: hasBoundedHeight
          ? viewportConstraints.maxHeight
          : double.infinity,
    );
  }

  BorderRadius _resolveEdgeBorderRadius(BorderRadius base, TrSheetSide side) {
    return switch (side) {
      TrSheetSide.bottom => BorderRadius.only(
        topLeft: base.topLeft,
        topRight: base.topRight,
      ),
      TrSheetSide.top => BorderRadius.only(
        bottomLeft: base.bottomLeft,
        bottomRight: base.bottomRight,
      ),
      TrSheetSide.left => BorderRadius.only(
        topRight: base.topRight,
        bottomRight: base.bottomRight,
      ),
      TrSheetSide.right => BorderRadius.only(
        topLeft: base.topLeft,
        bottomLeft: base.bottomLeft,
      ),
    };
  }

  Border? _resolveEdgeBorder(Color color, double width, TrSheetSide side) {
    if (width <= 0.0) {
      return null;
    }
    final borderSide = BorderSide(color: color, width: width);
    return switch (side) {
      TrSheetSide.bottom => Border(top: borderSide),
      TrSheetSide.top => Border(bottom: borderSide),
      TrSheetSide.left => Border(right: borderSide),
      TrSheetSide.right => Border(left: borderSide),
    };
  }
}
