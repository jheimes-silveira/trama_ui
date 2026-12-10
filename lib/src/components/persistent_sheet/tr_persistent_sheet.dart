import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/persistent_sheet/tr_persistent_sheet_controller.dart';
import 'package:trama_ui/src/components/persistent_sheet/tr_persistent_sheet_style.dart';
import 'package:trama_ui/src/components/sheet/tr_sheet.dart';
import 'package:trama_ui/src/localization/tr_localizations.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Assinatura do construtor de conteúdo de [TrPersistentSheet] que recebe o
/// [TrPersistentSheetController] ativo.
typedef TrPersistentSheetBuilder = Widget Function(
  BuildContext context,
  TrPersistentSheetController controller,
);

/// Exibe uma folha persistente não modal integrada ao [TrScaffold] (por meio
/// de seu [Scaffold] subjacente quando `side == TrSheetSide.bottom`) ou por
/// meio de uma [OverlayEntry] sem barreira, permitindo interação simultânea
/// com o conteúdo principal subjacente.
TrPersistentSheetController showTrPersistentSheet({
  required BuildContext context,
  required TrPersistentSheetBuilder builder,
  TrPersistentSheetController? controller,
  TrSheetSide side = TrSheetSide.bottom,
  TrPersistentSheetStyle? style,
  BoxConstraints? constraints,
  bool draggable = true,
  bool showDragHandle = true,
  bool useSafeArea = true,
  String? semanticsLabel,
}) {
  final effectiveController =
      controller ?? TrPersistentSheetController(initialOpen: true);
  effectiveController.open();

  final scaffoldState = Scaffold.maybeOf(context);
  if (side == TrSheetSide.bottom && scaffoldState != null) {
    var closed = false;
    PersistentBottomSheetController? scaffoldSheetController;

    void closeScaffoldSheet() {
      if (closed) {
        return;
      }
      closed = true;
      final ctrl = scaffoldSheetController;
      scaffoldSheetController = null;
      if (ctrl != null) {
        try {
          ctrl.close();
        } on FlutterError {
          // Ignora se o Scaffold já tiver sido desmontado.
        }
      }
    }

    effectiveController.attachCloseHook(closeScaffoldSheet);

    final sheetController = scaffoldState.showBottomSheet(
      (sheetContext) => _TrPersistentSheetSurface(
        side: side,
        style: style,
        constraints: constraints,
        draggable: draggable,
        showDragHandle: showDragHandle,
        useSafeArea: useSafeArea,
        semanticsLabel: semanticsLabel,
        onClose: effectiveController.close,
        child: builder(sheetContext, effectiveController),
      ),
      backgroundColor: Colors.transparent,
      elevation: 0,
      enableDrag: false,
    );
    scaffoldSheetController = sheetController;

    sheetController.closed.whenComplete(() {
      closed = true;
      scaffoldSheetController = null;
      effectiveController.attachCloseHook(null);
      effectiveController.close();
    });

    return effectiveController;
  }

  final overlay = Overlay.maybeOf(context, rootOverlay: true);
  if (overlay == null) {
    return effectiveController;
  }

  var removed = false;
  late final OverlayEntry entry;

  void removeEntry() {
    if (removed) {
      return;
    }
    removed = true;
    effectiveController.attachCloseHook(null);
    if (entry.mounted) {
      entry.remove();
    }
  }

  entry = OverlayEntry(
    builder: (overlayContext) {
      return _TrOverlayPersistentSheet(
        controller: effectiveController,
        side: side,
        style: style,
        constraints: constraints,
        draggable: draggable,
        showDragHandle: showDragHandle,
        useSafeArea: useSafeArea,
        semanticsLabel: semanticsLabel,
        builder: builder,
        onDismissed: removeEntry,
      );
    },
  );

  overlay.insert(entry);
  return effectiveController;
}

