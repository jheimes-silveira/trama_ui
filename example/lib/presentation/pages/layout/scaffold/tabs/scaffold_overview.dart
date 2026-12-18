import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _framedPreview(
  BuildContext context,
  TrScaffold scaffold, {
  double height = 220,
}) {
  final ds = TrTheme.of(context);
  return Container(
    height: height,
    decoration: BoxDecoration(
      border: Border.all(color: ds.colors.outlineVariant),
      borderRadius: ds.borderRadius.md,
    ),
    clipBehavior: Clip.antiAlias,
    child: scaffold,
  );
}

Widget _slotBar(BuildContext context, String label, {bool isFooter = false}) {
  final ds = TrTheme.of(context);
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: ds.spacing.md,
      vertical: ds.spacing.sm,
    ),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      border: Border(
        bottom: isFooter
            ? BorderSide.none
            : BorderSide(color: ds.colors.outlineVariant),
        top: isFooter
            ? BorderSide(color: ds.colors.outlineVariant)
            : BorderSide.none,
      ),
    ),
    child: Text(
      label,
      style: ds.typography.labelLarge.copyWith(color: ds.colors.onSurface),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    ),
  );
}

/// Aba Visão Geral da documentação de `TrScaffold`.
final class ScaffoldOverview extends ComponentOverviewTab<TrScaffold> {
  /// Cria uma [ScaffoldOverview].
  const ScaffoldOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _ScaffoldPlayground();

  @override
  List<DocumentationDoAndDont<TrScaffold>> get usageDoAndDont => [
    DocumentationDoAndDont<TrScaffold>(
      type: DoAndDontType.do_,
      title: 'Use os slots estruturais (header, sidebar, footer) em vez de empilhar manualmente',
      description:
          'Os slots integrados aplicam automaticamente bordas, fundos e '
          'padding do TrScaffoldStyle de forma consistente em toda a aplicação.',
      example: DocumentationExample<TrScaffold>(
        title: 'Header + conteúdo + footer',
        description: 'Estrutura completa com padding automático via childPad.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrScaffold(
            header: _slotBar(context, 'Cabeçalho da tela'),
            footer: _slotBar(context, 'Rodapé de ações', isFooter: true),
            childPad: true,
            child: Center(
              child: Text(
                'Conteúdo principal',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
            ),
          );
        },
        contextBuilder: (context, component) =>
            _framedPreview(context, component, height: 180),
      ),
    ),
    DocumentationDoAndDont<TrScaffold>(
      type: DoAndDontType.do_,
      title: 'Ative childPad: true para margens horizontais padronizadas',
      description:
          'Aplica TrScaffoldStyle.childPadding ao conteúdo principal sem '
          'precisar envolver cada página em Padding manual.',
      example: DocumentationExample<TrScaffold>(
        title: 'Conteúdo com childPad',
        description: 'Margens horizontais derivadas de theme.spacing.md.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrScaffold(
            childPad: true,
            child: Center(
              child: Text(
                'Alinhado ao grid horizontal do tema',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        },
        contextBuilder: (context, component) =>
            _framedPreview(context, component, height: 120),
      ),
    ),
    DocumentationDoAndDont<TrScaffold>(
      type: DoAndDontType.do_,
      title: 'Combine sidebar com telas desktop/tablet',
      description:
          'O slot sidebar renderiza uma coluna persistente à esquerda com '
          'sidebarBackgroundColor e divisória automática.',
      example: DocumentationExample<TrScaffold>(
        title: 'Layout com sidebar persistente',
        description: 'Navegação lateral ao lado da área principal.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrScaffold(
            sidebar: SizedBox(
              width: 92,
              child: Padding(
                padding: EdgeInsets.all(ds.spacing.sm),
                child: Text(
                  'Menu',
                  style: ds.typography.labelMedium.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
              ),
            ),
            childPad: true,
            child: Center(
              child: Text(
                'Área principal',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ),
          );
        },
        contextBuilder: (context, component) =>
            _framedPreview(context, component, height: 140),
      ),
    ),
    DocumentationDoAndDont<TrScaffold>(
      type: DoAndDontType.dont_,
      title: 'Não omita body e child simultaneamente',
      description:
          'O construtor exige que ao menos um entre body ou child seja '
          'informado (assert body != null || child != null).',
      code: '''
// Incorreto: dispara assert
const TrScaffold(
  header: HeaderWidget(),
)''',
    ),
    DocumentationDoAndDont<TrScaffold>(
      type: DoAndDontType.dont_,
      title: 'Não informe appBar e appBars esperando que ambas sejam exibidas',
      description:
          'Quando appBar (PreferredSizeWidget) é fornecida, ela sobrescreve '
          'a lista appBars sincronizada com rolagem.',
      code: '''
// Escolha apenas um mecanismo de barra superior:
// appBar: AppBar(...) OU appBars: [TrAppBar(...)]''',
    ),
    DocumentationDoAndDont<TrScaffold>(
      type: DoAndDontType.dont_,
      title: 'Não aninhe TrScaffold dentro de outro TrScaffold sem necessidade',
      description:
          'Scaffolds aninhados duplicam Insets de teclado e geram conflitos '
          'com SnackBar/Drawer. Use TrCard ou Column para subseções internas.',
      code: '''
// Prefira compor subseções com Column/TrCard dentro de um único TrScaffold.''',
    ),
  ];

