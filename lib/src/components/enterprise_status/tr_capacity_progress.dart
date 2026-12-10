import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Indicador de progresso de capacidade de recursos.
///
/// Exibe o uso atual versus o limite máximo com uma barra de progresso
/// colorida dinamicamente baseada no percentual de uso.
///
/// Cores dinâmicas:
/// - Verde: uso < 75%
/// - Laranja: uso entre 75% e 90%
/// - Vermelho: uso >= 90%
class TrCapacityProgressBar extends StatelessWidget {
  const TrCapacityProgressBar({
    required this.title,
    required this.current,
    required this.max,
    super.key,
    this.suffix = '',
    this.customLabel,
    this.critical = false,
    this.isCustomLimit = false,
  });

  // Construtor nomeado mantido para possíveis casos de uso futuros
  // ignore: unused_element - mantido para possível uso futuro
  const TrCapacityProgressBar._({
    required this.title,
    required this.current,
    required this.max,
    required this.suffix,
    required this.customLabel,
    required this.critical,
    required this.isCustomLimit,
  });

  /// Cria uma instância para indicadores de armazenamento (bytes).
  /// Formata automaticamente o label em MB/GB.
  TrCapacityProgressBar.storage({
    required this.title,
    required int currentBytes,
    required int maxBytes,
    super.key,
    this.critical = false,
    this.isCustomLimit = false,
  }) : current = currentBytes,
       max = maxBytes,
       suffix = '',
       customLabel = _formatStorageLabel(currentBytes, maxBytes);

  /// Título do indicador (ex: "Clientes Cadastrados").
  final String title;

  /// Valor atual utilizado.
  final int current;

  /// Valor máximo permitido (limite do plano).
  final int max;

  /// Sufixo opcional para o label (ex: "clientes").
  final String suffix;

  /// Texto alternativo para o valor (ex: "9.2 GB de 10 GB").
  /// Se fornecido, substitui a formatação padrão "X de Y".
  final String? customLabel;

  /// Se verdadeiro, exibe o indicador em modo crítico (pulsante).
  final bool critical;

  /// Se verdadeiro, exibe badge indicando que é um limite customizado.
  final bool isCustomLimit;

  static String _formatStorageLabel(int currentBytes, int maxBytes) {
    final currentMB = currentBytes / (1024 * 1024);
    final maxGB = maxBytes / (1024 * 1024 * 1024);
    return '${currentMB.toStringAsFixed(1)} MB de '
        '${maxGB.toStringAsFixed(1)} GB';
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final colors = ds.colors;

    // Calcular percentual
    final percentage = max > 0 ? (current / max).clamp(0.0, 1.0) : 0.0;
    final percentageInt = (percentage * 100).round();

    // Determinar cor da barra
    Color barColor;
    if (critical || percentage >= 0.9) {
      barColor = colors.error;
    } else if (percentage >= 0.75) {
      barColor = colors.warning;
    } else {
      barColor = colors.secondary;
    }

    // Label de capacidade
    final suffixLabel = suffix.isNotEmpty ? ' $suffix' : '';
    final label =
        customLabel ?? '$current de ${max == 0 ? '∞' : '$max$suffixLabel'}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header com título e label
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(
                  title,
                  style: ds.typography.bodyMedium.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (isCustomLimit) ...[
                  const SizedBox(width: 6),
                  _CustomLimitBadge(ds: ds),
                ],
              ],
            ),
            Row(
              children: [
                Text(
                  label,
                  style: ds.typography.bodySmall.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                if (percentageInt >= 75) ...[
                  const SizedBox(width: 4),
                  _PercentageWarning(
                    percentage: percentageInt,
                    color: percentage >= 0.9 ? colors.error : colors.warning,
                    ds: ds,
                  ),
                ],
              ],
            ),
          ],
        ),
        SizedBox(height: ds.spacing.xs),
        // Barra de progresso
        Container(
          height: 8,
          decoration: BoxDecoration(
            color: colors.surfaceVariant,
            borderRadius: ds.borderRadius.full,
          ),
          child: ClipRRect(
            borderRadius: ds.borderRadius.full,
            child: Stack(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  width: double.infinity,
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: percentage,
                    child: Container(
                      decoration: BoxDecoration(
                        color: barColor,
                        borderRadius: ds.borderRadius.full,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Badge pequeno indicando limite customizado.
class _CustomLimitBadge extends StatelessWidget {
  const _CustomLimitBadge({required this.ds});
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      decoration: BoxDecoration(
        color: ds.colors.secondary.withValues(alpha: 0.15),
        borderRadius: ds.borderRadius.xs,
      ),
      child: Text(
        'custom',
        style: ds.typography.labelSmall.copyWith(
          color: ds.colors.secondary,
          fontWeight: FontWeight.w600,
          fontSize: 9,
        ),
      ),
    );
  }
}

/// Indicador de porcentagem de alerta.
class _PercentageWarning extends StatelessWidget {
  const _PercentageWarning({
    required this.percentage,
    required this.color,
    required this.ds,
  });
  final int percentage;
  final Color color;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: ds.borderRadius.xs,
      ),
      child: Text(
        '$percentage%',
        style: ds.typography.labelSmall.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 10,
        ),
      ),
    );
  }
}

