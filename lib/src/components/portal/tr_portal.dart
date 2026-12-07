import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/_internal/internal.dart';
import 'package:trama_ui/src/components/portal/tr_portal_controller.dart';

/// Assinatura para construir o conteúdo do overlay de um [TrPortal].
typedef TrPortalBuilder =
    Widget Function(BuildContext context, TrPortalController controller);

/// Renderiza um portal de overlay ancorado sobre o [Overlay] mais próximo usando
/// [OverlayPortal], [CompositedTransformTarget] e posicionamento sensível à viewport
/// (`flip` / `shift`).
class TrPortal extends StatefulWidget {
  /// Cria um [TrPortal].
  const TrPortal({
    required this.portalBuilder,
    required this.child,
    this.controller,
    this.targetAnchor = AlignmentDirectional.bottomStart,
    this.followerAnchor = AlignmentDirectional.topStart,
    this.offset = Offset.zero,
    this.overflow = TrPortalOverflowStrategy.flipThenShift,
    this.viewportPadding = const EdgeInsets.all(8),
    this.viewInsets,
    this.showWhenUnlinked = false,
    super.key,
  });

  /// Constrói o conteúdo do overlay posicionado em relação a [child].
  final TrPortalBuilder portalBuilder;

  /// Widget alvo de ancoragem renderizado inline na árvore de widgets.
  final Widget child;

  /// Controlador externo opcional. Se omitido, um [TrPortalController] interno
  /// é criado e descartado automaticamente.
  final TrPortalController? controller;

  /// Ponto de ancoragem em [child] ao qual [followerAnchor] será alinhado.
  final AlignmentGeometry targetAnchor;

  /// Ponto de ancoragem no conteúdo do portal alinhado a [targetAnchor].
  final AlignmentGeometry followerAnchor;

  /// Deslocamento adicional aplicado após o alinhamento da âncora.
  final Offset offset;

  /// Estratégia de tratamento de overflow quando o portal excede os limites seguros da viewport.
  final TrPortalOverflowStrategy overflow;

  /// Preenchimento seguro mantido nas bordas da viewport durante o cálculo de flip/shift.
  final EdgeInsets viewportPadding;

  /// Substituição opcional dos view insets. Por padrão usa `MediaQuery.viewInsetsOf(context)`.
  final EdgeInsets? viewInsets;

  /// Indica se o seguidor permanece visível quando seu líder não está vinculado.
  final bool showWhenUnlinked;

  @override
  State<TrPortal> createState() => _TrPortalState();
}

class _TrPortalState extends State<TrPortal> {
  final OverlayPortalController _overlayController = OverlayPortalController();
  final LayerLink _layerLink = LayerLink();
  final GlobalKey _targetKey = GlobalKey();
  TrPortalController? _internalController;
  bool _pendingTargetMeasure = false;

  TrPortalController get _effectiveController =>
      widget.controller ?? (_internalController ??= TrPortalController());