/// Folha persistente não modal compatível com `TrScaffold.bottomSheet` e
/// layouts independentes, permitindo interação simultânea com o conteúdo
/// subjacente e fechamento idempotente via [TrPersistentSheetController].
class TrPersistentSheet extends StatefulWidget {
  /// Cria um [TrPersistentSheet].
  const TrPersistentSheet({
    this.controller,
    this.child,
    this.builder,
    this.side = TrSheetSide.bottom,
    this.style,
    this.constraints,
    this.draggable = true,
    this.showDragHandle = true,
    this.useSafeArea = true,
    this.onClose,
    this.semanticsLabel,
    super.key,
  }) : assert(
         child != null || builder != null,
         'Either child or builder must be provided to TrPersistentSheet.',
       );

  /// Auxiliar imperativo equivalente a [showTrPersistentSheet].
  static TrPersistentSheetController show({
    required BuildContext context,
    required TrPersistentSheetBuilder builder,
    TrPersistentSheetController? controller,
    TrSheetSide side = TrSheetSide.bottom,
    TrPersistentSheetStyle? style,
    BoxConstraints? constraints,
    bool draggable = true,
    bool showDragHandle = true,
    bool useSafeArea = true,
    String? semanticsLabel,
  }) {
    return showTrPersistentSheet(
      context: context,
      builder: builder,
      controller: controller,
      side: side,
      style: style,
      constraints: constraints,
      draggable: draggable,
      showDragHandle: showDragHandle,
      useSafeArea: useSafeArea,
      semanticsLabel: semanticsLabel,
    );
  }

  /// Controlador externo opcional que gerencia a visibilidade aberto/fechado.
  final TrPersistentSheetController? controller;

  /// Widget de conteúdo estático renderizado dentro da folha.
  final Widget? child;

  /// Construtor que recebe o [TrPersistentSheetController] ativo.
  final TrPersistentSheetBuilder? builder;

  /// Borda do contêiner onde a folha persistente é ancorada.
  final TrSheetSide side;

  /// Sobrescrita opcional de estilo visual. O padrão é [TrPersistentSheetStyle.inherit].
  final TrPersistentSheetStyle? style;

  /// Restrições de tamanho opcionais que sobrescrevem os padrões de [TrPersistentSheetStyle].
  final BoxConstraints? constraints;

  /// Indica se arrastar ao longo do eixo de dispensa fecha a folha.
  final bool draggable;

  /// Indica se uma alça de arrasto centralizada deve ser renderizada na borda interna.
  final bool showDragHandle;

  /// Indica se o conteúdo interno respeita os espaçamentos de área segura do sistema.
  final bool useSafeArea;

  /// Callback opcional invocado quando a folha fecha.
  final VoidCallback? onClose;

  /// Rótulo de acessibilidade opcional. O padrão é [TrLocalizations.sheetLabel].
  final String? semanticsLabel;

  @override
  State<TrPersistentSheet> createState() => _TrPersistentSheetState();
}

