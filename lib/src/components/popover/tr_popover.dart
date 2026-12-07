import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/popover/tr_popover_controller.dart';
import 'package:trama_ui/src/components/popover/tr_popover_style.dart';
import 'package:trama_ui/src/components/portal/portal.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Assinatura para construir o conteúdo de sobreposição de um [TrPopover].
typedef TrPopoverBuilder =
    Widget Function(BuildContext context, TrPopoverController controller);

/// Assinatura para construir o widget alvo de ancoragem de um [TrPopover].
typedef TrPopoverTargetBuilder =
    Widget Function(
      BuildContext context,
      TrPopoverController controller,
      Widget? child,
    );

/// Superfície de popover ancorada construída sobre [TrPortal], com suporte a
/// posicionamento com inversão/deslocamento na viewport, fechamento por toque
/// externo via [TapRegion] e fechamento pela tecla `Escape`.
class TrPopover extends StatefulWidget {
  /// Cria um [TrPopover].
  const TrPopover({
    required this.popoverBuilder,
    this.builder,
    this.child,
    this.controller,
    this.style,
    this.targetAnchor = AlignmentDirectional.bottomStart,
    this.followerAnchor = AlignmentDirectional.topStart,
    this.offset,
    this.overflow = TrPortalOverflowStrategy.flipThenShift,
    this.viewportPadding = const EdgeInsets.all(8),
    this.dismissOnTapOutside = true,
    this.dismissOnEscape = true,
    this.autofocus = true,
    this.groupId,
    this.semanticsLabel,
    super.key,
  }) : assert(
         builder != null || child != null,
         'Either builder or child must be provided to TrPopover',
       );

  /// Constrói o conteúdo exibido dentro da superfície do popover ancorado.
  final TrPopoverBuilder popoverBuilder;

  /// Construtor opcional para o alvo de ancoragem que recebe o controlador ativo.
  final TrPopoverTargetBuilder? builder;

  /// Widget alvo de ancoragem estático opcional.
  final Widget? child;

  /// Controlador externo opcional. Se omitido, um controlador interno é utilizado.
  final TrPopoverController? controller;

  /// Sobrescrita opcional de estilo. O padrão é [TrPopoverStyle.inherit].
  final TrPopoverStyle? style;

  /// Ponto de ancoragem no widget alvo.
  final AlignmentGeometry targetAnchor;

  /// Ponto de ancoragem na superfície do popover alinhado a [targetAnchor].
  final AlignmentGeometry followerAnchor;

  /// Sobrescrita opcional de deslocamento. O padrão é [TrPopoverStyle.offset].
  final Offset? offset;

  /// Estratégia de transbordamento encaminhada para [TrPortal].
  final TrPortalOverflowStrategy overflow;

  /// Preenchimento seguro dentro das bordas da viewport encaminhado para [TrPortal].
  final EdgeInsets viewportPadding;

  /// Indica se tocar fora do alvo e do popover fecha o popover.
  final bool dismissOnTapOutside;

  /// Indica se pressionar `Escape` fecha o popover.
  final bool dismissOnEscape;

  /// Indica se o popover solicita foco ao ser aberto.
  final bool autofocus;

  /// [TapRegion.groupId] opcional compartilhado entre o alvo e o conteúdo do popover.
  final Object? groupId;

  /// Rótulo de acessibilidade opcional para a superfície do popover.
  final String? semanticsLabel;

  @override
  State<TrPopover> createState() => _TrPopoverState();
}

class _TrPopoverState extends State<TrPopover> {
  final TrPortalController _portalController = TrPortalController();
  final FocusScopeNode _focusScopeNode = FocusScopeNode();
  final Object _defaultGroupId = Object();
  TrPopoverController? _internalController;
  bool _keyboardHandlerRegistered = false;

  TrPopoverController get _effectiveController =>
      widget.controller ?? (_internalController ??= TrPopoverController());

  Object get _effectiveGroupId => widget.groupId ?? _defaultGroupId;

