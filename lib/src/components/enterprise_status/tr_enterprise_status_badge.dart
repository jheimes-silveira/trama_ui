import 'package:trama_ui/src/tokens/tr_colors.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

/// Status de assinatura de um escritório/enterprise.
///
/// Usado para representar o ciclo de vida de um escritório.
/// Mapeamento de cores do DS:
/// - trial → tertiary (roxo) - experimentação
/// - active → success (verde) - ativo/adimplente
/// - suspended → warning (laranja) - atenção
/// - cancelled → error (vermelho) - bloqueado
enum TrEnterpriseStatus {
  trial,
  active,
  suspended,
  cancelled;

  String get label {
    switch (this) {
      case trial:
        return 'Período de Testes';
      case active:
        return 'Assinatura Ativa';
      case suspended:
        return 'Suspenso por Atraso';
      case cancelled:
        return 'Cancelada / Inativa';
    }
  }

  /// Retorna a cor principal do status usando cores genéricas do DS.
  Color _getColor(TrColors colors) {
    switch (this) {
      case trial:
        return colors.tertiary;
      case active:
        return colors.success;
      case suspended:
        return colors.warning;
      case cancelled:
        return colors.error;
    }
  }

  /// Retorna a cor de container (fundo) do status.
  Color _getContainerColor(TrColors colors) {
    switch (this) {
      case trial:
        return colors.tertiaryContainer;
      case active:
        return colors.successContainer;
      case suspended:
        return colors.warningContainer;
      case cancelled:
        return colors.errorContainer;
    }
  }

  /// Retorna a cor do texto sobre o container.
  Color _getOnContainerColor(TrColors colors) {
    switch (this) {
      case trial:
        return colors.onTertiaryContainer;
      case active:
        return colors.onSuccessContainer;
      case suspended:
        return colors.onWarningContainer;
      case cancelled:
        return colors.onErrorContainer;
    }
  }

  /// Indica se o status bloqueia ações de escrita.
  bool get blocksWriteActions =>
      this == TrEnterpriseStatus.suspended ||
      this == TrEnterpriseStatus.cancelled;

  /// Indica se o status bloqueia todo o acesso.
  bool get blocksAccess => this == TrEnterpriseStatus.cancelled;

  /// Cria a instância a partir de uma string (valor do banco).
  static TrEnterpriseStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'trial':
        return trial;
      case 'active':
        return active;
      case 'suspended':
        return suspended;
      case 'cancelled':
        return cancelled;
      default:
        return trial;
    }
  }
}

/// Widget de badge para exibir o status de uma enterprise.
///
/// Utiliza as cores semânticas genéricas do DS para cada tipo de status:
/// - trial → tertiary (experimentação)
/// - active → success (ativo)
/// - suspended → warning (atenção)
/// - cancelled → error (bloqueado)
class TrEnterpriseStatusBadge extends StatelessWidget {
  const TrEnterpriseStatusBadge({
    required this.status,
    super.key,
    this.size = TrEnterpriseStatusBadgeSize.medium,
    this.showLockIcon = true,
  });

  /// Status a ser exibido.
  final TrEnterpriseStatus status;

  /// Tamanho do badge.
  final TrEnterpriseStatusBadgeSize size;

  /// Se deve mostrar o ícone de bloqueio para statuses suspensos/cancelados.
  final bool showLockIcon;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final colors = ds.colors;

    final color = status._getColor(colors);
    final bgColor = status._getContainerColor(colors);
    final textColor = status._getOnContainerColor(colors);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: _getPaddingH(ds),
        vertical: _getPaddingV(ds),
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: ds.borderRadius.xs,
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            status.label,
            style: ds.typography.labelSmall.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
              fontSize: _getFontSize(ds),
            ),
          ),
          if (showLockIcon && status.blocksWriteActions) ...[
            const SizedBox(width: 4),
            Icon(
              status == TrEnterpriseStatus.cancelled
                  ? Icons.lock_outline
                  : Icons.warning_amber_rounded,
              size: _getIconSize(ds),
              color: textColor,
            ),
          ],
        ],
      ),
    );
  }

  double _getPaddingH(TrTheme ds) {
    switch (size) {
      case TrEnterpriseStatusBadgeSize.small:
        return ds.spacing.xs;
      case TrEnterpriseStatusBadgeSize.medium:
        return ds.spacing.sm;
      case TrEnterpriseStatusBadgeSize.large:
        return ds.spacing.md;
    }
  }

  double _getPaddingV(TrTheme ds) {
    switch (size) {
      case TrEnterpriseStatusBadgeSize.small:
        return 2;
      case TrEnterpriseStatusBadgeSize.medium:
        return 4;
      case TrEnterpriseStatusBadgeSize.large:
        return 6;
    }
  }

  double _getFontSize(TrTheme ds) {
    switch (size) {
      case TrEnterpriseStatusBadgeSize.small:
        return 10;
      case TrEnterpriseStatusBadgeSize.medium:
        return 11;
      case TrEnterpriseStatusBadgeSize.large:
        return 13;
    }
  }

  double _getIconSize(TrTheme ds) {
    switch (size) {
      case TrEnterpriseStatusBadgeSize.small:
        return 10;
      case TrEnterpriseStatusBadgeSize.medium:
        return 12;
      case TrEnterpriseStatusBadgeSize.large:
        return 14;
    }
  }
}

/// Tamanhos disponíveis para o [TrEnterpriseStatusBadge].
enum TrEnterpriseStatusBadgeSize {
  small,
  medium,
  large,
}

/// Extensão para adicionar o getter de cor a [TrEnterpriseStatus]
/// a partir de um [BuildContext].
extension TrEnterpriseStatusColorExtension on TrEnterpriseStatus {
  /// Retorna a cor principal do status com base no tema atual.
  Color color(BuildContext context) {
    final ds = TrTheme.of(context);
    return _getColor(ds.colors);
  }

  /// Retorna a cor de container (fundo) do status.
  Color containerColor(BuildContext context) {
    final ds = TrTheme.of(context);
    return _getContainerColor(ds.colors);
  }

  /// Retorna a cor do texto sobre o container.
  Color onContainerColor(BuildContext context) {
    final ds = TrTheme.of(context);
    return _getOnContainerColor(ds.colors);
  }
}
