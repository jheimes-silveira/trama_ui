import 'package:trama_ui/trama_ui.dart';
import 'package:flutter/material.dart';

export 'package:top_snackbar_flutter/top_snack_bar.dart'
    show ControllerCallback, DismissType, SnackBarPosition;

enum _SnackKind { success, info, error }

/// Feedback no topo da tela usando [top_snackbar_flutter](https://pub.dev/packages/top_snackbar_flutter).
///
/// Cores e tipografia seguem o [Theme] atual ([ColorScheme] + [TrTypography]).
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
      final bar = _customSnackBar(ds, message, kind);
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

  static Widget _customSnackBar(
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

    final textStyle = ds.typography.bodyLarge.copyWith(
      color: fg,
      fontWeight: FontWeight.w600,
    );

    final icon = TrIcon(iconData, color: fg.withValues(alpha: 0.14), size: 56);

    final borderRadius = ds.borderRadius.md;
    final horizontalPad = ds.spacing.md;

    return switch (kind) {
      _SnackKind.success => CustomSnackBar.success(
        message: message,
        backgroundColor: bg,
        textStyle: textStyle,
        icon: icon,
        borderRadius: borderRadius,
        messagePadding: EdgeInsets.symmetric(horizontal: horizontalPad),
        maxLines: 3,
      ),
      _SnackKind.info => CustomSnackBar.info(
        message: message,
        backgroundColor: bg,
        textStyle: textStyle,
        icon: icon,
        borderRadius: borderRadius,
        messagePadding: EdgeInsets.symmetric(horizontal: horizontalPad),
        maxLines: 3,
      ),
      _SnackKind.error => CustomSnackBar.error(
        message: message,
        backgroundColor: bg,
        textStyle: textStyle,
        icon: icon,
        borderRadius: borderRadius,
        messagePadding: EdgeInsets.symmetric(horizontal: horizontalPad),
        maxLines: 3,
      ),
    };
  }
}
