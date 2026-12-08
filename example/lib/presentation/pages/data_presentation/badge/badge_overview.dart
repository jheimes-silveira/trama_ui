import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrBadge].
class BadgeOverviewPage extends StatefulWidget {
  /// Creates a [BadgeOverviewPage].
  const BadgeOverviewPage({super.key});

  @override
  State<BadgeOverviewPage> createState() => _BadgeOverviewPageState();
}

class _BadgeOverviewPageState extends State<BadgeOverviewPage> {
  TrBadgeVariant _variant = TrBadgeVariant.primary;
  bool _showLeading = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrBadge',
      description:
          'Pílula compacta de status e categorização com 4 variantes semânticas (primary, secondary, destructive e outline) derivadas de TrTheme.',
      componentPath: 'lib/src/components/badge/tr_badge.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne entre as 4 variantes semânticas e visualize com ou sem ícone.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final variant in TrBadgeVariant.values)
                        TrButton(
                          label: variant.name,
                          variant: _variant == variant
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () => setState(() => _variant = variant),
                        ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Exibir ícone inicial'),
                    value: _showLeading,
                    onChanged: (value) => setState(() => _showLeading = value),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrBadge(
                    variant: _variant,
                    leading: _showLeading
                        ? TrIcon(
                            _variant == TrBadgeVariant.destructive
                                ? TrIcons.error
                                : TrIcons.tag,
                          )
                        : null,
                    child: Text(_badgeLabel(_variant)),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para comunicar status e categorias de forma objetiva.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use a variante semântica adequada ao estado',
                  description:
                      'secondary para estados neutros/em andamento, destructive para erros e outline para itens discretos.',
                  example: const Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      TrBadge.secondary(child: Text('Em análise')),
                      TrBadge.destructive(child: Text('Recusado')),
                      TrBadge.outline(child: Text('Rascunho')),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Combine cor com texto ou ícone explícito',
                  description:
                      'Nunca dependa apenas da cor para indicar um estado crítico; o rótulo reforça o significado.',
                  example: const TrBadge.destructive(
                    leading: Icon(Icons.error),
                    child: Text('Crítico'),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Adicione semanticsLabel em contadores',
                  description:
                      'Quando o badge exibe apenas um número, descreva o significado no rótulo acessível.',
                  example: const TrBadge(
                    semanticsLabel: '3 notificações não lidas',
                    child: Text('3'),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use badges para textos longos',
                  description:
                      'Pílulas são compactas; frases inteiras quebram o layout e reduzem a escaneabilidade.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não sobrecarregue com múltiplas badges concorrentes',
                  description:
                      'Em uma mesma linha, priorize o status principal; vários badges competem pela atenção.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Cenários comuns de produção mostrando o TrBadge em contexto.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Pedidos recentes',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.sm),
                      const _OrderRow(
                        order: 'Pedido #4821',
                        status: 'Pago',
                        variant: TrBadgeVariant.secondary,
                      ),
                      SizedBox(height: ds.spacing.xs),
                      const _OrderRow(
                        order: 'Pedido #4822',
                        status: 'Em análise',
                        variant: TrBadgeVariant.primary,
                      ),
                      SizedBox(height: ds.spacing.xs),
                      const _OrderRow(
                        order: 'Pedido #4823',
                        status: 'Recusado',
                        variant: TrBadgeVariant.destructive,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: Wrap(
                    spacing: ds.spacing.xs,
                    runSpacing: ds.spacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      Text(
                        'Fone Bluetooth X2',
                        style: ds.typography.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const TrBadge(child: Text('Novo')),
                      const TrBadge.outline(child: Text('Frete grátis')),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: Row(
                    children: <Widget>[
                      TrIcon(
                        TrIcons.notifications,
                        color: ds.colors.onSurfaceVariant,
                      ),
                      SizedBox(width: ds.spacing.xs),
                      Expanded(
                        child: Text(
                          'Notificações não lidas',
                          style: ds.typography.bodyMedium,
                        ),
                      ),
                      const TrBadge(
                        semanticsLabel: '3 notificações não lidas',
                        child: Text('3'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _badgeLabel(TrBadgeVariant variant) {
    return switch (variant) {
      TrBadgeVariant.primary => 'Destaque',
      TrBadgeVariant.secondary => 'Em análise',
      TrBadgeVariant.destructive => 'Crítico',
      TrBadgeVariant.outline => 'Rascunho',
    };
  }
}

class _OrderRow extends StatelessWidget {
  const _OrderRow({
    required this.order,
    required this.status,
    required this.variant,
  });

  final String order;
  final String status;
  final TrBadgeVariant variant;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(
            order,
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurface,
            ),
          ),
        ),
        TrBadge(variant: variant, child: Text(status)),
      ],
    );
  }
}
