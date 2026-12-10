import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for the enterprise status widgets.
class EnterpriseStatusCodePage extends StatelessWidget {
  /// Creates an [EnterpriseStatusCodePage].
  const EnterpriseStatusCodePage({super.key});

  static const String _badgeSnippet = '''
TrEnterpriseStatusBadge(
  status: TrEnterpriseStatus.fromString(empresa.status),
  size: TrEnterpriseStatusBadgeSize.medium,
  showLockIcon: true,
)''';

  static const String _capacitySnippet = '''
// Capacidade em unidades
TrCapacityProgressBar(
  title: 'Clientes Cadastrados',
  current: 420,
  max: 500,
  suffix: 'clientes',
)

// Capacidade em bytes (formata MB/GB automaticamente)
TrCapacityProgressBar.storage(
  title: 'Armazenamento',
  currentBytes: 9 * 1024 * 1024 * 1024,
  maxBytes: 10 * 1024 * 1024 * 1024,
)''';

  static const String _bannerSnippet = '''
// Bloqueio parcial (suspenso)
TrBlockedEnterpriseBanner()

// Bloqueio total (cancelado)
TrBlockedEnterpriseBanner(isFullyBlocked: true)

// Alerta de expiração do trial
TrTrialExpirationWarning(
  daysRemaining: 5,
  onActivate: () => ativarAssinatura(),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Enterprise Status — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Badge de Status',
            description: 'Status pode ser criado a partir do valor do banco.',
            child: _CopyableSnippet(code: _badgeSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Barras de Capacidade',
            description: 'Unidades simples ou bytes com formatação automática.',
            child: _CopyableSnippet(code: _capacitySnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Banners e Avisos',
            description: 'Bloqueio de escrita/acesso e expiração de trial.',
            child: _CopyableSnippet(code: _bannerSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrEnterpriseStatusBadge',
            description: 'Contrato público do badge.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'status',
                  type: 'TrEnterpriseStatus',
                  isRequired: true,
                  description: 'trial, active, suspended ou cancelled.',
                ),
                ParamRow(
                  param: 'size',
                  type: 'TrEnterpriseStatusBadgeSize',
                  defaultValue: 'medium',
                  description: 'small, medium ou large.',
                ),
                ParamRow(
                  param: 'showLockIcon',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Exibe ícone de alerta/bloqueio.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrCapacityProgressBar',
            description: 'Indicador de uso versus limite.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'title',
                  type: 'String',
                  isRequired: true,
                  description: 'Rótulo do recurso medido.',
                ),
                ParamRow(
                  param: 'current',
                  type: 'int',
                  isRequired: true,
                  description: 'Valor atual utilizado.',
                ),
                ParamRow(
                  param: 'max',
                  type: 'int',
                  isRequired: true,
                  description: 'Limite máximo permitido.',
                ),
                ParamRow(
                  param: 'suffix',
                  type: 'String',
                  defaultValue: "''",
                  description: 'Sufixo do rótulo (ex.: clientes).',
                ),
                ParamRow(
                  param: 'critical',
                  type: 'bool',
                  defaultValue: 'false',
                  description: 'Força o modo crítico (pulsante).',
                ),
                ParamRow(
                  param: 'isCustomLimit',
                  type: 'bool',
                  defaultValue: 'false',
                  description: 'Exibe badge de limite customizado.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CopyableSnippet extends StatelessWidget {
  const _CopyableSnippet({required this.code, required this.ds});

  final String code;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Align(
            alignment: Alignment.centerRight,
            child: TrIconButton(
              icon: TrIcons.copy,
              tooltip: 'Copiar snippet',
              size: 18,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: code));
                ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                  const SnackBar(content: Text('Código copiado!')),
                );
              },
            ),
          ),
          SelectableText(
            code,
            style: ds.typography.bodySmall.copyWith(fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }
}
