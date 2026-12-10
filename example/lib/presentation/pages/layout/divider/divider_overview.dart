import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrDivider].
class DividerOverviewPage extends StatefulWidget {
  /// Creates a [DividerOverviewPage].
  const DividerOverviewPage({super.key});

  @override
  State<DividerOverviewPage> createState() => _DividerOverviewPageState();
}

class _DividerOverviewPageState extends State<DividerOverviewPage> {
  Axis _axis = Axis.horizontal;
  double _thickness = 1.0;
  bool _compactPadding = false;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final baseStyle = TrDividerStyle.inherit(ds, axis: _axis);
    final customStyle = baseStyle.copyWith(
      width: _thickness,
      padding: _compactPadding
          ? EdgeInsets.zero
          : (_axis == Axis.horizontal
                ? EdgeInsets.symmetric(vertical: ds.spacing.sm)
                : EdgeInsets.symmetric(horizontal: ds.spacing.sm)),
    );

    return DocumentationPage(
      title: 'TrDivider',
      description:
          'Separador visual horizontal ou vertical que cria hierarquia e organiza blocos de conteúdo relacionados sem adicionar ruído visual. '
          'Herda automaticamente cor (TrTheme.colors.outlineVariant) e espaçamento (TrTheme.spacing) do tema ativo, adaptando-se aos modos claro e escuro.',
      componentPath: 'lib/src/components/divider/tr_divider.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Alterne orientação, espessura e espaçamento ao redor da linha.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: _axis == Axis.horizontal
                            ? 'Orientação: Horizontal'
                            : 'Orientação: Vertical',
                        onPressed: () {
                          setState(() {
                            _axis = _axis == Axis.horizontal
                                ? Axis.vertical
                                : Axis.horizontal;
                          });
                        },
                      ),
                      TrButton(
                        label: _compactPadding
                            ? 'Padding: Zero'
                            : 'Padding: Padrão (sm)',
                        variant: TrButtonVariant.outline,
                        onPressed: () {
                          setState(() => _compactPadding = !_compactPadding);
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  Row(
                    children: <Widget>[
                      Text(
                        'Espessura: ${_thickness.toStringAsFixed(1)}px',
                        style: ds.typography.labelMedium,
                      ),
                      Expanded(
                        child: Slider(
                          min: 1.0,
                          max: 4.0,
                          divisions: 6,
                          value: _thickness,
                          onChanged: (value) =>
                              setState(() => _thickness = value),
                        ),
                      ),
                    ],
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
                    child: _axis == Axis.horizontal
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                'Seção superior',
                                style: ds.typography.bodyMedium,
                              ),
                              TrDivider(
                                axis: Axis.horizontal,
                                style: customStyle,
                              ),
                              Text(
                                'Seção inferior',
                                style: ds.typography.bodyMedium,
                              ),
                            ],
                          )
                        : SizedBox(
                            height: 48,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Text(
                                  'Esquerda',
                                  style: ds.typography.bodyMedium,
                                ),
                                TrDivider(
                                  axis: Axis.vertical,
                                  style: customStyle,
                                ),
                                Text(
                                  'Direita',
                                  style: ds.typography.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes práticas para aplicar divisores com clareza visual e sem excesso de linhas na interface.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para separar grupos lógicos dentro de um mesmo container',
                  description: 'Ideal em cards de configurações, resumos financeiros, menus e painéis onde diferentes seções compartilham a mesma superfície.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use TrDivider.vertical() com altura limitada ou IntrinsicHeight',
                  description: 'Em barras de métricas, cabeçalhos e grupos de ações inline, envolva a Row em SizedBox(height: ...) ou IntrinsicHeight para que o traço acompanhe o conteúdo.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Prefira o estilo padrão (1px, outlineVariant) na maioria dos casos',
                  description: 'Divisores sutis mantêm o foco no conteúdo. Reserve espessuras maiores ou cores de destaque (primary, error) para quebras estruturais importantes, como o total de um pedido.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não adicione divisor entre todos os itens quando o espaçamento basta',
                  description: 'Em listas curtas ou layouts já separados por TrTheme.spacing ou cards individuais, linhas extras criam poluição visual e reduzem a escaneabilidade.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use como substituto de bordas ou container de destaque',
                  description: 'Para delimitar áreas inteiras ou elevar blocos independentes, prefira TrCard ou superfícies com borda/contraste de fundo em vez de cercar elementos com divisores.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não coloque TrDivider.vertical() em Row sem restrição de altura',
                  description: 'Sem uma altura definida no ancestral, o divisor vertical aplica o fallback interno de 24px (LimitedBox) e pode ficar desalinhado em relação a textos ou ícones mais altos.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Cenários comuns de produção mostrando o TrDivider organizando informações horizontais e verticais.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // Cenário 1: Resumo financeiro / Checkout
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Resumo do Pedido',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        'Exemplo de separação entre itens de cobrança e o total final com destaque.',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                      const TrDivider(),
                      _SummaryRow(
                        label: 'Plano Pro (mensal)',
                        value: 'R\$ 199,00',
                      ),
                      SizedBox(height: ds.spacing.xs),
                      _SummaryRow(
                        label: 'Usuários adicionais (2x)',
                        value: 'R\$ 60,00',
                      ),
                      SizedBox(height: ds.spacing.xs),
                      _SummaryRow(
                        label: 'Desconto anual',
                        value: '- R\$ 19,00',
                        valueColor: ds.colors.success,
                      ),
                      TrDivider(
                        semanticsLabel: 'Separador do total do pedido',
                        style: TrDividerStyle.inherit(ds)
                            .copyWith(color: ds.colors.outline, width: 1.5),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            'Total a pagar',
                            style: ds.typography.titleSmall.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'R\$ 240,00',
                            style: ds.typography.titleSmall.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),

                // Cenário 2: Card de Configurações de Conta
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Preferências da Conta',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      _SettingRow(
                        title: 'Notificações por e-mail',
                        subtitle:
                            'Receba resumos semanais de atividade da equipe.',
                        status: 'Ativo',
                        statusColor: ds.colors.success,
                      ),
                      const TrDivider.horizontal(),
                      _SettingRow(
                        title: 'Verificação em duas etapas',
                        subtitle: 'Exige código temporário ao entrar em novos dispositivos.',
                        status: 'Pendente',
                        statusColor: ds.colors.warning,
                      ),
                      const TrDivider.horizontal(),
                      _SettingRow(
                        title: 'Sessões ativas',
                        subtitle: '3 dispositivos conectados nesta conta.',
                        status: 'Gerenciar',
                        statusColor: ds.colors.primary,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),

                // Cenário 3: Barra de Métricas / KPIs (Vertical)
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Indicadores do Dia (Vertical)',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: const <Widget>[
                            Expanded(
                              child: _MetricTile(
                                label: 'Pedidos',
                                value: '128',
                                delta: '+12%',
                              ),
                            ),
                            TrDivider.vertical(),
                            Expanded(
                              child: _MetricTile(
                                label: 'Conversão',
                                value: '4,2%',
                                delta: '+0,4%',
                              ),
                            ),
                            TrDivider.vertical(),
                            Expanded(
                              child: _MetricTile(
                                label: 'Ticket médio',
                                value: 'R\$ 189',
                                delta: 'Estável',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),

                // Cenário 4: Metadados / Barra de Status inline
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Barra de Metadados (Vertical Compacto)',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      SizedBox(
                        height: 24,
                        child: Row(
                          children: <Widget>[
                            Text(
                              'Atualizado há 5 min',
                              style: ds.typography.bodySmall.copyWith(
                                color: ds.colors.onSurfaceVariant,
                              ),
                            ),
                            const TrDivider.vertical(),
                            Text(
                              'v2.4.0',
                              style: ds.typography.bodySmall.copyWith(
                                color: ds.colors.onSurfaceVariant,
                              ),
                            ),
                            const TrDivider.vertical(),
                            Text(
                              'Produção',
                              style: ds.typography.labelSmall.copyWith(
                                color: ds.colors.success,
                                fontWeight: FontWeight.w600,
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
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Expanded(
          child: Text(
            label,
            style: ds.typography.bodyMedium,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(width: ds.spacing.sm),
        Text(
          value,
          style: ds.typography.bodyMedium.copyWith(color: valueColor),
        ),
      ],
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.title,
    required this.subtitle,
    required this.status,
    required this.statusColor,
  });

  final String title;
  final String subtitle;
  final String status;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Row(
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(title, style: ds.typography.bodyMedium),
              SizedBox(height: ds.spacing.xxs),
              Text(
                subtitle,
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: ds.spacing.sm),
        Text(
          status,
          style: ds.typography.labelMedium.copyWith(
            color: statusColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.delta,
  });

  final String label;
  final String value;
  final String delta;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          label,
          style: ds.typography.labelSmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          value,
          style: ds.typography.titleMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          delta,
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
