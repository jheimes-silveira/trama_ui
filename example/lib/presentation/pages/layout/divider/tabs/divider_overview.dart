import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba **Visão Geral** do [TrDivider].
final class DividerOverview extends ComponentOverviewTab<TrDivider> {
  /// Cria uma [DividerOverview].
  const DividerOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _DividerPlayground();

  @override
  List<DocumentationDoAndDont<TrDivider>> get usageDoAndDont => [
    DocumentationDoAndDont<TrDivider>(
      type: DoAndDontType.do_,
      title: 'Use para separar grupos lógicos dentro de um mesmo container',
      description:
          'Ideal em cards de configurações, resumos financeiros, menus e '
          'painéis onde diferentes seções compartilham a mesma superfície.',
      example: DocumentationExample<TrDivider>(
        title: 'Separação em card de cobrança',
        description:
            'Divide dados de cobrança e endereço fiscal no mesmo card.',
        componentBuilder: (_) => const TrDivider.horizontal(),
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Dados de cobrança', style: ds.typography.labelLarge),
              SizedBox(height: ds.spacing.xxs),
              Text(
                'Cartão final 4242 • Vencimento dia 10',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              component,
              Text('Endereço fiscal', style: ds.typography.labelLarge),
              SizedBox(height: ds.spacing.xxs),
              Text(
                'Av. Paulista, 1000 — São Paulo, SP',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrDivider>(
      type: DoAndDontType.do_,
      title: 'Use TrDivider.vertical() com altura limitada ou IntrinsicHeight',
      description:
          'Em barras de métricas, cabeçalhos e grupos de ações inline, envolva '
          'a Row em SizedBox(height: ...) ou IntrinsicHeight para que o traço '
          'acompanhe o conteúdo.',
      example: DocumentationExample<TrDivider>(
        title: 'Divisor vertical em Row com IntrinsicHeight',
        description: 'Separa metadados lado a lado acompanhando a altura.',
        componentBuilder: (_) => const TrDivider.vertical(),
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Expanded(
                  child: Text(
                    'Plano: Pro',
                    style: ds.typography.bodySmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                component,
                Expanded(
                  child: Text(
                    'Assentos: 12/15',
                    style: ds.typography.bodySmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrDivider>(
      type: DoAndDontType.do_,
      title:
          'Prefira o estilo padrão (1px, outlineVariant) na maioria dos casos',
      description:
          'Divisores sutis mantêm o foco no conteúdo. Reserve espessuras '
          'maiores ou cores de destaque (primary, error) para quebras '
          'estruturais importantes, como o total de um pedido.',
      example: DocumentationExample<TrDivider>(
        title: 'Divisor padrão sutil',
        description: 'Mantém foco nos valores sem competir com o texto.',
        componentBuilder: (_) => const TrDivider(),
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Subtotal: R\$ 259,00', style: ds.typography.bodySmall),
              component,
              Text(
                'Total: R\$ 240,00',
                style: ds.typography.labelLarge.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrDivider>(
      type: DoAndDontType.dont_,
      title: 'Não adicione divisor entre todos os itens quando o espaçamento basta',
      description:
          'Em listas curtas ou layouts já separados por TrTheme.spacing ou '
          'cards individuais, linhas extras criam poluição visual e reduzem a '
          'escaneabilidade.',
      example: DocumentationExample<TrDivider>(
        title: 'Excesso de divisores',
        description: 'Linhas desnecessárias entre campos curtos.',
        componentBuilder: (_) => const TrDivider(),
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('Nome: Ana Silva', style: ds.typography.bodySmall),
              component,
              Text('Cargo: Designer', style: ds.typography.bodySmall),
              const TrDivider(),
              Text('Equipe: Produto', style: ds.typography.bodySmall),
            ],
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrDivider>(
      type: DoAndDontType.dont_,
      title: 'Não use como substituto de bordas ou container de destaque',
      description:
          'Para delimitar áreas inteiras ou elevar blocos independentes, '
          'prefira TrCard ou superfícies com borda/contraste de fundo em vez '
          'de cercar elementos com divisores.',
      code:
          '// Evite cercar blocos com múltiplos divisores:\n'
          'Column(\n'
          '  children: const [\n'
          '    TrDivider(),\n'
          '    Padding(padding: EdgeInsets.all(12), child: Text(\'Resumo\')),\n'
          '    TrDivider(),\n'
          '  ],\n'
          ')',
    ),
    DocumentationDoAndDont<TrDivider>(
      type: DoAndDontType.dont_,
      title: 'Não coloque TrDivider.vertical() em Row sem restrição de altura',
      description:
          'Sem uma altura definida no ancestral, o divisor vertical aplica o '
          'fallback interno de 24px (LimitedBox) e pode ficar desalinhado em '
          'relação a textos ou ícones mais altos.',
      code:
          '// Evite Row sem altura definida:\n'
          'Row(\n'
          '  children: const [\n'
          '    Text(\'Faturamento\\nR\$ 42.800\'),\n'
          '    TrDivider.vertical(), // limitado a 24px pelo LimitedBox\n'
          '    Text(\'Ticket médio\\nR\$ 189\'),\n'
          '  ],\n'
          ')',
    ),
  ];

  @override
  List<DocumentationExample<TrDivider>> get realExamples => [
    DocumentationExample<TrDivider>(
      title: 'Resumo do Pedido (Checkout)',
      description:
          'Separação entre itens de cobrança e o total final com destaque '
          'semântico.',
      componentBuilder: (context) {
        final ds = TrTheme.of(context);
        return TrDivider(
          semanticsLabel: 'Separador do total do pedido',
          style: TrDividerStyle.inherit(ds)
              .copyWith(color: ds.colors.outline, width: 1.5),
        );
      },
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const _SummaryRow(label: 'Plano Pro (mensal)', value: 'R\$ 199,00'),
            SizedBox(height: ds.spacing.xs),
            const _SummaryRow(
              label: 'Usuários adicionais (2x)',
              value: 'R\$ 60,00',
            ),
            SizedBox(height: ds.spacing.xs),
            _SummaryRow(
              label: 'Desconto anual',
              value: '- R\$ 19,00',
              valueColor: ds.colors.success,
            ),
            component,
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
        );
      },
    ),
    DocumentationExample<TrDivider>(
      title: 'Preferências da Conta',
      description:
          'Separação horizontal entre grupos de configuração dentro de um '
          'mesmo card.',
      componentBuilder: (_) => const TrDivider.horizontal(),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _SettingRow(
              title: 'Notificações por e-mail',
              subtitle: 'Receba resumos semanais de atividade da equipe.',
              status: 'Ativo',
              statusColor: ds.colors.success,
            ),
            component,
            _SettingRow(
              title: 'Verificação em duas etapas',
              subtitle:
                  'Exige código temporário ao entrar em novos dispositivos.',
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
        );
      },
    ),
    DocumentationExample<TrDivider>(
      title: 'Indicadores do Dia (Vertical)',
      description:
          'Métricas lado a lado em painel de KPIs usando IntrinsicHeight e '
          'TrDivider.vertical().',
      componentBuilder: (_) => const TrDivider.vertical(),
      contextBuilder: (context, component) {
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Expanded(
                child: _MetricTile(
                  label: 'Pedidos',
                  value: '128',
                  delta: '+12%',
                ),
              ),
              component,
              const Expanded(
                child: _MetricTile(
                  label: 'Conversão',
                  value: '4,2%',
                  delta: '+0,4%',
                ),
              ),
              const TrDivider.vertical(),
              const Expanded(
                child: _MetricTile(
                  label: 'Ticket médio',
                  value: 'R\$ 189',
                  delta: 'Estável',
                ),
              ),
            ],
          ),
        );
      },
    ),
    DocumentationExample<TrDivider>(
      title: 'Barra de Metadados (Vertical Compacto)',
      description:
          'Informações de versão e ambiente separadas inline com altura fixa.',
      componentBuilder: (_) => const TrDivider.vertical(),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return SizedBox(
          height: 24,
          child: Row(
            children: <Widget>[
              Flexible(
                child: Text(
                  'Atualizado há 5 min',
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              component,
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
        );
      },
    ),
  ];
}

class _DividerPlayground extends StatefulWidget {
  const _DividerPlayground();

  @override
  State<_DividerPlayground> createState() => _DividerPlaygroundState();
}

class _DividerPlaygroundState extends State<_DividerPlayground> {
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

    return TrCard(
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
                  onChanged: (value) => setState(() => _thickness = value),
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
                      Text('Seção superior', style: ds.typography.bodyMedium),
                      TrDivider(axis: Axis.horizontal, style: customStyle),
                      Text('Seção inferior', style: ds.typography.bodyMedium),
                    ],
                  )
                : SizedBox(
                    height: 48,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text('Esquerda', style: ds.typography.bodyMedium),
                        TrDivider(axis: Axis.vertical, style: customStyle),
                        Text('Direita', style: ds.typography.bodyMedium),
                      ],
                    ),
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
