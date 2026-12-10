import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Ação registrada em um evento de auditoria.
enum TrAuditAction { create, update, delete }

/// Tipo de ator que realizou a alteração auditada.
enum TrAuditActorType { admin, client, system }

/// Modelo de registro de auditoria exibido pela [TrAuditTimeline].
class TrAuditFieldLog {
  const TrAuditFieldLog({
    required this.displayName,
    required this.changedByType,
    required this.action,
    required this.formattedFieldName,
    required this.formattedTimestamp,
    this.changedByRole,
    this.oldValue,
    this.newValue,
    this.isStatusChange = false,
  });

  final String displayName;
  final String? changedByRole;
  final TrAuditActorType changedByType;
  final TrAuditAction action;
  final String formattedFieldName;
  final String formattedTimestamp;
  final String? oldValue;
  final String? newValue;
  final bool isStatusChange;
}

class TrAuditTimeline extends StatelessWidget {
  const TrAuditTimeline({
    required this.auditLogs,
    super.key,
    this.isAdmin = true,
    this.padding = EdgeInsets.zero,
  });

  final List<TrAuditFieldLog> auditLogs;
  final bool isAdmin;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    if (auditLogs.isEmpty) {
      return Padding(
        padding: padding,
        child: TrCard(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(ds.spacing.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.history,
                    size: 48,
                    color: ds.colors.onSurfaceVariant,
                  ),
                  SizedBox(height: ds.spacing.md),
                  Text(
                    'Nenhum histórico disponível',
                    style: ds.typography.bodyMedium.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final displayLogs = isAdmin
        ? auditLogs
        : auditLogs
              .where(
                (log) =>
                    log.changedByType == TrAuditActorType.client ||
                    log.changedByType == TrAuditActorType.system ||
                    (log.changedByType == TrAuditActorType.admin &&
                        log.isStatusChange),
              )
              .toList();

    final items = displayLogs
        .map((log) => _mapToTimelineItem(log, ds))
        .toList();

    return Padding(
      padding: padding,
      child: TrTimeline(items: items),
    );
  }

  TrTimelineItem _mapToTimelineItem(TrAuditFieldLog log, TrTheme ds) {
    final displayName = log.displayName;
    final subtitle = log.changedByRole;

    String title;
    final details = <String>[];

    if (log.isStatusChange) {
      title = (displayName == 'Você' || displayName == 'Voce')
          ? 'Você alterou o status'
          : displayName == 'Contabilidade'
          ? 'Status alterado'
          : 'Status alterado por $displayName';
    } else if (log.action == TrAuditAction.create) {
      title = (displayName == 'Você' || displayName == 'Voce')
          ? 'Você criou o registro'
          : displayName == 'Contabilidade'
          ? 'Registro criado'
          : '$displayName criou o registro';
    } else if (log.action == TrAuditAction.delete) {
      title = (displayName == 'Você' || displayName == 'Voce')
          ? 'Você deletou'
          : displayName == 'Contabilidade'
          ? 'Registro deletado'
          : '$displayName deletou';
    } else {
      title = (displayName == 'Você' || displayName == 'Voce')
          ? 'Você atualizou ${log.formattedFieldName}'
          : displayName == 'Contabilidade'
          ? 'Campo atualizado'
          : '$displayName atualizou ${log.formattedFieldName}';
    }

    if (isAdmin && log.oldValue != null && log.oldValue!.isNotEmpty) {
      details.add('De: ${log.oldValue}');
    }
    if (log.newValue != null && log.newValue!.isNotEmpty) {
      details.add('Para: ${log.newValue}');
    }

    Color accentColor;
    switch (log.changedByType) {
      case TrAuditActorType.admin:
        accentColor = ds.colors.primary;
      case TrAuditActorType.client:
        accentColor = ds.colors.success;
      case TrAuditActorType.system:
        accentColor = ds.colors.onSurfaceVariant;
    }

    return TrTimelineItem(
      title: title,
      timestamp: log.formattedTimestamp,
      subtitle: subtitle,
      details: details,
      accentColor: accentColor,
    );
  }
}
