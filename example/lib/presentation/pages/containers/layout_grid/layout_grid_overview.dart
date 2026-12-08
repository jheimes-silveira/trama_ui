import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrLayoutGrid].
class LayoutGridOverviewPage extends StatefulWidget {
  /// Creates a [LayoutGridOverviewPage].
  const LayoutGridOverviewPage({super.key});

  @override
  State<LayoutGridOverviewPage> createState() => _LayoutGridOverviewPageState();
}

class _LayoutGridOverviewPageState extends State<LayoutGridOverviewPage> {
  double _minColumnWidth = 180;
  int? _maxColumns;
  double _columnGap = 16;
  double _rowGap = 16;
  int _itemCount = 6;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrLayoutGrid',
      description:
          'Container de grade responsiva baseado em CSS Grid que calcula automaticamente o número de colunas conforme a largura disponível e minColumnWidth, igualando a altura dos itens na mesma linha. '
          'Herda automaticamente os espaçamentos padrão (TrTheme.spacing.md) do tema ativo, adaptando-se aos modos claro e escuro.',
      componentPath: 'lib/src/components/tr_layout_grid.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Ajuste largura mínima de coluna, limite máximo de colunas, espaçamentos e quantidade de itens para testar o reflow responsivo.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: _maxColumns == null
                            ? 'maxColumns: Sem limite'
                            : 'maxColumns: $_maxColumns',
                        onPressed: () {
                          setState(() {
                            _maxColumns = switch (_maxColumns) {
                              null => 2,
                              2 => 3,
                              3 => 4,
                              _ => null,
                            };
                          });
                        },
                      ),
                      TrButton(
                        label: 'Itens: $_itemCount',
                        variant: TrButtonVariant.outline,
                        onPressed: () {
                          setState(() {
                            _itemCount = switch (_itemCount) {
                              3 => 4,
                              4 => 6,
                              6 => 8,
                              _ => 3,
                            };
                          });
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  _SliderRow(
                    label: 'minColumnWidth: ${_minColumnWidth.round()}px',
                    value: _minColumnWidth,
                    min: 120,
                    max: 320,
                    divisions: 10,
                    onChanged: (value) =>
                        setState(() => _minColumnWidth = value),
                  ),
                  _SliderRow(
                    label: 'columnGap: ${_columnGap.round()}px',
                    value: _columnGap,
                    min: 0,
                    max: 32,
                    divisions: 8,
                    onChanged: (value) => setState(() => _columnGap = value),
                  ),
                  _SliderRow(
                    label: 'rowGap: ${_rowGap.round()}px',
                    value: _rowGap,
                    min: 0,
                    max: 32,
                    divisions: 8,
                    onChanged: (value) => setState(() => _rowGap = value),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: ds.colors.surfaceVariant,
                      borderRadius: ds.borderRadius.sm,
                      border: Border.all(color: ds.colors.outlineVariant),
                    ),
                    child: TrLayoutGrid(
                      minColumnWidth: _minColumnWidth,
                      maxColumns: _maxColumns,
                      columnGap: _columnGap,
                      rowGap: _rowGap,
                      children: List<Widget>.generate(
                        _itemCount,
                        (index) => _PlaygroundCell(index: index),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes práticas para escolher o TrLayoutGrid em layouts responsivos sem comprometer legibilidade ou performance.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title:
                      'Use para grades responsivas de cards com alturas alinhadas por linha',
                  description:
                      'Ideal para dashboards de KPIs, planos de assinatura, catálogos de produtos e formulários multi-coluna onde os blocos devem preencher a mesma altura na linha.',
                  example: TrLayoutGrid(
                    minColumnWidth: 160,
                    maxColumns: 3,
                    columnGap: ds.spacing.sm,
                    rowGap: ds.spacing.sm,
                    children: <Widget>[
                      TrCard.raw(
                        elevation: 0,
                        padding: EdgeInsets.all(ds.spacing.sm),
                        child: Text(
                          'Receita\nR\$ 48,9k',
                          style: ds.typography.labelMedium.copyWith(
                            color: ds.colors.onSurface,
                          ),
                        ),
                      ),
                      TrCard.raw(
                        elevation: 0,
                        padding: EdgeInsets.all(ds.spacing.sm),
                        child: Text(
                          'Conversão\n4,8% (+0,6%)',
                          style: ds.typography.labelMedium.copyWith(
                            color: ds.colors.onSurface,
                          ),
                        ),
                      ),
                      TrCard.raw(
                        elevation: 0,
                        padding: EdgeInsets.all(ds.spacing.sm),
                        child: Text(
                          'Pedidos\n1.284',
                          style: ds.typography.labelMedium.copyWith(
                            color: ds.colors.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title:
                      'Combine minColumnWidth com maxColumns para controlar leitura em telas largas',
                  description:
                      'Defina minColumnWidth para garantir espaço mínimo legível no mobile e maxColumns (ex.: 3 ou 4) para evitar cards estreitos demais em monitores ultrawide.',
                  example: TrLayoutGrid(
                    minColumnWidth: 180,
                    maxColumns: 2,
                    columnGap: ds.spacing.sm,
                    children: <Widget>[
                      TrCard.raw(
                        elevation: 0,
                        padding: EdgeInsets.all(ds.spacing.sm),
                        child: Text(
                          'Plano Starter (maxColumns: 2)',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurface,
                          ),
                        ),
                      ),
                      TrCard.raw(
                        elevation: 0,
                        padding: EdgeInsets.all(ds.spacing.sm),
                        child: Text(
                          'Plano Pro (maxColumns: 2)',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title:
                      'Sempre forneça ao menos um filho (children.isNotEmpty)',
                  description:
                      'Valide coleções vazias antes de renderizar o TrLayoutGrid, exibindo um estado vazio dedicado quando não houver itens.',
                  code:
                      'if (items.isEmpty) return const TrEmptyState(title: \'Nenhum item\');\nreturn TrLayoutGrid(children: items);',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title:
                      'Não use para listas longas com dezenas ou centenas de itens',
                  description:
                      'O TrLayoutGrid renderiza todos os filhos de uma vez. Para grandes volumes de dados ou rolagem infinita, prefira GridView.builder.',
                  code:
                      '// Evite:\nTrLayoutGrid(children: List.generate(300, ...))\n\n// Prefira:\nGridView.builder(itemCount: 300, ...)',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title:
                      'Não use para chips, tags ou botões de largura variável',
                  description:
                      'Todas as colunas possuem largura igual (1.fr). Para elementos cujo tamanho depende do texto, prefira Wrap.',
                  example: TrLayoutGrid(
                    minColumnWidth: 90,
                    columnGap: ds.spacing.xs,
                    children: <Widget>[
                      const TrBadge(child: Text('UI')),
                      const TrBadge(child: Text('Design System')),
                      const TrBadge(child: Text('OK')),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title:
                      'Não defina minColumnWidth muito pequeno para conteúdo denso',
                  description:
                      'Valores abaixo de 140px em cards com títulos, valores e botões causam truncamento excessivo e quebra de hierarquia visual.',
                  example: TrLayoutGrid(
                    minColumnWidth: 80,
                    columnGap: ds.spacing.xs,
                    children: List<Widget>.generate(
                      4,
                      (index) => Container(
                        padding: EdgeInsets.all(ds.spacing.xs),
                        decoration: BoxDecoration(
                          color: ds.colors.background,
                          borderRadius: ds.borderRadius.xs,
                          border: Border.all(color: ds.colors.outlineVariant),
                        ),
                        child: Text(
                          'Relatório Financeiro ${index + 1}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: ds.typography.labelSmall.copyWith(
                            color: ds.colors.onSurface,
                          ),
                        ),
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
                'Cenários práticos de aplicação demonstrando o alinhamento automático de altura e o reflow responsivo do TrLayoutGrid.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const _KpiDashboardExample(),
                SizedBox(height: ds.spacing.lg),
                const _PricingPlansExample(),
                SizedBox(height: ds.spacing.lg),
                const _ResponsiveFormExample(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SliderRow extends StatelessWidget {
  const _SliderRow({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final String label;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Row(
      children: <Widget>[
        SizedBox(
          width: 170,
          child: Text(
            label,
            style: ds.typography.labelMedium.copyWith(
              color: ds.colors.onSurface,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Expanded(
          child: Slider(
            min: min,
            max: max,
            divisions: divisions,
            value: value,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

class _PlaygroundCell extends StatelessWidget {
  const _PlaygroundCell({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final palette = <Color>[
      ds.colors.primary,
      ds.colors.secondary,
      ds.colors.tertiary,
      ds.colors.success,
      ds.colors.warning,
      ds.colors.error,
    ];
    final accent = palette[index % palette.length];

    return Container(
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: accent.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(TrIcons.gridFour.icon, size: 16, color: accent),
              SizedBox(width: ds.spacing.xs),
              Expanded(
                child: Text(
                  'Bloco ${index + 1}',
                  style: ds.typography.labelLarge.copyWith(
                    color: ds.colors.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            index.isEven
                ? 'Altura igualada na linha'
                : 'Conteúdo um pouco maior para demonstrar alinhamento automático',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _KpiDashboardExample extends StatelessWidget {
  const _KpiDashboardExample();

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Dashboard de KPIs Responsivo',
            style: ds.typography.titleSmall.copyWith(
              color: ds.colors.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            'Cards de métricas com minColumnWidth: 180 e maxColumns: 4.',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.md),
          TrLayoutGrid(
            minColumnWidth: 180,
            maxColumns: 4,
            children: <Widget>[
              _KpiTile(
                title: 'Receita mensal',
                value: 'R\$ 84.200',
                delta: '+12,4%',
                deltaColor: ds.colors.success,
              ),
              _KpiTile(
                title: 'Novos clientes',
                value: '318',
                delta: '+8,1%',
                deltaColor: ds.colors.success,
              ),
              _KpiTile(
                title: 'Taxa de churn',
                value: '1,9%',
                delta: '-0,4%',
                deltaColor: ds.colors.primary,
              ),
              _KpiTile(
                title: 'Tickets abertos',
                value: '24',
                delta: '+3 hoje',
                deltaColor: ds.colors.warning,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _KpiTile extends StatelessWidget {
  const _KpiTile({
    required this.title,
    required this.value,
    required this.delta,
    required this.deltaColor,
  });

  final String title;
  final String value;
  final String delta;
  final Color deltaColor;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceVariant,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            title,
            style: ds.typography.labelMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: ds.spacing.xs),
          Text(
            value,
            style: ds.typography.titleLarge.copyWith(
              color: ds.colors.onSurface,
              fontWeight: FontWeight.w700,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: ds.spacing.xs),
          Text(
            delta,
            style: ds.typography.labelSmall.copyWith(
              color: deltaColor,
              fontWeight: FontWeight.w600,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _PricingPlansExample extends StatelessWidget {
  const _PricingPlansExample();

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Grade de Planos e Assinaturas',
            style: ds.typography.titleSmall.copyWith(
              color: ds.colors.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            'Todos os planos mantêm a mesma altura na linha, alinhando os botões de ação na base.',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.md),
          TrLayoutGrid(
            minColumnWidth: 220,
            maxColumns: 3,
            columnGap: ds.spacing.md,
            rowGap: ds.spacing.md,
            children: const <Widget>[
              _PlanCard(
                name: 'Essencial',
                price: 'R\$ 49/mês',
                features: <String>[
                  'Até 3 usuários ativos',
                  'Relatórios mensais',
                ],
                highlighted: false,
              ),
              _PlanCard(
                name: 'Profissional',
                price: 'R\$ 129/mês',
                features: <String>[
                  'Usuários ilimitados',
                  'Automações e webhooks',
                  'Suporte prioritário 24/7',
                ],
                highlighted: true,
              ),
              _PlanCard(
                name: 'Enterprise',
                price: 'Sob consulta',
                features: <String>[
                  'SSO / SAML dedicado',
                  'SLA contratual de 99,9%',
                ],
                highlighted: false,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.name,
    required this.price,
    required this.features,
    required this.highlighted,
  });

  final String name;
  final String price;
  final List<String> features;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: highlighted
            ? ds.colors.primaryContainer.withValues(alpha: 0.35)
            : ds.colors.surfaceVariant,
        borderRadius: ds.borderRadius.md,
        border: Border.all(
          color: highlighted ? ds.colors.primary : ds.colors.outlineVariant,
          width: highlighted ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                name,
                style: ds.typography.titleSmall.copyWith(
                  color: ds.colors.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: ds.spacing.xs),
              Text(
                price,
                style: ds.typography.titleLarge.copyWith(
                  color: ds.colors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              for (final feature in features) ...<Widget>[
                Padding(
                  padding: EdgeInsets.only(bottom: ds.spacing.xxs),
                  child: Row(
                    children: <Widget>[
                      Icon(
                        TrIcons.check.icon,
                        size: 14,
                        color: ds.colors.success,
                      ),
                      SizedBox(width: ds.spacing.xs),
                      Expanded(
                        child: Text(
                          feature,
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurface,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: ds.spacing.md),
          SizedBox(
            width: double.infinity,
            child: TrButton(
              label: highlighted ? 'Escolher plano' : 'Saiba mais',
              variant: highlighted
                  ? TrButtonVariant.primary
                  : TrButtonVariant.outline,
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}

class _ResponsiveFormExample extends StatelessWidget {
  const _ResponsiveFormExample();

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Formulário Multi-Coluna Responsivo',
            style: ds.typography.titleSmall.copyWith(
              color: ds.colors.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            'Campos se organizam em 2 colunas no desktop e empilham em 1 coluna em telas estreitas.',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.md),
          TrLayoutGrid(
            minColumnWidth: 240,
            maxColumns: 2,
            columnGap: ds.spacing.md,
            rowGap: ds.spacing.sm,
            children: const <Widget>[
              _FormFieldPreview(label: 'Nome completo', value: 'Ana Ribeiro'),
              _FormFieldPreview(
                label: 'E-mail corporativo',
                value: 'ana.ribeiro@empresa.com',
              ),
              _FormFieldPreview(label: 'Departamento', value: 'Produto'),
              _FormFieldPreview(label: 'Telefone', value: '(11) 98765-4321'),
            ],
          ),
        ],
      ),
    );
  }
}

class _FormFieldPreview extends StatelessWidget {
  const _FormFieldPreview({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          label,
          style: ds.typography.labelMedium.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.xxs),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: ds.spacing.sm,
            vertical: ds.spacing.sm,
          ),
          decoration: BoxDecoration(
            color: ds.colors.surfaceVariant,
            borderRadius: ds.borderRadius.sm,
            border: Border.all(color: ds.colors.outlineVariant),
          ),
          child: Text(
            value,
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurface,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