  @override
  void initState() {
    super.initState();
    _effectiveController.addListener(_onControllerChanged);
    _syncPortalVisibility();
  }

  @override
  void didUpdateWidget(covariant TrPopover oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      final previous = oldWidget.controller ?? _internalController;
      previous?.removeListener(_onControllerChanged);

      if (widget.controller != null && _internalController != null) {
        _internalController!.dispose();
        _internalController = null;
      }

      _effectiveController.addListener(_onControllerChanged);
      _syncPortalVisibility();
    }
  }

  void _onControllerChanged() {
    _syncPortalVisibility();
  }

  void _syncPortalVisibility() {
    final isShowing = _effectiveController.isShowing;
    if (isShowing) {
      _portalController.show();
      _registerKeyboardHandler();
    } else {
      _portalController.hide();
      _unregisterKeyboardHandler();
    }
  }

  void _registerKeyboardHandler() {
    if (_keyboardHandlerRegistered) {
      return;
    }
    HardwareKeyboard.instance.addHandler(_handleHardwareKey);
    _keyboardHandlerRegistered = true;
  }

  void _unregisterKeyboardHandler() {
    if (!_keyboardHandlerRegistered) {
      return;
    }
    HardwareKeyboard.instance.removeHandler(_handleHardwareKey);
    _keyboardHandlerRegistered = false;
  }

  bool _handleHardwareKey(KeyEvent event) {
    if (!mounted || !widget.dismissOnEscape || !_effectiveController.isShowing) {
      return false;
    }
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.escape) {
      _effectiveController.hide();
      return true;
    }
    return false;
  }

  @override
  void dispose() {
    _unregisterKeyboardHandler();
    (widget.controller ?? _internalController)?.removeListener(
      _onControllerChanged,
    );
    _internalController?.dispose();
    _internalController = null;
    _portalController.dispose();
    _focusScopeNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrPopoverStyle.inherit(theme);
    final target = widget.builder != null
        ? widget.builder!(context, _effectiveController, widget.child)
        : widget.child!;

    return TrPortal(
      controller: _portalController,
      targetAnchor: widget.targetAnchor,
      followerAnchor: widget.followerAnchor,
      offset: widget.offset ?? effectiveStyle.offset,
      overflow: widget.overflow,
      viewportPadding: widget.viewportPadding,
      portalBuilder: (overlayContext, _) {
        final overlayTheme = TrTheme.of(overlayContext);
        final overlayStyle =
            widget.style ?? TrPopoverStyle.inherit(overlayTheme);
        final textDirection =
            Directionality.maybeOf(overlayContext) ?? TextDirection.ltr;
        final resolvedRadius = overlayStyle.borderRadius.resolve(textDirection);

        return TapRegion(
          groupId: _effectiveGroupId,
          onTapOutside: widget.dismissOnTapOutside
              ? (_) => _effectiveController.hide()
              : null,
          child: Semantics(
            container: true,
            label: widget.semanticsLabel,
            child: FocusScope(
              node: _focusScopeNode,
              autofocus: widget.autofocus,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: overlayStyle.minWidth,
                  maxWidth: overlayStyle.maxWidth,
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: overlayStyle.backgroundColor,
                    borderRadius: resolvedRadius,
                    border: overlayStyle.borderWidth > 0
                        ? Border.all(
                            color: overlayStyle.borderColor,
                            width: overlayStyle.borderWidth,
                          )
                        : null,
                    boxShadow: overlayStyle.shadows,
                  ),
                  child: ClipRRect(
                    borderRadius: resolvedRadius,
                    child: Padding(
                      padding: overlayStyle.padding,
                      child: DefaultTextStyle.merge(
                        style: overlayTheme.typography.bodyMedium.copyWith(
                          color: overlayTheme.colors.onSurface,
                        ),
                        child: widget.popoverBuilder(
                          overlayContext,
                          _effectiveController,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
      child: TapRegion(
        groupId: _effectiveGroupId,
        child: target,
      ),
    );
  }
}