class _TrPersistentSheetState extends State<TrPersistentSheet>
    with SingleTickerProviderStateMixin {
  TrPersistentSheetController? _internalController;
  late final AnimationController _animationController;
  bool _disableAnimations = false;

  TrPersistentSheetController get _effectiveController =>
      widget.controller ??
      (_internalController ??= TrPersistentSheetController(initialOpen: true));

  bool get _isVertical =>
      widget.side == TrSheetSide.top || widget.side == TrSheetSide.bottom;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      value: _effectiveController.isOpen ? 1.0 : 0.0,
    )..addStatusListener(_handleAnimationStatus);
    _effectiveController.addListener(_handleControllerChanged);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _disableAnimations = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
  }

  @override
  void didUpdateWidget(covariant TrPersistentSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      if (previous != null && !previous.isDisposed) {
        previous.removeListener(_handleControllerChanged);
      }

      if (widget.controller != null && _internalController != null) {
        _internalController!.dispose();
        _internalController = null;
      }

      _effectiveController.addListener(_handleControllerChanged);
      _syncVisibility();
    }
  }

  void _handleAnimationStatus(AnimationStatus status) {
    if (mounted && status == AnimationStatus.dismissed) {
      setState(() {});
    }
  }

  void _handleControllerChanged() {
    _syncVisibility();
  }

  void _syncVisibility() {
    if (!mounted) {
      return;
    }
    final targetOpen = _effectiveController.isOpen;
    final theme = TrTheme.of(context);
    final effectiveStyle =
        widget.style ?? TrPersistentSheetStyle.inherit(theme);

    if (_disableAnimations ||
        effectiveStyle.transitionDuration <= Duration.zero) {
      _animationController.value = targetOpen ? 1.0 : 0.0;
      setState(() {});
      return;
    }

    if (targetOpen) {
      setState(() {});
      _animationController.animateTo(
        1.0,
        duration: effectiveStyle.transitionDuration,
        curve: effectiveStyle.transitionCurve,
      );
    } else {
      _animationController.animateBack(
        0.0,
        duration: effectiveStyle.transitionDuration,
        curve: effectiveStyle.transitionCurve,
      );
    }
  }

  void _handleClose() {
    _effectiveController.close();
    widget.onClose?.call();
  }

  @override
  void dispose() {
    final activeController = widget.controller ?? _internalController;
    if (activeController != null && !activeController.isDisposed) {
      activeController.removeListener(_handleControllerChanged);
    }
    _internalController?.dispose();
    _internalController = null;
    _animationController.removeStatusListener(_handleAnimationStatus);
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isVisible =
        _effectiveController.isOpen || !_animationController.isDismissed;
    if (!isVisible) {
      return const SizedBox.shrink();
    }

    final builtChild =
        widget.builder?.call(context, _effectiveController) ?? widget.child!;

    final surface = _TrPersistentSheetSurface(
      side: widget.side,
      style: widget.style,
      constraints: widget.constraints,
      draggable: widget.draggable,
      showDragHandle: widget.showDragHandle,
      useSafeArea: widget.useSafeArea,
      semanticsLabel: widget.semanticsLabel,
      onClose: _handleClose,
      child: builtChild,
    );

    if (_disableAnimations) {
      return surface;
    }

    return AnimatedBuilder(
      animation: _animationController,
      child: surface,
      builder: (context, child) {
        final factor = _animationController.value.clamp(0.0, 1.0);
        return ClipRect(
          child: Align(
            alignment: _alignmentForSide(widget.side),
            heightFactor: _isVertical ? factor : null,
            widthFactor: !_isVertical ? factor : null,
            child: ExcludeFocus(
              excluding: factor == 0.0,
              child: ExcludeSemantics(excluding: factor == 0.0, child: child),
            ),
          ),
        );
      },
    );
  }
}

class _TrOverlayPersistentSheet extends StatefulWidget {
  const _TrOverlayPersistentSheet({
    required this.controller,
    required this.side,
    required this.draggable,
    required this.showDragHandle,
    required this.useSafeArea,
    required this.builder,
    required this.onDismissed,
    this.style,
    this.constraints,
    this.semanticsLabel,
  });

  final TrPersistentSheetController controller;
  final TrSheetSide side;
  final TrPersistentSheetStyle? style;
  final BoxConstraints? constraints;
  final bool draggable;
  final bool showDragHandle;
  final bool useSafeArea;
  final String? semanticsLabel;
  final TrPersistentSheetBuilder builder;
  final VoidCallback onDismissed;

  @override
  State<_TrOverlayPersistentSheet> createState() =>
      _TrOverlayPersistentSheetState();
}

