import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for the enterprise status widgets.
class EnterpriseStatusVariantsPage extends StatelessWidget {
  /// Creates an [EnterpriseStatusVariantsPage].
  const EnterpriseStatusVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Enterprise Status — Variantes',
      description:
          'Todos os status, tamanhos de badge, níveis de capacidade e banners.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Badges por Status',
            description: 'Cores semânticas do ciclo de vida do escritório.',
            child: TrCard(
              child: Wrap(
                spacing: ds.spacing.sm,
                runSpacing: ds.spacing.sm,
                children: <Widget>[
                  for (final status in TrEnterpriseStatus.values)
                    TrEnterpriseStatusBadge(status: status),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Tamanhos do Badge',
            description: 'small, medium (padrão) e large.',
            child: TrCard(
              child: Wrap(
                spacing: ds.spacing.md,
                runSpacing: ds.spacing.sm,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  for (final size in TrEnterpriseStatusBadgeSize.values)
                    TrEnterpriseStatusBadge(
                      status: TrEnterpriseStatus.suspended,
                      size: size,
                    ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Badge sem Ícone de Bloqueio',
            description: 'showLockIcon: false remove o ícone de alerta.',
            child: TrCard(
              child: Wrap(
                spacing: ds.spacing.sm,
                runSpacing: ds.spacing.sm,
                children: const <Widget>[
                  TrEnterpriseStatusBadge(
                    status: TrEnterpriseStatus.suspended,
                    showLockIcon: false,
                  ),
                  TrEnterpriseStatusBadge(
                    status: TrEnterpriseStatus.cancelled,
                    showLockIcon: false,
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Capacidade: Normal, Alerta e Crítico',
            description:
                'A barra muda de cor automaticamente em 75% e 90%.',
            child: TrCard(
              child: Column(
                children: const <Widget>[
                  TrCapacityProgressBar(
                    title: 'Clientes',
                    current: 120,
                    max: 500,
                    suffix: 'clientes',
                  ),
                  SizedBox(height: 16),
                  TrCapacityProgressBar(
                    title: 'Produtos',
                    current: 420,
                    max: 500,
                    suffix: 'produtos',
                  ),
                  SizedBox(height: 16),
                  TrCapacityProgressBar(
                    title: 'Pedidos',
                    current: 480,
                    max: 500,
                    suffix: 'pedidos',
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Capacidade com Limite Customizado',
            description: 'isCustomLimit marca planos com limite negociado.',
            child: TrCard(
              child: const TrCapacityProgressBar(
                title: 'Armazenamento',
                current: 9,
                max: 20,
                suffix: 'GB',
                isCustomLimit: true,
              ),
            ),
          ),
          ComponentSection(
            title: 'Banners de Bloqueio',
            description: 'Suspenso (parcial) e cancelado (total).',
            child: TrCard(
              child: Column(
                children: const <Widget>[
                  TrBlockedEnterpriseBanner(),
                  SizedBox(height: 12),
                  TrBlockedEnterpriseBanner(isFullyBlocked: true),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Aviso de Expiração de Trial',
            description: 'Com dias restantes e com período expirado.',
            child: TrCard(
              child: Column(
                children: <Widget>[
                  TrTrialExpirationWarning(
                    daysRemaining: 3,
                    onActivate: () {},
                  ),
                  const SizedBox(height: 12),
                  const TrTrialExpirationWarning(daysRemaining: 0),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Status',
            description: 'Estados do ciclo de vida e seus bloqueios.',
            child: StateList(
              states: <StateItem>[
                StateItem(
                  name: 'trial',
                  description: 'Período de testes; sem bloqueio de escrita.',
                ),
                StateItem(
                  name: 'active',
                  description: 'Assinatura ativa; acesso completo.',
                ),
                StateItem(
                  name: 'suspended',
                  description: 'Bloqueia ações de escrita (blocksWriteActions).',
                ),
                StateItem(
                  name: 'cancelled',
                  description: 'Bloqueia todo o acesso (blocksAccess).',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