/// Widget para exibir aviso de escritório bloqueado.
class TrBlockedEnterpriseBanner extends StatelessWidget {
  const TrBlockedEnterpriseBanner({
    super.key,
    this.message,
    this.isFullyBlocked = false,
  });

  /// Mensagem customizada (opcional).
  final String? message;

  /// Se é um bloqueio total (cancelled) ou parcial (suspended).
  final bool isFullyBlocked;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final colors = ds.colors;

    final defaultMessage = isFullyBlocked
        ? 'Este escritório está cancelado. '
              'Todas as ações de escrita estão bloqueadas.'
        : 'Este escritório está suspenso. '
              'Apenas visualização permitida. '
              'Ações de escrita bloqueadas.';

    return Container(
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: isFullyBlocked ? colors.errorContainer : colors.warningContainer,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(
          color: isFullyBlocked ? colors.error : colors.warning,
        ),
      ),
      child: Row(
        children: [
          Icon(
            isFullyBlocked ? Icons.lock_outline : Icons.warning_amber_rounded,
            color: isFullyBlocked ? colors.error : colors.warning,
            size: 20,
          ),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: Text(
              message ?? defaultMessage,
              style: ds.typography.bodySmall.copyWith(
                color: isFullyBlocked
                    ? colors.onErrorContainer
                    : colors.onWarningContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Widget para exibir alerta de expiração de trial.
class TrTrialExpirationWarning extends StatelessWidget {
  const TrTrialExpirationWarning({
    required this.daysRemaining,
    super.key,
    this.onActivate,
  });

  /// Número de dias restantes até a expiração.
  final int daysRemaining;

  /// Callback quando o botão de ativar é pressionado.
  final VoidCallback? onActivate;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final colors = ds.colors;

    final isExpired = daysRemaining <= 0;

    return Container(
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: isExpired ? colors.errorContainer : colors.warningContainer,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isExpired ? Icons.error_outline : Icons.timer,
                color: isExpired
                    ? colors.onErrorContainer
                    : colors.onWarningContainer,
                size: 20,
              ),
              SizedBox(width: ds.spacing.sm),
              Expanded(
                child: Text(
                  isExpired
                      ? 'O período de teste expirou!'
                      : 'O período de teste expira em '
                            '$daysRemaining '
                            'dia${daysRemaining == 1 ? '' : 's'}.',
                  style: ds.typography.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isExpired
                        ? colors.onErrorContainer
                        : colors.onWarningContainer,
                  ),
                ),
              ),
            ],
          ),
          if (!isExpired && onActivate != null) ...[
            SizedBox(height: ds.spacing.sm),
            Text(
              'Considere ativar a assinatura para evitar interrupções.',
              style: ds.typography.bodySmall.copyWith(
                color: colors.onWarningContainer,
              ),
            ),
            SizedBox(height: ds.spacing.sm),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: onActivate,
                style: TextButton.styleFrom(
                  backgroundColor: colors.onWarningContainer.withValues(
                    alpha: 0.1,
                  ),
                  foregroundColor: colors.onWarningContainer,
                ),
                child: const Text('Ativar Assinatura'),
              ),
            ),
          ],
          if (isExpired) ...[
            SizedBox(height: ds.spacing.sm),
            Text(
              'Altere o status para "suspended" ou "active" para desbloquear.',
              style: ds.typography.bodySmall.copyWith(
                color: colors.onErrorContainer,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
