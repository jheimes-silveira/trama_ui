import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for the enterprise status widgets.
class EnterpriseStatusOverviewPage extends StatefulWidget {
  /// Creates an [EnterpriseStatusOverviewPage].
  const EnterpriseStatusOverviewPage({super.key});

  @override
  State<EnterpriseStatusOverviewPage> createState() =>
      _EnterpriseStatusOverviewPageState();
}

class _EnterpriseStatusOverviewPageState
    extends State<EnterpriseStatusOverviewPage> {
  TrEnterpriseStatus _status = TrEnterpriseStatus.active;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Enterprise Status',
      description:
          'Conjunto de indicadores do ciclo de vida de um escritório: '
          'TrEnterpriseStatusBadge, TrCapacityProgressBar, '
          'TrBlockedEnterpriseBanner e TrTrialExpirationWarning. Todos derivam '
          'cores semânticas do TrTheme e funcionam nos temas claro e escuro.',
      componentPath:
          'lib/src/components/enterprise_status/tr_enterprise_status_badge.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne o status do escritório e veja o badge e o bloqueio.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final status in TrEnterpriseStatus.values)
                        TrButton(
                          label: status.name,
                          variant: _status == status
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () => setState(() => _status = status),
                        ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          'Escritório Contábil Alfa',
                          style: ds.typography.titleSmall.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(width: ds.spacing.sm),
                      TrEnterpriseStatusBadge(status: _status),
                    ],
                  ),
                  if (_status.blocksWriteActions) ...[
                    SizedBox(height: ds.spacing.md),
                    TrBlockedEnterpriseBanner(
                      isFullyBlocked: _status.blocksAccess,
                    ),
                  ],
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para comunicar status de assinatura e capacidade.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use o badge junto do nome do escritório',
                  description:
                      'Contextualiza o estado atual sem exigir navegação.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Combine com o banner quando houver bloqueio',
                  description:
                      'O banner explica a consequência; o badge apenas rotula o status.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use TrCapacityProgressBar para limites do plano',
                  description:
                      'Cores mudam automaticamente em 75% e 90% para alertar o usuário.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use apenas a cor para informar o status',
                  description:
                      'O rótulo textual sempre acompanha a cor semântica.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não empilhe vários banners de bloqueio',
                  description:
                      'Exiba apenas o bloqueio mais severo para não saturar a tela.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Painel de conta com capacidade e alerta de trial.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          'Uso do Plano',
                          style: ds.typography.titleSmall.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const TrEnterpriseStatusBadge(
                        status: TrEnterpriseStatus.trial,
                        size: TrEnterpriseStatusBadgeSize.small,
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  const TrCapacityProgressBar(
                    title: 'Clientes Cadastrados',
                    current: 420,
                    max: 500,
                    suffix: 'clientes',
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrCapacityProgressBar.storage(
                    title: 'Armazenamento',
                    currentBytes: 9 * 1024 * 1024 * 1024,
                    maxBytes: 10 * 1024 * 1024 * 1024,
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrTrialExpirationWarning(
                    daysRemaining: 5,
                    onActivate: () {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
