import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:trama_ui/src/components/portal/portal.dart';
import 'package:trama_ui/src/components/tooltip/tr_tooltip_controller.dart';
import 'package:trama_ui/src/components/tooltip/tr_tooltip_style.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Assinatura para construir o conteúdo de um [TrTooltip].
typedef TrTooltipBuilder = Widget Function(
  BuildContext context,
  TrTooltipController controller,
);

/// Tooltip ancorado construído sobre [TrPortal], acionado por hover do ponteiro
/// (com [hoverEnterDuration] e [hoverExitDuration] configuráveis) e pressão longa,
/// com cancelamento garantido de timers ao descartar o widget e
/// `Semantics(tooltip: ...)`.
class TrTooltip extends StatefulWidget {
  /// Cria um [TrTooltip].
  const TrTooltip({
    required this.child,
    this.tip,
    this.tipBuilder,
    this.controller,
    this.style,
    this.hoverEnterDuration = const Duration(milliseconds: 500),
    this.hoverExitDuration = const Duration(milliseconds: 100),
    this.longPressHideDuration,
    this.enableHover = true,
    this.enableLongPress = true,
    this.targetAnchor = AlignmentDirectional.topCenter,
    this.followerAnchor = AlignmentDirectional.bottomCenter,
    this.offset,
    this.overflow = TrPortalOverflowStrategy.flipThenShift,
    this.viewportPadding = const EdgeInsets.all(8),
    this.semanticsTooltip,
    super.key,
  }) : assert(
         tip != null || tipBuilder != null,
         'Either tip or tipBuilder must be provided to TrTooltip',
       );

  /// Widget alvo ao qual o tooltip é ancorado.
  final Widget child;

  /// Widget estático de conteúdo do tooltip.
  final Widget? tip;

  /// Builder dinâmico para o conteúdo do tooltip.
  final TrTooltipBuilder? tipBuilder;

  /// Controlador externo opcional.
  final TrTooltipController? controller;

  /// Sobrescrita opcional de estilo. O padrão é [TrTooltipStyle.inherit].
  final TrTooltipStyle? style;

  /// Atraso antes de exibir o tooltip após o ponteiro entrar em [child].
  final Duration hoverEnterDuration;

  /// Atraso antes de ocultar o tooltip após o ponteiro sair de [child].
  final Duration hoverExitDuration;

  /// Duração opcional após a qual um tooltip acionado por pressão longa se oculta automaticamente.
  final Duration? longPressHideDuration;

  /// Se o hover do ponteiro aciona o tooltip.
  final bool enableHover;

  /// Se a pressão longa aciona o tooltip.
  final bool enableLongPress;

  /// Ponto de ancoragem em [child].
  final AlignmentGeometry targetAnchor;

  /// Ponto de ancoragem no balão do tooltip alinhado a [targetAnchor].
  final AlignmentGeometry followerAnchor;

  /// Sobrescrita opcional de deslocamento. O padrão é [TrTooltipStyle.offset].
  final Offset? offset;

  /// Estratégia de overflow encaminhada para [TrPortal].
  final TrPortalOverflowStrategy overflow;

  /// Preenchimento de segurança dentro das bordas da viewport encaminhado para [TrPortal].
  final EdgeInsets viewportPadding;

  /// Mensagem semântica opcional de tooltip exposta via `Semantics(tooltip: ...)`.
  final String? semanticsTooltip;

  @override
  State<TrTooltip> createState() => _TrTooltipState();
}

class _TrTooltipState extends State<TrTooltip> {
  final TrPortalController _portalController = TrPortalController();
  TrTooltipController? _internalController;
  Timer? _enterTimer;
  Timer? _exitTimer;
  Timer? _longPressTimer;

  TrTooltipController get _effectiveController =>
      widget.controller ?? (_internalController ??= TrTooltipController());

  @override
  void initState() {
    super.initState();
    _effectiveController.addListener(_onControllerChanged);
    _syncPortalVisibility();
  }

  @override
  void didUpdateWidget(covariant TrTooltip oldWidget) {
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
    } else {
      _portalController.hide();
    }
  }

  void _cancelTimers() {
    _enterTimer?.cancel();
    _enterTimer = null;
    _exitTimer?.cancel();
    _exitTimer = null;
    _longPressTimer?.cancel();
    _longPressTimer = null;
  }

  void _handlePointerEnter() {
    if (!widget.enableHover) {
      return;
    }
    _exitTimer?.cancel();
    _exitTimer = null;
    _enterTimer?.cancel();

    if (widget.hoverEnterDuration == Duration.zero) {
      _effectiveController.show();
      return;
    }

    _enterTimer = Timer(widget.hoverEnterDuration, () {
      _enterTimer = null;
      if (mounted) {
        _effectiveController.show();
      }
    });
  }

  void _handlePointerExit() {
    if (!widget.enableHover) {
      return;
    }
    _enterTimer?.cancel();
    _enterTimer = null;
    _exitTimer?.cancel();

    if (widget.hoverExitDuration == Duration.zero) {
      _effectiveController.hide();
      return;
    }

    _exitTimer = Timer(widget.hoverExitDuration, () {
      _exitTimer = null;
      if (mounted) {
        _effectiveController.hide();
      }
    });
  }

  void _handleLongPress() {
    if (!widget.enableLongPress) {
      return;
    }
    _cancelTimers();
    _effectiveController.show();

    final hideDuration = widget.longPressHideDuration;
    if (hideDuration != null) {
      _longPressTimer = Timer(hideDuration, () {
        _longPressTimer = null;
        if (mounted) {
          _effectiveController.hide();
        }
      });
    }
  }

  @override
  void dispose() {
    _cancelTimers();
    (widget.controller ?? _internalController)?.removeListener(
      _onControllerChanged,
    );
    _internalController?.dispose();
    _internalController = null;
    _portalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TrTheme.of(context);
    final effectiveStyle = widget.style ?? TrTooltipStyle.inherit(theme);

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
            widget.style ?? TrTooltipStyle.inherit(overlayTheme);
        final textDirection =
            Directionality.maybeOf(overlayContext) ?? TextDirection.ltr;
        final resolvedRadius = overlayStyle.borderRadius.resolve(textDirection);

        final content = widget.tipBuilder != null
            ? widget.tipBuilder!(overlayContext, _effectiveController)
            : widget.tip!;

        return IgnorePointer(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: overlayStyle.maxWidth),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: overlayStyle.backgroundColor,
                borderRadius: resolvedRadius,
                boxShadow: overlayStyle.shadows,
              ),
              child: Padding(
                padding: overlayStyle.padding,
                child: IconTheme.merge(
                  data: IconThemeData(color: overlayStyle.foregroundColor),
                  child: DefaultTextStyle.merge(
                    style: overlayStyle.textStyle,
                    child: content,
                  ),
                ),
              ),
            ),
          ),
        );
      },
      child: Semantics(
        tooltip: widget.semanticsTooltip,
        child: MouseRegion(
          onEnter: widget.enableHover ? (_) => _handlePointerEnter() : null,
          onExit: widget.enableHover ? (_) => _handlePointerExit() : null,
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onLongPress: widget.enableLongPress ? _handleLongPress : null,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
