import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/context_menu/tr_context_menu_style.dart';
import 'package:trama_ui/src/components/popover/popover.dart';
import 'package:trama_ui/src/components/portal/portal.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Menu de contexto acionado por clique secundário do mouse (`kSecondaryMouseButton`)
/// em desktop/web e toque longo em dispositivos touch, construído sobre [TrPortal] e
/// [TrItemGroup].
class TrContextMenu extends StatefulWidget {
  /// Cria um [TrContextMenu].
  const TrContextMenu({
    required this.menu,
    required this.child,
    this.controller,
    this.style,
    this.overflow = TrPortalOverflowStrategy.flipThenShift,
    this.viewportPadding = const EdgeInsets.all(8),
    this.dismissOnTapOutside = true,
    this.dismissOnEscape = true,
    this.closeOnSelect = true,
    this.enableSecondaryTap = true,
    this.enableLongPress = true,
    this.semanticsLabel,
    super.key,
  });

  /// Seções ordenadas do menu (normalmente instâncias de [TrItemGroup]).
  final List<Widget> menu;

  /// Widget alvo que escuta os acionamentos do menu de contexto.
  final Widget child;

  /// Controlador externo opcional.
  final TrPopoverController? controller;

  /// Sobrescrita opcional de estilo. O padrão é [TrContextMenuStyle.inherit].
  final TrContextMenuStyle? style;

  /// Estratégia de overflow repassada para [TrPortal].
  final TrPortalOverflowStrategy overflow;

  /// Preenchimento seguro dentro das bordas da viewport repassado para [TrPortal].
  final EdgeInsets viewportPadding;

  /// Se tocar fora fecha o menu de contexto.
  final bool dismissOnTapOutside;

  /// Se pressionar `Escape` fecha o menu de contexto.
  final bool dismissOnEscape;

  /// Se selecionar um item dentro de [menu] fecha o menu automaticamente.
  final bool closeOnSelect;

  /// Se o clique secundário do mouse abre o menu de contexto.
  final bool enableSecondaryTap;

  /// Se o toque longo abre o menu de contexto.
  final bool enableLongPress;

  /// Rótulo acessível opcional para a superfície do menu de contexto.
  final String? semanticsLabel;

  @override
  State<TrContextMenu> createState() => _TrContextMenuState();
}

class _TrContextMenuState extends State<TrContextMenu> {
  final TrPortalController _portalController = TrPortalController();
  final FocusScopeNode _focusScopeNode = FocusScopeNode();
  final Object _tapRegionGroupId = Object();
  TrPopoverController? _internalController;
  Offset _anchorOffset = Offset.zero;
  bool _keyboardHandlerRegistered = false;

  TrPopoverController get _effectiveController =>
      widget.controller ?? (_internalController ??= TrPopoverController());

  @override
  void initState() {
    super.initState();
    _effectiveController.addListener(_onControllerChanged);
    _syncPortalVisibility();
  }

  @override
  void didUpdateWidget(covariant TrContextMenu oldWidget) {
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
    if (_effectiveController.isShowing) {
      _portalController.show();
      _registerKeyboardHandler();
    } else {
      _portalController.hide();
      _unregisterKeyboardHandler();
    }
  }

  void _openAt(Offset localPosition) {
    setState(() {
      _anchorOffset = localPosition;
    });
    _effectiveController.show();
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
    if (!mounted ||
        !widget.dismissOnEscape ||
        !_effectiveController.isShowing) {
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
    return TrPortal(
      controller: _portalController,
      targetAnchor: Alignment.topLeft,
      followerAnchor: Alignment.topLeft,
      offset: _anchorOffset,
      overflow: widget.overflow,
      viewportPadding: widget.viewportPadding,
      portalBuilder: (overlayContext, _) {
        final overlayTheme = TrTheme.of(overlayContext);
        final effectiveStyle =
            widget.style ?? TrContextMenuStyle.inherit(overlayTheme);
        final popoverStyle = effectiveStyle.popoverStyle;
        final textDirection =
            Directionality.maybeOf(overlayContext) ?? TextDirection.ltr;
        final resolvedRadius = popoverStyle.borderRadius.resolve(textDirection);

        final Widget menuColumn = Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            for (var i = 0; i < widget.menu.length; i++) ...<Widget>[
              widget.menu[i],
              if (i < widget.menu.length - 1)
                SizedBox(height: effectiveStyle.groupSpacing),
            ],
          ],
        );

        final Widget scrollableContent = effectiveStyle.maxHeight != null
            ? ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: effectiveStyle.maxHeight!,
                ),
                child: SingleChildScrollView(child: menuColumn),
              )
            : menuColumn;

        final Widget interactiveContent = widget.closeOnSelect
            ? Listener(
                behavior: HitTestBehavior.translucent,
                onPointerUp: (_) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    _effectiveController.hide();
                  });
                },
                child: scrollableContent,
              )
            : scrollableContent;

        return TapRegion(
          groupId: _tapRegionGroupId,
          onTapOutside: widget.dismissOnTapOutside
              ? (_) => _effectiveController.hide()
              : null,
          child: Semantics(
            container: true,
            label: widget.semanticsLabel,
            child: FocusScope(
              node: _focusScopeNode,
              autofocus: true,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: effectiveStyle.minWidth,
                  maxWidth: effectiveStyle.maxWidth,
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: popoverStyle.backgroundColor,
                    borderRadius: resolvedRadius,
                    border: popoverStyle.borderWidth > 0
                        ? Border.all(
                            color: popoverStyle.borderColor,
                            width: popoverStyle.borderWidth,
                          )
                        : null,
                    boxShadow: popoverStyle.shadows,
                  ),
                  child: ClipRRect(
                    borderRadius: resolvedRadius,
                    child: Padding(
                      padding: popoverStyle.padding,
                      child: interactiveContent,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onSecondaryTapDown: widget.enableSecondaryTap
            ? (details) => _openAt(details.localPosition)
            : null,
        onLongPressStart: widget.enableLongPress
            ? (details) => _openAt(details.localPosition)
            : null,
        child: widget.child,
      ),
    );
  }
}