class _TrOverlayPersistentSheetState extends State<_TrOverlayPersistentSheet>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  bool _disableAnimations = false;
  bool _hasStarted = false;
  bool _isClosing = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(vsync: this)
      ..addStatusListener(_handleStatusChanged);
    widget.controller.addListener(_handleControllerChanged);
    widget.controller.attachCloseHook(_handleExternalClose);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _disableAnimations = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (!_hasStarted) {
      _hasStarted = true;
      final theme = TrTheme.of(context);
      final effectiveStyle =
          widget.style ?? TrPersistentSheetStyle.inherit(theme);
      if (_disableAnimations ||
          effectiveStyle.transitionDuration <= Duration.zero) {
        _animationController.value = widget.controller.isOpen ? 1.0 : 0.0;
      } else if (widget.controller.isOpen) {
        _animationController.animateTo(
          1.0,
          duration: effectiveStyle.transitionDuration,
          curve: effectiveStyle.transitionCurve,
        );
      }
    }
  }

  void _handleExternalClose() {
    if (_isClosing) {
      return;
    }
    _isClosing = true;
    if (!mounted) {
      widget.onDismissed();
      return;
    }
    final theme = TrTheme.of(context);
    final effectiveStyle =
        widget.style ?? TrPersistentSheetStyle.inherit(theme);
    if (_disableAnimations ||
        effectiveStyle.transitionDuration <= Duration.zero) {
      widget.onDismissed();
      return;
    }
    _animationController.animateBack(
      0.0,
      duration: effectiveStyle.transitionDuration,
      curve: effectiveStyle.transitionCurve,
    );
  }

  void _handleControllerChanged() {
    if (!widget.controller.isOpen) {
      _handleExternalClose();
    }
  }

  void _handleStatusChanged(AnimationStatus status) {
    if (status == AnimationStatus.dismissed && !widget.controller.isOpen) {
      widget.onDismissed();
    }
  }

  @override
  void dispose() {
    if (!widget.controller.isDisposed) {
      widget.controller.removeListener(_handleControllerChanged);
      widget.controller.attachCloseHook(null);
    }
    _animationController.removeStatusListener(_handleStatusChanged);
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final surface = _TrPersistentSheetSurface(
      side: widget.side,
      style: widget.style,
      constraints: widget.constraints,
      draggable: widget.draggable,
      showDragHandle: widget.showDragHandle,
      useSafeArea: widget.useSafeArea,
      semanticsLabel: widget.semanticsLabel,
      onClose: widget.controller.close,
      child: widget.builder(context, widget.controller),
    );

    final beginOffset = switch (widget.side) {
      TrSheetSide.top => const Offset(0.0, -1.0),
      TrSheetSide.bottom => const Offset(0.0, 1.0),
      TrSheetSide.left => const Offset(-1.0, 0.0),
      TrSheetSide.right => const Offset(1.0, 0.0),
    };

    return Align(
      alignment: _alignmentForSide(widget.side),
      child: _disableAnimations
          ? surface
          : SlideTransition(
              position: Tween<Offset>(
                begin: beginOffset,
                end: Offset.zero,
              ).animate(_animationController),
              child: surface,
            ),
    );
  }
}

class _TrPersistentSheetSurface extends StatefulWidget {
  const _TrPersistentSheetSurface({
    required this.side,
    required this.draggable,
    required this.showDragHandle,
    required this.useSafeArea,
    required this.onClose,
    required this.child,
    this.style,
    this.constraints,
    this.semanticsLabel,
  });

  final TrSheetSide side;
  final TrPersistentSheetStyle? style;
  final BoxConstraints? constraints;
  final bool draggable;
  final bool showDragHandle;
  final bool useSafeArea;
  final String? semanticsLabel;
  final VoidCallback onClose;
  final Widget child;

  @override
  State<_TrPersistentSheetSurface> createState() =>
      _TrPersistentSheetSurfaceState();
}

