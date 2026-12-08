import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrCard].
class CardOverviewPage extends StatefulWidget {
  /// Creates a [CardOverviewPage].
  const CardOverviewPage({super.key});

  @override
  State<CardOverviewPage> createState() => _CardOverviewPageState();
}

class _CardOverviewPageState extends State<CardOverviewPage> {
  bool _useRaw = false;
  bool _interactive = true;
  bool _flatElevation = false;
  bool _showImage = false;
  bool _accentStyle = false;
  int _tapCount = 0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final baseStyle = TrCardStyle.inherit(ds);
    final customStyle = _accentStyle
        ? baseStyle.copyWith(
            borderColor: ds.colors.primary,
            borderWidth: 1.5,
          )
        : null;

    return DocumentationPage(
      title: 'TrCard',
      description:
          'Contêiner de superfície que agrupa informações e ações relacionadas com suporte opcional a mídia de cabeçalho (image), '
          'título (title), subtítulo (subtitle), corpo (child) e interatividade completa por ponteiro e teclado via TrTappable (onTap). '
          'Herda automaticamente cores, bordas, sombras, tipografia e espaçamentos de TrTheme, adaptando-se aos modos claro e escuro.',
      componentPath: 'lib/src/components/card/tr_card.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Combine construtor, elevação, mídia, interatividade e estilo customizado para testar o comportamento do TrCard.',
            child: TrCard(
              elevation: 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: _useRaw ? 'Modo: TrCard.raw' : 'Modo: TrCard',
                        onPressed: () => setState(() => _useRaw = !_useRaw),
                      ),
                      TrButton(
                        label: _interactive ? 'onTap: Ativo' : 'onTap: Nulo',
                        variant: TrButtonVariant.outline,
                        onPressed: () =>
                            setState(() => _interactive = !_interactive),
                      ),
                      TrButton(
                        label: _flatElevation
                            ? 'Elevação: 0 (Flat)'
                            : 'Elevação: Padrão',
                        variant: TrButtonVariant.outline,
                        onPressed: () =>
                            setState(() => _flatElevation = !_flatElevation),
                      ),
                      if (!_useRaw)
                        TrButton(
                          label: _showImage ? 'Mídia: Sim' : 'Mídia: Não',
                          variant: TrButtonVariant.outline,
                          onPressed: () =>
                              setState(() => _showImage = !_showImage),
                        ),
                      TrButton(
                        label: _accentStyle
                            ? 'Estilo: Destaque'
                            : 'Estilo: Herdado',
                        variant: TrButtonVariant.outline,
                        onPressed: () =>
                            setState(() => _accentStyle = !_accentStyle),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: ds.colors.surfaceVariant,
                      borderRadius: ds.borderRadius.sm,
                      border: Border.all(color: ds.colors.outlineVariant),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        if (_useRaw)
                          TrCard.raw(
                            elevation: _flatElevation ? 0 : null,
                            style: customStyle,
                            onTap: _interactive
                                ? () => setState(() => _tapCount++)
                                : null,
                            semanticsLabel: 'Card livre de exemplo',
                            child: Row(
                              children: <Widget>[
                                TrIcon(
                                  TrIcons.lightning,
                                  color: ds.colors.primary,
                                ),
                                SizedBox(width: ds.spacing.sm),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        'Layout livre com TrCard.raw',
                                        style: ds.typography.titleSmall,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Text(
                                        'Ideal quando o conteúdo não segue o padrão título + subtítulo.',
                                        style: ds.typography.bodySmall.copyWith(
                                          color: ds.colors.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                        else
                          TrCard(
                            elevation: _flatElevation ? 0 : null,
                            style: customStyle,
                            onTap: _interactive
                                ? () => setState(() => _tapCount++)
                                : null,
                            semanticsLabel: 'Resumo da assinatura mensal',
                            image: _showImage ? _buildSampleMedia(ds) : null,
                            title: const Text('Plano Profissional'),
                            subtitle: const Text(
                              'Renovação automática em 15 de outubro',
                            ),
                            child: Row(
                              children: <Widget>[
                                Expanded(
                                  child: Text(
                                    'R\$ 89,90 / mês',
                                    style: ds.typography.titleMedium.copyWith(
                                      color: ds.colors.primary,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const TrBadge(
                                  child: Text('Ativo'),
                                ),
                              ],
                            ),
                          ),
                        if (_interactive) ...<Widget>[
                          SizedBox(height: ds.spacing.sm),
                          Text(
                            'Toques registrados: $_tapCount',
                            style: ds.typography.labelSmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes práticas para manter clareza visual e boa hierarquia de informação com TrCard.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Agrupe informações coesas em uma unidade visual',
                  description:
                      'Use TrCard para reunir título, metadados e ações de um mesmo item (ex.: pedido, plano, tarefa ou métrica).',
                  example: TrCard(
                    title: const Text('Pedido #4821'),
                    subtitle: const Text('Enviado • Previsão: amanhã'),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: TrButton(
                        label: 'Rastrear entrega',
                        variant: TrButtonVariant.outline,
                        onPressed: () {},
                      ),
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use TrCard.raw para composições personalizadas',
                  description:
                      'Quando o layout interno não precisa de title/subtitle/image padrão (ex.: KPIs ou listas horizontais), prefira TrCard.raw.',
                  example: TrCard.raw(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: Row(
                      children: <Widget>[
                        TrIcon(TrIcons.checkCircle, color: ds.colors.success),
                        SizedBox(width: ds.spacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                'Receita mensal',
                                style: ds.typography.labelMedium.copyWith(
                                  color: ds.colors.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                'R\$ 48.920,00',
                                style: ds.typography.titleMedium.copyWith(
                                  color: ds.colors.onSurface,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Prefira elevation: 0 em cards aninhados ou densos',
                  description:
                      'Remover sombras em superfícies secundárias evita poluição visual e mantém o contraste focado na borda.',
                  example: TrCard(
                    title: const Text('Resumo da conta'),
                    child: TrCard.raw(
                      elevation: 0,
                      padding: EdgeInsets.all(ds.spacing.sm),
                      child: Text(
                        'Bloco interno sem sombra (elevation: 0) delimitado apenas pela borda.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não aninhe múltiplos cards elevados sem necessidade',
                  description:
                      'Empilhar sombras e bordas em vários níveis reduz a área útil e dificulta a leitura da hierarquia.',
                  example: TrCard(
                    child: TrCard(
                      child: TrCard.raw(
                        padding: EdgeInsets.all(ds.spacing.sm),
                        child: Text(
                          '3 níveis de cards elevados empilhados reduzem espaço útil.',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não combine onTap no card com muitos botões concorrentes',
                  description:
                      'Se o card inteiro é clicável, evite múltiplas ações independentes dentro dele que confundam foco e toque.',
                  example: TrCard(
                    onTap: () {},
                    title: const Text('Card clicável com ações demais'),
                    child: Wrap(
                      spacing: ds.spacing.xs,
                      runSpacing: ds.spacing.xs,
                      children: <Widget>[
                        TrButton(
                          label: 'Editar',
                          onPressed: () {},
                        ),
                        TrButton(
                          label: 'Duplicar',
                          variant: TrButtonVariant.outline,
                          onPressed: () {},
                        ),
                        TrButton(
                          label: 'Excluir',
                          variant: TrButtonVariant.destructive,
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use TrCard como substituto de telas inteiras',
                  description:
                      'Para conteúdo principal contínuo de página, use o fundo do TrScaffold diretamente e reserve cards para blocos destacáveis.',
                  example: Container(
                    padding: EdgeInsets.all(ds.spacing.sm),
                    decoration: BoxDecoration(
                      color: ds.colors.background,
                      borderRadius: ds.borderRadius.sm,
                      border: Border.all(color: ds.colors.outlineVariant),
                    ),
                    child: Text(
                      'Evite envolver toda a tela em um único TrCard gigante — prefira o fundo do TrScaffold.',
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Aplicações autênticas de TrCard em fluxos comuns de produto.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TrCard(
                  title: const Text('Fatura de Setembro'),
                  subtitle: const Text('Vencimento em 10/10/2026 • Cartão final 4821'),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      _SummaryRow(
                        label: 'Plano Equipe (5 assentos)',
                        value: 'R\$ 245,00',
                        ds: ds,
                      ),
                      SizedBox(height: ds.spacing.xs),
                      _SummaryRow(
                        label: 'Armazenamento extra (100 GB)',
                        value: 'R\$ 29,90',
                        ds: ds,
                      ),
                      const TrDivider.horizontal(),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              'Total a pagar',
                              style: ds.typography.titleSmall,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            'R\$ 274,90',
                            style: ds.typography.titleMedium.copyWith(
                              color: ds.colors.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  image: _buildSampleMedia(ds),
                  title: const Text('Workshop: Design Systems em Flutter'),
                  subtitle: const Text('Quinta-feira, 19h • Online e ao vivo'),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          '142 participantes confirmados',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const TrBadge(
                        variant: TrBadgeVariant.secondary,
                        child: Text('Ao vivo'),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard.raw(
                  onTap: () {},
                  semanticsLabel: 'Abrir configurações de segurança da conta',
                  child: Row(
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.all(ds.spacing.sm),
                        decoration: BoxDecoration(
                          color: ds.colors.primaryContainer,
                          borderRadius: ds.borderRadius.sm,
                        ),
                        child: TrIcon(
                          TrIcons.lightning,
                          color: ds.colors.onPrimaryContainer,
                        ),
                      ),
                      SizedBox(width: ds.spacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Autenticação em duas etapas',
                              style: ds.typography.titleSmall,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              'Proteja sua conta com aplicativo autenticador.',
                              style: ds.typography.bodySmall.copyWith(
                                color: ds.colors.onSurfaceVariant,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      TrIcon(
                        TrIcons.caretRight,
                        size: 18,
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard.raw(
                  elevation: 0,
                  style: TrCardStyle.inherit(ds).copyWith(
                    backgroundColor: ds.colors.surfaceVariant,
                  ),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: _KpiTile(
                          label: 'Pedidos hoje',
                          value: '128',
                          ds: ds,
                        ),
                      ),
                      SizedBox(
                        height: 40,
                        child: const TrDivider.vertical(),
                      ),
                      Expanded(
                        child: _KpiTile(
                          label: 'Taxa de conversão',
                          value: '4,8%',
                          ds: ds,
                        ),
                      ),
                      SizedBox(
                        height: 40,
                        child: const TrDivider.vertical(),
                      ),
                      Expanded(
                        child: _KpiTile(
                          label: 'Ticket médio',
                          value: 'R\$ 189',
                          ds: ds,
                        ),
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

  Widget _buildSampleMedia(TrTheme ds) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: <Color>[
            ds.colors.primaryContainer,
            ds.colors.secondaryContainer,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      alignment: Alignment.center,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          TrIcon(
            TrIcons.image,
            size: 28,
            color: ds.colors.onPrimaryContainer,
          ),
          SizedBox(width: ds.spacing.sm),
          Text(
            'Mídia de cabeçalho (full-bleed)',
            style: ds.typography.labelLarge.copyWith(
              color: ds.colors.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    required this.ds,
  });

  final String label;
  final String value;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(
            label,
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Text(value, style: ds.typography.bodyMedium),
      ],
    );
  }
}

class _KpiTile extends StatelessWidget {
  const _KpiTile({
    required this.label,
    required this.value,
    required this.ds,
  });

  final String label;
  final String value;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Text(
          value,
          style: ds.typography.titleMedium,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          label,
          style: ds.typography.labelSmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