  @override
  List<DocumentationExample<TrScaffold>> get realExamples => [
    DocumentationExample<TrScaffold>(
      title: 'Painel Administrativo — Sidebar + Header + Conteúdo',
      description:
          'Estrutura completa de dashboard SaaS com navegação lateral '
          'persistente e barra superior.',
      componentBuilder: (context) {
        final ds = TrTheme.of(context);
        return TrScaffold(
          sidebar: SizedBox(
            width: 96,
            child: Padding(
              padding: EdgeInsets.all(ds.spacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Trama',
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.primary,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  Text(
                    'Pedidos',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                  SizedBox(height: ds.spacing.xs),
                  Text(
                    'Clientes',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          header: _slotBar(context, 'Visão Geral de Pedidos'),
          childPad: true,
          child: Center(
            child: Text(
              '128 pedidos ativos hoje',
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
          ),
        );
      },
      contextBuilder: (context, component) =>
          _framedPreview(context, component, height: 190),
    ),
    DocumentationExample<TrScaffold>(
      title: 'Checkout — Cabeçalho + Resumo + Rodapé de Confirmação',
      description:
          'Fluxo focado com header informativo e footer fixo para ação '
          'principal de pagamento.',
      componentBuilder: (context) {
        final ds = TrTheme.of(context);
        return TrScaffold(
          header: _slotBar(context, 'Checkout • Etapa 2 de 3'),
          footer: _slotBar(
            context,
            'Total: R\$ 349,90 • Pagar',
            isFooter: true,
          ),
          childPad: true,
          child: Center(
            child: Text(
              'Resumo dos itens e frete selecionado',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        );
      },
      contextBuilder: (context, component) =>
          _framedPreview(context, component, height: 190),
    ),
    DocumentationExample<TrScaffold>(
      title: 'Tela Mobile — AppBar + FAB',
      description:
          'Composição móvel clássica com barra superior e botão flutuante para '
          'criação rápida.',
      componentBuilder: (context) {
        final ds = TrTheme.of(context);
        return TrScaffold(
          header: _slotBar(context, 'Minhas Tarefas'),
          floatingActionButton: FloatingActionButton.small(
            onPressed: () {},
            child: const Icon(Icons.add),
          ),
          childPad: true,
          child: Center(
            child: Text(
              'Toque no botão + para adicionar uma tarefa',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        );
      },
      contextBuilder: (context, component) =>
          _framedPreview(context, component, height: 190),
    ),
  ];
}

class _ScaffoldPlayground extends StatefulWidget {
  const _ScaffoldPlayground();

  @override
  State<_ScaffoldPlayground> createState() => _ScaffoldPlaygroundState();
}

class _ScaffoldPlaygroundState extends State<_ScaffoldPlayground> {
  bool _showHeader = true;
  bool _showSidebar = false;
  bool _showFooter = true;
  bool _childPad = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.md,
          runSpacing: ds.spacing.sm,
          children: [
            _Toggle(
              label: 'Header',
              value: _showHeader,
              onChanged: (v) => setState(() => _showHeader = v),
            ),
            _Toggle(
              label: 'Sidebar',
              value: _showSidebar,
              onChanged: (v) => setState(() => _showSidebar = v),
            ),
            _Toggle(
              label: 'Footer',
              value: _showFooter,
              onChanged: (v) => setState(() => _showFooter = v),
            ),
            _Toggle(
              label: 'childPad',
              value: _childPad,
              onChanged: (v) => setState(() => _childPad = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        _framedPreview(
          context,
          TrScaffold(
            header: _showHeader ? _slotBar(context, 'Cabeçalho') : null,
            sidebar: _showSidebar
                ? SizedBox(
                    width: 84,
                    child: Center(
                      child: Text(
                        'Menu',
                        style: ds.typography.labelMedium.copyWith(
                          color: ds.colors.onSurface,
                        ),
                      ),
                    ),
                  )
                : null,
            footer: _showFooter
                ? _slotBar(context, 'Rodapé', isFooter: true)
                : null,
            childPad: _childPad,
            child: Container(
              color: ds.colors.primary.withValues(alpha: 0.08),
              alignment: Alignment.center,
              child: Text(
                'Conteúdo (childPad: $_childPad)',
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          height: 200,
        ),
      ],
    );
  }
}

class _Toggle extends StatelessWidget {
  const _Toggle({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: ds.typography.labelMedium.copyWith(color: ds.colors.onSurface),
        ),
        SizedBox(width: ds.spacing.xs),
        TrSwitch(value: value, onChanged: onChanged),
      ],
    );
  }
}