  @override
  void initState() {
    super.initState();
    _effectiveController.addListener(_onControllerChanged);
    if (_effectiveController.isShowing) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _applyOverlayVisibility();
      });
    }
  }

  @override
  void didUpdateWidget(covariant TrPortal oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previousController = oldWidget.controller ?? _internalController;
      previousController?.removeListener(_onControllerChanged);

      if (widget.controller != null && _internalController != null) {
        _internalController!.dispose();
        _internalController = null;
      }

      _effectiveController.addListener(_onControllerChanged);
      _syncOverlayVisibility();
    }
  }

  void _onControllerChanged() {
    _syncOverlayVisibility();
  }

  void _syncOverlayVisibility() {
    if (!mounted) {
      return;
    }
    final wantShow = _effectiveController.isShowing;
    if (wantShow == _overlayController.isShowing) {
      return;
    }

    final phase = SchedulerBinding.instance.schedulerPhase;
    if (phase == SchedulerPhase.persistentCallbacks ||
        phase == SchedulerPhase.midFrameMicrotasks) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _applyOverlayVisibility();
      });
    } else {
      _applyOverlayVisibility();
    }
  }

  void _applyOverlayVisibility() {
    if (!mounted) {
      return;
    }
    final wantShow = _effectiveController.isShowing;
    if (wantShow && !_overlayController.isShowing) {
      _overlayController.show();
    } else if (!wantShow && _overlayController.isShowing) {
      _overlayController.hide();
    }
  }

  void _scheduleTargetRemeasure() {
    if (_pendingTargetMeasure) {
      return;
    }
    _pendingTargetMeasure = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pendingTargetMeasure = false;
      if (mounted && _effectiveController.isShowing) {
        setState(() {});
      }
    });
  }

  Rect? _resolveTargetRect(RenderBox? overlayBox) {
    final targetBox =
        _targetKey.currentContext?.findRenderObject() as RenderBox?;
    if (targetBox == null || !targetBox.attached || !targetBox.hasSize) {
      return null;
    }
    final origin = (overlayBox != null && overlayBox.attached)
        ? targetBox.localToGlobal(Offset.zero, ancestor: overlayBox)
        : targetBox.localToGlobal(Offset.zero);
    return origin & targetBox.size;
  }

  @override
  void dispose() {
    (widget.controller ?? _internalController)?.removeListener(
      _onControllerChanged,
    );
    _internalController?.dispose();
    _internalController = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      key: _targetKey,
      link: _layerLink,
      child: OverlayPortal(
        controller: _overlayController,
        overlayChildBuilder: _buildOverlayChild,
        child: widget.child,
      ),
    );
  }

  Widget _buildOverlayChild(BuildContext overlayContext) {
    final textDirection =
        Directionality.maybeOf(overlayContext) ?? TextDirection.ltr;
    final resolvedTargetAnchor = widget.targetAnchor.resolve(textDirection);
    final resolvedFollowerAnchor = widget.followerAnchor.resolve(textDirection);

    final overlay = Overlay.maybeOf(overlayContext);
    final overlayRenderBox =
        overlay?.context.findRenderObject() as RenderBox?;
    final viewportSize = (overlayRenderBox != null && overlayRenderBox.hasSize)
        ? overlayRenderBox.size
        : MediaQuery.sizeOf(overlayContext);
    final effectiveViewInsets =
        widget.viewInsets ?? MediaQuery.viewInsetsOf(overlayContext);

    final targetRect = _resolveTargetRect(overlayRenderBox);
    if (targetRect == null) {
      _scheduleTargetRemeasure();
    }

    final maxWidth =
        (viewportSize.width -
                widget.viewportPadding.horizontal -
                effectiveViewInsets.horizontal)
            .clamp(0.0, viewportSize.width);
    final maxHeight =
        (viewportSize.height -
                widget.viewportPadding.vertical -
                effectiveViewInsets.vertical)
            .clamp(0.0, viewportSize.height);

    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        Positioned(
          left: 0,
          top: 0,
          child: _TrPortalFollower(
            link: _layerLink,
            targetRect: targetRect,
            viewportSize: viewportSize,
            viewInsets: effectiveViewInsets,
            viewportPadding: widget.viewportPadding,
            targetAnchor: resolvedTargetAnchor,
            followerAnchor: resolvedFollowerAnchor,
            offset: widget.offset,
            overflow: widget.overflow,
            showWhenUnlinked: widget.showWhenUnlinked,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: maxWidth,
                maxHeight: maxHeight,
              ),
              child: widget.portalBuilder(overlayContext, _effectiveController),
            ),
          ),
        ),
      ],
    );
  }
}

class _TrPortalFollower extends SingleChildRenderObjectWidget {
  const _TrPortalFollower({
    required this.link,
    required this.targetRect,
    required this.viewportSize,
    required this.viewInsets,
    required this.viewportPadding,
    required this.targetAnchor,
    required this.followerAnchor,
    required this.offset,
    required this.overflow,
    required this.showWhenUnlinked,
    required super.child,
  });

  final LayerLink link;
  final Rect? targetRect;
  final Size viewportSize;
  final EdgeInsets viewInsets;
  final EdgeInsets viewportPadding;
  final Alignment targetAnchor;
  final Alignment followerAnchor;
  final Offset offset;
  final TrPortalOverflowStrategy overflow;
  final bool showWhenUnlinked;

