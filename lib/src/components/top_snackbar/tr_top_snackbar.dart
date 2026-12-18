import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/iconography/iconography.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Callback invocado com o [AnimationController] interno do snackbar de topo.
typedef ControllerCallback = void Function(AnimationController controller);

/// Comportamento de dispensa do snackbar de topo.
enum DismissType { onTap, onSwipe, none }

/// Posição vertical do snackbar no overlay.
enum SnackBarPosition { top, bottom }

/// Exibe um widget de notificação animado em [overlayState] sem dependências externas.
void showTopSnackBar(
  OverlayState overlayState,
  Widget child, {
  Duration animationDuration = const Duration(milliseconds: 300),
  Duration reverseAnimationDuration = const Duration(milliseconds: 250),
  Duration displayDuration = const Duration(milliseconds: 3000),
  VoidCallback? onTap,
  VoidCallback? onDismissed,
  bool persistent = false,
  EdgeInsets padding = const EdgeInsets.all(16),
  Curve curve = Curves.easeOutCubic,
  Curve reverseCurve = Curves.easeInCubic,
  DismissType dismissType = DismissType.onTap,
  SnackBarPosition snackBarPosition = SnackBarPosition.top,
  ControllerCallback? onAnimationControllerInit,
}) {
  late final OverlayEntry overlayEntry;
  overlayEntry = OverlayEntry(
    builder: (context) => _TrTopSnackBarOverlay(
      animationDuration: animationDuration,
      reverseAnimationDuration: reverseAnimationDuration,
      displayDuration: displayDuration,
      onTap: onTap,
      onDismissed: () {
        if (overlayEntry.mounted) {
          overlayEntry.remove();
        }
        onDismissed?.call();
      },
      persistent: persistent,
      padding: padding,
      curve: curve,
      reverseCurve: reverseCurve,
      dismissType: dismissType,
      snackBarPosition: snackBarPosition,
      onAnimationControllerInit: onAnimationControllerInit,
      child: child,
    ),
  );

  overlayState.insert(overlayEntry);
}

class _TrTopSnackBarOverlay extends StatefulWidget {
  const _TrTopSnackBarOverlay({
    required this.child,
    required this.animationDuration,
    required this.reverseAnimationDuration,
    required this.displayDuration,
    required this.onDismissed,
    required this.persistent,
    required this.padding,
    required this.curve,
    required this.reverseCurve,
    required this.dismissType,
    required this.snackBarPosition,
    this.onTap,
    this.onAnimationControllerInit,
  });

  final Widget child;
  final Duration animationDuration;
  final Duration reverseAnimationDuration;
  final Duration displayDuration;
  final VoidCallback? onTap;
  final VoidCallback onDismissed;
  final bool persistent;
  final EdgeInsets padding;
  final Curve curve;
  final Curve reverseCurve;
  final DismissType dismissType;
  final SnackBarPosition snackBarPosition;
  final ControllerCallback? onAnimationControllerInit;

  @override
  State<_TrTopSnackBarOverlay> createState() => _TrTopSnackBarOverlayState();
}

class _TrTopSnackBarOverlayState extends State<_TrTopSnackBarOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _offsetAnimation;
  Timer? _timer;
  bool _isDismissed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
      reverseDuration: widget.reverseAnimationDuration,
    );
    widget.onAnimationControllerInit?.call(_controller);

    final beginOffset = widget.snackBarPosition == SnackBarPosition.top
        ? const Offset(0, -1)
        : const Offset(0, 1);

    _offsetAnimation = Tween<Offset>(begin: beginOffset, end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: widget.curve,
            reverseCurve: widget.reverseCurve,
          ),
        );

    _controller.forward();

    if (!widget.persistent) {
      _timer = Timer(widget.displayDuration, _dismiss);
    }
  }

  Future<void> _dismiss() async {
    if (_isDismissed || !mounted) return;
    _isDismissed = true;
    _timer?.cancel();
    try {
      await _controller.reverse();
    } on Object {
      // Ignora caso o controller já tenha sido descartado.
    }
    widget.onDismissed();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget content = Material(
      type: MaterialType.transparency,
      child: widget.child,
    );

    if (widget.dismissType == DismissType.onSwipe) {
      content = Dismissible(
        key: UniqueKey(),
        direction: widget.snackBarPosition == SnackBarPosition.top
            ? DismissDirection.up
            : DismissDirection.down,
        onDismissed: (_) {
          if (!_isDismissed) {
            _isDismissed = true;
            _timer?.cancel();
            widget.onDismissed();
          }
        },
        child: content,
      );
    }

    content = GestureDetector(
      onTap: () {
        widget.onTap?.call();
        if (widget.dismissType == DismissType.onTap) {
          _dismiss();
        }
      },
      child: content,
    );

    return Positioned(
      top: widget.snackBarPosition == SnackBarPosition.top ? 0 : null,
      bottom: widget.snackBarPosition == SnackBarPosition.bottom ? 0 : null,
      left: 0,
      right: 0,
      child: SafeArea(
        child: Padding(
          padding: widget.padding,
          child: SlideTransition(position: _offsetAnimation, child: content),
        ),
      ),
    );
  }
}

enum _SnackKind { success, info, error }

/// Feedback no topo da tela implementado nativamente com [OverlayEntry].
///
/// Cores e tipografia seguem o [TrTheme] atual.
@Deprecated(
  'Use TrToast / showTrToast instead. Will be removed in a future major version.',
)
abstract final class TrTopSnackbar {
  TrTopSnackbar._();