class _TrPersistentSheetSurfaceState extends State<_TrPersistentSheetSurface>
    with SingleTickerProviderStateMixin {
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

  double _dismissSign() {
    return switch (widget.side) {
      TrSheetSide.bottom || TrSheetSide.right => 1.0,
      TrSheetSide.top || TrSheetSide.left => -1.0,
    };
  }

  void _handleDragUpdate(double delta) {
    if (!widget.draggable || _closeDispatched) {
      return;
    }
    _snapBackController.stop();
    final directed = delta * _dismissSign();
    setState(() {
      _dragOffset = math.max(0.0, _dragOffset + directed);
    });
  }

  void _handleDragEnd(double velocity, TrPersistentSheetStyle effectiveStyle) {
    if (!widget.draggable || _closeDispatched) {
      return;
    }
    final directedVelocity = velocity * _dismissSign();
    final box = _surfaceKey.currentContext?.findRenderObject() as RenderBox?;
    final extent = box != null && box.hasSize
        ? (_isVertical ? box.size.height : box.size.width)
        : 200.0;

    final exceedsDistance =
        extent > 0 &&
        (_dragOffset / extent) >= effectiveStyle.dismissDragThreshold;
    final exceedsVelocity =
        directedVelocity >= effectiveStyle.dismissVelocityThreshold;

    if (exceedsDistance || exceedsVelocity) {
      _closeDispatched = true;
      widget.onClose();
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
    final effectiveStyle =
        widget.style ?? TrPersistentSheetStyle.inherit(theme);
    final l10n = TrLocalizations.of(context);
    final effectiveLabel = widget.semanticsLabel ?? l10n.sheetLabel;
    final textDirection = Directionality.maybeOf(context) ?? TextDirection.ltr;

    final resolvedRadius = _resolveEdgeRadius(
      effectiveStyle.borderRadius.resolve(textDirection),
      widget.side,
    );
    final resolvedBorder = _resolveEdgeBorder(
      effectiveStyle.borderColor,
      effectiveStyle.borderWidth,
      widget.side,
    );

    final translation = switch (widget.side) {
      TrSheetSide.bottom => Offset(0.0, _dragOffset),
      TrSheetSide.top => Offset(0.0, -_dragOffset),
      TrSheetSide.right => Offset(_dragOffset, 0.0),
      TrSheetSide.left => Offset(-_dragOffset, 0.0),
    };

    return LayoutBuilder(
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
              child: _buildContent(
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
                  )
                : null,
            onHorizontalDragUpdate: !_isVertical
                ? (details) => _handleDragUpdate(details.primaryDelta ?? 0.0)
                : null,
            onHorizontalDragEnd: !_isVertical
                ? (details) => _handleDragEnd(
                    details.primaryVelocity ?? 0.0,
                    effectiveStyle,
                  )
                : null,
            child: surface,
          );
        }

        return Semantics(
          container: true,
          explicitChildNodes: true,
          label: effectiveLabel,
          child: Transform.translate(
            offset: translation,
            child: ConstrainedBox(
              constraints: effectiveConstraints,
              child: surface,
            ),
          ),
        );
      },
    );
  }

  Widget _buildContent(
    TrPersistentSheetStyle effectiveStyle,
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
    TrPersistentSheetStyle effectiveStyle,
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
    TrPersistentSheetStyle effectiveStyle,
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

  BorderRadius _resolveEdgeRadius(BorderRadius base, TrSheetSide side) {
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
    final sideBorder = BorderSide(color: color, width: width);
    return switch (side) {
      TrSheetSide.bottom => Border(top: sideBorder),
      TrSheetSide.top => Border(bottom: sideBorder),
      TrSheetSide.left => Border(right: sideBorder),
      TrSheetSide.right => Border(left: sideBorder),
    };
  }
}

Alignment _alignmentForSide(TrSheetSide side) {
  return switch (side) {
    TrSheetSide.top => Alignment.topCenter,
    TrSheetSide.bottom => Alignment.bottomCenter,
    TrSheetSide.left => Alignment.centerLeft,
    TrSheetSide.right => Alignment.centerRight,
  };
}