  @override
  _RenderTrPortalFollower createRenderObject(BuildContext context) {
    return _RenderTrPortalFollower(
      link: link,
      targetRect: targetRect,
      viewportSize: viewportSize,
      viewInsets: viewInsets,
      viewportPadding: viewportPadding,
      baseTargetAnchor: targetAnchor,
      baseFollowerAnchor: followerAnchor,
      baseOffset: offset,
      overflow: overflow,
      showWhenUnlinked: showWhenUnlinked,
    );
  }

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderTrPortalFollower renderObject,
  ) {
    renderObject
      ..link = link
      ..targetRect = targetRect
      ..viewportSize = viewportSize
      ..viewInsets = viewInsets
      ..viewportPadding = viewportPadding
      ..baseTargetAnchor = targetAnchor
      ..baseFollowerAnchor = followerAnchor
      ..baseOffset = offset
      ..overflow = overflow
      ..showWhenUnlinked = showWhenUnlinked;
  }
}

class _RenderTrPortalFollower extends RenderFollowerLayer {
  _RenderTrPortalFollower({
    required super.link,
    required Rect? targetRect,
    required Size viewportSize,
    required EdgeInsets viewInsets,
    required EdgeInsets viewportPadding,
    required Alignment baseTargetAnchor,
    required Alignment baseFollowerAnchor,
    required Offset baseOffset,
    required TrPortalOverflowStrategy overflow,
    required super.showWhenUnlinked,
  }) : _targetRect = targetRect,
       _viewportSize = viewportSize,
       _viewInsets = viewInsets,
       _viewportPadding = viewportPadding,
       _baseTargetAnchor = baseTargetAnchor,
       _baseFollowerAnchor = baseFollowerAnchor,
       _baseOffset = baseOffset,
       _overflow = overflow,
       super(
         leaderAnchor: baseTargetAnchor,
         followerAnchor: baseFollowerAnchor,
         offset: baseOffset,
       );

  Rect? _targetRect;
  set targetRect(Rect? value) {
    if (_targetRect == value) return;
    _targetRect = value;
    markNeedsLayout();
  }

  Size _viewportSize;
  set viewportSize(Size value) {
    if (_viewportSize == value) return;
    _viewportSize = value;
    markNeedsLayout();
  }

  EdgeInsets _viewInsets;
  set viewInsets(EdgeInsets value) {
    if (_viewInsets == value) return;
    _viewInsets = value;
    markNeedsLayout();
  }

  EdgeInsets _viewportPadding;
  set viewportPadding(EdgeInsets value) {
    if (_viewportPadding == value) return;
    _viewportPadding = value;
    markNeedsLayout();
  }

  Alignment _baseTargetAnchor;
  set baseTargetAnchor(Alignment value) {
    if (_baseTargetAnchor == value) return;
    _baseTargetAnchor = value;
    markNeedsLayout();
  }

  Alignment _baseFollowerAnchor;
  set baseFollowerAnchor(Alignment value) {
    if (_baseFollowerAnchor == value) return;
    _baseFollowerAnchor = value;
    markNeedsLayout();
  }

  Offset _baseOffset;
  set baseOffset(Offset value) {
    if (_baseOffset == value) return;
    _baseOffset = value;
    markNeedsLayout();
  }

  TrPortalOverflowStrategy _overflow;
  set overflow(TrPortalOverflowStrategy value) {
    if (_overflow == value) return;
    _overflow = value;
    markNeedsLayout();
  }

  @override
  void performLayout() {
    super.performLayout();

    final rect = _targetRect;
    if (rect == null) {
      leaderAnchor = _baseTargetAnchor;
      followerAnchor = _baseFollowerAnchor;
      offset = _baseOffset;
      return;
    }

    final placement = computeTrPortalPlacement(
      targetRect: rect,
      followerSize: size,
      viewportSize: _viewportSize,
      viewInsets: _viewInsets,
      padding: _viewportPadding,
      targetAnchor: _baseTargetAnchor,
      followerAnchor: _baseFollowerAnchor,
      offset: _baseOffset,
      overflow: _overflow,
    );

    final rawTopLeft =
        placement.targetAnchor.withinRect(rect) -
        placement.followerAnchor.alongSize(size);
    final followerOffset = placement.offset - rawTopLeft;

    leaderAnchor = placement.targetAnchor;
    followerAnchor = placement.followerAnchor;
    offset = followerOffset;
  }
}
