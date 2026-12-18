import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _crumbCard(BuildContext context, TrBreadcrumb breadcrumb) {
  final ds = TrTheme.of(context);
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(ds.spacing.md),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      borderRadius: ds.borderRadius.md,
      border: Border.all(color: ds.colors.outlineVariant),
    ),
    child: breadcrumb,
  );
}

/// Aba Visão Geral da documentação de `TrBreadcrumb`.
final class BreadcrumbOverview extends ComponentOverviewTab<TrBreadcrumb> {
  /// Cria uma [BreadcrumbOverview].
  const BreadcrumbOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _BreadcrumbPlayground();

  @override
  List<DocumentationDoAndDont<TrBreadcrumb>> get usageDoAndDont => [
    DocumentationDoAndDont<TrBreadcrumb>(
      type: DoAndDontType.do_,
      title: 'Use TrBreadcrumbItem.collapsed em hierarquias profundas',
      description:
          'Agrupar níveis intermediários em um popover (...) mantém a trilha '
          'legível sem perder o acesso rápido aos níveis ocultos.',
      example: DocumentationExample<TrBreadcrumb>(
        title: 'Trilha recolhida com popover',
        description: 'Clique em "..." para abrir os níveis intermediários.',
        componentBuilder: (_) => TrBreadcrumb(
          children: [
            TrBreadcrumbItem(child: const Text('Início'), onPress: () {}),
            TrBreadcrumbItem.collapsed(
              items: [
                TrBreadcrumbItem(
                  child: const Text('Financeiro'),
                  onPress: () {},
                ),
                TrBreadcrumbItem(
                  child: const Text('Contas a Receber'),
                  onPress: () {},
                ),
              ],
            ),
            const TrBreadcrumbItem(child: Text('Fatura #4821'), current: true),
          ],
        ),
        contextBuilder: _crumbCard,
      ),
    ),
    DocumentationDoAndDont<TrBreadcrumb>(
      type: DoAndDontType.do_,
      title: 'Marque o último item com current: true (sem onPress)',
      description:
          'O item atual recebe destaque tipográfico (w600) e estado semântico '
          'selecionado.',
      example: DocumentationExample<TrBreadcrumb>(
        title: 'Localização atual destacada',
        description: 'Diferencia visualmente links navegáveis da página atual.',
        componentBuilder: (_) => TrBreadcrumb(
          children: [
            TrBreadcrumbItem(child: const Text('Clientes'), onPress: () {}),
            const TrBreadcrumbItem(child: Text('Acme Ltda'), current: true),
          ],
        ),
        contextBuilder: _crumbCard,
      ),
    ),
    DocumentationDoAndDont<TrBreadcrumb>(
      type: DoAndDontType.do_,
      title: 'Personalize o separador via divider quando o produto exigir',
      description:
          'Por padrão usa TrIcons.chevronRight, mas aceita qualquer Widget '
          'como barra "/" ou ícone customizado.',
      code: '''
TrBreadcrumb(
  divider: const Text('/'),
  children: [
    TrBreadcrumbItem(child: const Text('Docs'), onPress: _goDocs),
    const TrBreadcrumbItem(child: Text('Navegação'), current: true),
  ],
)''',
    ),
    DocumentationDoAndDont<TrBreadcrumb>(
      type: DoAndDontType.dont_,
      title: 'Não coloque onPress no item atual da trilha',
      description:
          'O item que representa a página aberta não deve disparar navegação '
          'redundante.',
      code: '''
// Prefira marcar o último item como current: true sem onPress:
const TrBreadcrumbItem(child: Text('Fatura #4821'), current: true)''',
    ),
    DocumentationDoAndDont<TrBreadcrumb>(
      type: DoAndDontType.dont_,
      title: 'Não use TrBreadcrumb como substituto de TrStepIndicator',
      description:
          'Breadcrumbs representam hierarquia de páginas, não progresso '
          'sequencial de um formulário.',
      code: '''
// Para fluxos passo a passo, utilize TrStepIndicator.''',
    ),
    DocumentationDoAndDont<TrBreadcrumb>(
      type: DoAndDontType.dont_,
      title: 'Não exiba apenas um único item na trilha',
      description:
          'Em páginas raiz sem hierarquia acima, omita o breadcrumb para '
          'evitar ruído visual.',
      code: '''
// Exiba TrBreadcrumb apenas a partir do segundo nível hierárquico.''',
    ),
  ];

