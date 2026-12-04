import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

/// Tipo de notificação.
enum TrOverlayNotificationType {
  success,
  error,
  warning,
  info,
}

/// Dados de uma notificação.
class TrOverlayNotificationData {
  const TrOverlayNotificationData({
    required this.message,
    required this.type,
    this.title,
    this.duration = const Duration(seconds: 3),
    this.icon,
  });

  final String message;
  final String? title;
  final TrOverlayNotificationType type;
  final Duration duration;
  final IconData? icon;
}

/// Resultado do builder de notificação customizado.
class TrOverlayNotificationResult {
  const TrOverlayNotificationResult({
    required this.backgroundColor,
    required this.iconColor,
    required this.borderColor,
    required this.icon,
  });

  final Color backgroundColor;
  final Color iconColor;
  final Color borderColor;
  final IconData icon;
}

/// Gerenciador singleton de notificações overlay.
///
/// Este widget deve ser inserido como filho do AdminShell
/// para garantir que as notificações fiquem dentro dos limites visuais.
class TrOverlayNotificationManager extends StatefulWidget {
  const TrOverlayNotificationManager({
    required this.child,
    super.key,
    this.notifications = const [],
  });

  final Widget child;
  final List<TrOverlayNotificationData> notifications;

  @override
  State<TrOverlayNotificationManager> createState() =>
      TrOverlayNotificationManagerState();
}

class TrOverlayNotificationManagerState
    extends State<TrOverlayNotificationManager> {
  static TrOverlayNotificationManagerState? _instance;
  final GlobalKey<OverlayState> _overlayKey = GlobalKey<OverlayState>();

  @override
  void initState() {
    super.initState();
    _instance = this;
    TrGlobalNotificationState.instance.manager = this;
  }

  @override
  void dispose() {
    if (_instance == this) {
      _instance = null;
    }
    TrGlobalNotificationState.instance.manager = null;
    super.dispose();
  }

  /// Mostra uma notificação de sucesso.
  void showSuccess(String message, {String? title, Duration? duration}) {
    _showNotification(
      message: message,
      title: title ?? 'Sucesso',
      type: TrOverlayNotificationType.success,
      duration: duration,
    );
  }

  /// Mostra uma notificação de erro.
  void showError(String message, {String? title, Duration? duration}) {
    _showNotification(
      message: message,
      title: title ?? 'Erro',
      type: TrOverlayNotificationType.error,
      duration: duration ?? const Duration(seconds: 4),
    );
  }

  /// Mostra uma notificação de aviso.
  void showWarning(String message, {String? title, Duration? duration}) {
    _showNotification(
      message: message,
      title: title ?? 'Aviso',
      type: TrOverlayNotificationType.warning,
      duration: duration,
    );
  }

  /// Mostra uma notificação informativa.
  void showInfo(String message, {String? title, Duration? duration}) {
    _showNotification(
      message: message,
      title: title ?? 'Info',
      type: TrOverlayNotificationType.info,
      duration: duration,
    );
  }

  void _showNotification({
    required String message,
    required String title,
    required TrOverlayNotificationType type,
    Duration? duration,
  }) {
    if (!mounted) return;

    final overlay =
        _overlayKey.currentState ?? Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return;

    final ds = TrTheme.of(context);
    final result = _getNotificationStyle(type, ds);

    showTopSnackBar(
      overlay,
      _DSOverlayNotificationWidget(
        message: message,
        title: title,
        result: result,
        icon: _getIcon(type),
      ),
      displayDuration: duration ?? const Duration(seconds: 3),
      animationDuration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      dismissType: DismissType.onSwipe,
      onDismissed: () {
        // Handled by top_snackbar
      },
    );
  }

  TrOverlayNotificationResult _getNotificationStyle(
    TrOverlayNotificationType type,
    TrTheme ds,
  ) {
    switch (type) {
      case TrOverlayNotificationType.success:
        return TrOverlayNotificationResult(
          backgroundColor: ds.colors.surface,
          iconColor: const Color(0xFF2E7D32),
          borderColor: const Color(0xFF2E7D32),
          icon: Icons.check_circle_rounded,
        );
      case TrOverlayNotificationType.error:
        return TrOverlayNotificationResult(
          backgroundColor: ds.colors.surface,
          iconColor: ds.colors.error,
          borderColor: ds.colors.error,
          icon: Icons.error_rounded,
        );
      case TrOverlayNotificationType.warning:
        return TrOverlayNotificationResult(
          backgroundColor: ds.colors.surface,
          iconColor: const Color(0xFFED6C02),
          borderColor: const Color(0xFFED6C02),
          icon: Icons.warning_rounded,
        );
      case TrOverlayNotificationType.info:
        return TrOverlayNotificationResult(
          backgroundColor: ds.colors.surface,
          iconColor: ds.colors.primary,
          borderColor: ds.colors.primary,
          icon: Icons.info_rounded,
        );
    }
  }

  IconData _getIcon(TrOverlayNotificationType type) {
    switch (type) {
      case TrOverlayNotificationType.success:
        return Icons.check_circle_rounded;
      case TrOverlayNotificationType.error:
        return Icons.error_rounded;
      case TrOverlayNotificationType.warning:
        return Icons.warning_rounded;
      case TrOverlayNotificationType.info:
        return Icons.info_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Overlay(
      key: _overlayKey,
      initialEntries: [
        OverlayEntry(
          builder: (context) => widget.child,
        ),
      ],
    );
  }
}

class _DSOverlayNotificationWidget extends StatelessWidget {
  const _DSOverlayNotificationWidget({
    required this.message,
    required this.title,
    required this.result,
    required this.icon,
  });

  final String message;
  final String title;
  final TrOverlayNotificationResult result;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Align(
      alignment: Alignment.topCenter,
      child: Material(
        elevation: 6,
        borderRadius: BorderRadius.circular(12),
        color: Colors.transparent,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 400),
          decoration: BoxDecoration(
            color: result.backgroundColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: result.borderColor.withValues(alpha: 0.3),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: EdgeInsets.symmetric(
            horizontal: ds.spacing.md,
            vertical: ds.spacing.sm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: result.iconColor,
                size: 24,
              ),
              SizedBox(width: ds.spacing.sm),
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: ds.typography.titleSmall.copyWith(
                        color: ds.colors.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: ds.spacing.xxs),
                    Text(
                      message,
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Estado global para notificações.
/// Útil para chamar notificações de qualquer lugar da aplicação.
class TrGlobalNotificationState {
  TrGlobalNotificationState._();

  static final TrGlobalNotificationState instance =
      TrGlobalNotificationState._();

  TrOverlayNotificationManagerState? _manager;

  TrOverlayNotificationManagerState? get manager => _manager;

  set manager(TrOverlayNotificationManagerState? manager) =>
      _manager = manager;

  void showSuccess(String message, {String? title, Duration? duration}) {
    _manager?.showSuccess(message, title: title, duration: duration);
  }

  void showError(String message, {String? title, Duration? duration}) {
    _manager?.showError(message, title: title, duration: duration);
  }

  void showWarning(String message, {String? title, Duration? duration}) {
    _manager?.showWarning(message, title: title, duration: duration);
  }

  void showInfo(String message, {String? title, Duration? duration}) {
    _manager?.showInfo(message, title: title, duration: duration);
  }
}