  static void showSuccess(
    BuildContext context,
    String message, {
    Duration displayDuration = const Duration(milliseconds: 3000),
    VoidCallback? onTap,
    VoidCallback? onDismissed,
    DismissType dismissType = DismissType.onTap,
    SnackBarPosition snackBarPosition = SnackBarPosition.top,
    EdgeInsets? padding,
    bool persistent = false,
  }) {
    final ds = TrTheme.of(context);
    _show(
      context,
      message,
      _SnackKind.success,
      displayDuration: displayDuration,
      onTap: onTap,
      onDismissed: onDismissed,
      dismissType: dismissType,
      snackBarPosition: snackBarPosition,
      padding: padding ?? EdgeInsets.all(ds.spacing.md),
      persistent: persistent,
    );
  }

  static void showInfo(
    BuildContext context,
    String message, {
    Duration displayDuration = const Duration(milliseconds: 3000),
    VoidCallback? onTap,
    VoidCallback? onDismissed,
    DismissType dismissType = DismissType.onTap,
    SnackBarPosition snackBarPosition = SnackBarPosition.top,
    EdgeInsets? padding,
    bool persistent = false,
  }) {
    final ds = TrTheme.of(context);
    _show(
      context,
      message,
      _SnackKind.info,
      displayDuration: displayDuration,
      onTap: onTap,
      onDismissed: onDismissed,
      dismissType: dismissType,
      snackBarPosition: snackBarPosition,
      padding: padding ?? EdgeInsets.all(ds.spacing.md),
      persistent: persistent,
    );
  }

  static void showError(
    BuildContext context,
    String message, {
    Duration displayDuration = const Duration(milliseconds: 3500),
    VoidCallback? onTap,
    VoidCallback? onDismissed,
    DismissType dismissType = DismissType.onTap,
    SnackBarPosition snackBarPosition = SnackBarPosition.top,
    EdgeInsets? padding,
    bool persistent = false,
  }) {
    final ds = TrTheme.of(context);
    _show(
      context,
      message,
      _SnackKind.error,
      displayDuration: displayDuration,
      onTap: onTap,
      onDismissed: onDismissed,
      dismissType: dismissType,
      snackBarPosition: snackBarPosition,
      padding: padding ?? EdgeInsets.all(ds.spacing.md),
      persistent: persistent,
    );
  }

  static void showCustom(
    BuildContext context,
    Widget child, {
    Duration displayDuration = const Duration(milliseconds: 3000),
    VoidCallback? onTap,
    VoidCallback? onDismissed,
    DismissType dismissType = DismissType.onTap,
    SnackBarPosition snackBarPosition = SnackBarPosition.top,
    EdgeInsets? padding,
    bool persistent = false,
    ControllerCallback? onAnimationControllerInit,
  }) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) return;

      final overlay = Overlay.maybeOf(context, rootOverlay: true);
      if (overlay == null) return;

      final ds = TrTheme.of(context);
      showTopSnackBar(
        overlay,
        child,
        displayDuration: displayDuration,
        onTap: onTap,
        onDismissed: onDismissed,
        dismissType: dismissType,
        snackBarPosition: snackBarPosition,
        padding: padding ?? EdgeInsets.all(ds.spacing.md),
        persistent: persistent,
        onAnimationControllerInit: onAnimationControllerInit,
      );
    });
  }

  static void _show(
    BuildContext context,
    String message,
    _SnackKind kind, {
    required Duration displayDuration,
    required DismissType dismissType,
    required SnackBarPosition snackBarPosition,
    required EdgeInsets padding,
    required bool persistent,
    VoidCallback? onTap,
    VoidCallback? onDismissed,
  }) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) return;

      final overlay = Overlay.maybeOf(context);
      if (overlay == null) return;

      final ds = TrTheme.of(context);
      final bar = _buildSnackBarCard(ds, message, kind);
      showTopSnackBar(
        overlay,
        bar,
        displayDuration: displayDuration,
        onTap: onTap,
        onDismissed: onDismissed,
        dismissType: dismissType,
        snackBarPosition: snackBarPosition,
        padding: padding,
        persistent: persistent,
      );
    });
  }

  static Widget _buildSnackBarCard(
    TrTheme ds,
    String message,
    _SnackKind kind,
  ) {
    final (Color bg, Color fg, TrIconData iconData) = switch (kind) {
      _SnackKind.success => (
        ds.colors.primary,
        ds.colors.onPrimary,
        TrIcons.checkCircle,
      ),
      _SnackKind.info => (
        ds.colors.secondaryContainer,
        ds.colors.onSecondaryContainer,
        TrIcons.info,
      ),
      _SnackKind.error => (ds.colors.error, ds.colors.onError, TrIcons.error),
    };

    return Container(
      constraints: const BoxConstraints(minHeight: 64),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: ds.borderRadius.md,
        boxShadow: [
          BoxShadow(
            color: ds.colors.scrim.withValues(alpha: 0.16),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            right: -8,
            child: TrIcon(
              iconData,
              color: fg.withValues(alpha: 0.14),
              size: 56,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.md,
              vertical: ds.spacing.sm,
            ),
            child: Text(
              message,
              style: ds.typography.bodyLarge.copyWith(
                color: fg,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