  @override
  List<DocumentationExample<TrBreadcrumb>> get realExamples => [
    DocumentationExample<TrBreadcrumb>(
      title: 'Portal Administrativo — 3 Níveis',
      description: 'Navegação típica de listagem até detalhe de registro.',
      componentBuilder: (_) => TrBreadcrumb(
        children: [
          TrBreadcrumbItem(child: const Text('Início'), onPress: () {}),
          TrBreadcrumbItem(child: const Text('Pedidos'), onPress: () {}),
          const TrBreadcrumbItem(child: Text('Pedido #4821'), current: true),
        ],
      ),
      contextBuilder: _crumbCard,
    ),
    DocumentationExample<TrBreadcrumb>(
      title: 'Hierarquia Profunda com Recolhimento',
      description: 'Níveis intermediários acessíveis via TrPopover.',
      componentBuilder: (_) => TrBreadcrumb(
        children: [
          TrBreadcrumbItem(child: const Text('Workspace'), onPress: () {}),
          TrBreadcrumbItem.collapsed(
            items: [
              TrBreadcrumbItem(child: const Text('Engenharia'), onPress: () {}),
              TrBreadcrumbItem(child: const Text('Mobile'), onPress: () {}),
            ],
          ),
          TrBreadcrumbItem(child: const Text('Componentes'), onPress: () {}),
          const TrBreadcrumbItem(child: Text('TrBreadcrumb'), current: true),
        ],
      ),
      contextBuilder: _crumbCard,
    ),
    DocumentationExample<TrBreadcrumb>(
      title: 'Separador Customizado ("/")',
      description: 'Estilo editorial/documentação usando barra simples.',
      componentBuilder: (context) {
        final ds = TrTheme.of(context);
        return TrBreadcrumb(
          divider: Text(
            '/',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          children: [
            TrBreadcrumbItem(child: const Text('Docs'), onPress: () {}),
            TrBreadcrumbItem(child: const Text('Navegação'), onPress: () {}),
            const TrBreadcrumbItem(child: Text('Breadcrumb'), current: true),
          ],
        );
      },
      contextBuilder: _crumbCard,
    ),
  ];
}

class _BreadcrumbPlayground extends StatefulWidget {
  const _BreadcrumbPlayground();

  @override
  State<_BreadcrumbPlayground> createState() => _BreadcrumbPlaygroundState();
}

class _BreadcrumbPlaygroundState extends State<_BreadcrumbPlayground> {
  bool _collapsed = false;
  bool _slashDivider = false;
  String _lastClicked = 'Nenhum';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    final items = _collapsed
        ? <TrBreadcrumbItem>[
            TrBreadcrumbItem(
              child: const Text('Início'),
              onPress: () => setState(() => _lastClicked = 'Início'),
            ),
            TrBreadcrumbItem.collapsed(
              items: [
                TrBreadcrumbItem(
                  child: const Text('Vendas'),
                  onPress: () => setState(() => _lastClicked = 'Vendas'),
                ),
                TrBreadcrumbItem(
                  child: const Text('Relatórios'),
                  onPress: () => setState(() => _lastClicked = 'Relatórios'),
                ),
              ],
            ),
            const TrBreadcrumbItem(child: Text('Resumo Mensal'), current: true),
          ]
        : <TrBreadcrumbItem>[
            TrBreadcrumbItem(
              child: const Text('Início'),
              onPress: () => setState(() => _lastClicked = 'Início'),
            ),
            TrBreadcrumbItem(
              child: const Text('Vendas'),
              onPress: () => setState(() => _lastClicked = 'Vendas'),
            ),
            TrBreadcrumbItem(
              child: const Text('Relatórios'),
              onPress: () => setState(() => _lastClicked = 'Relatórios'),
            ),
            const TrBreadcrumbItem(child: Text('Resumo Mensal'), current: true),
          ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: [
            FilterChip(
              label: const Text('Recolher intermediários'),
              selected: _collapsed,
              onSelected: (v) => setState(() => _collapsed = v),
            ),
            FilterChip(
              label: const Text('Separador "/"'),
              selected: _slashDivider,
              onSelected: (v) => setState(() => _slashDivider = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Último clique: $_lastClicked',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        _crumbCard(
          context,
          TrBreadcrumb(
            divider: _slashDivider ? const Text('/') : null,
            children: items,
          ),
        ),
      ],
    );
  }
}
