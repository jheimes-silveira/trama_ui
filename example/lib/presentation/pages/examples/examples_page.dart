import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../app_router.dart';
import '../../widgets/documentation_widgets.dart';
import 'design_system_docs_page.dart';
import 'side_menu_example_page.dart';
import 'timeline_example_page.dart';
import 'data_table_example_page.dart';

class ExamplesPage extends StatelessWidget {
  const ExamplesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Exemplos Práticos',
      description: 'Demonstrações completas de padrões de UI usando o Design System Trama UI.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Padrões de Tela',
            description:
                'Exemplos completos de telas seguindo os padrões do DS.',
            child: TrLayoutGrid(
              minColumnWidth: 280,
              children: [
                _ExampleCard(
                  icon: TrIcons.diamond,
                  title: 'Documentação do DS',
                  description:
                      'Guias, princípios e fundamentos do Design System.',
                  onTap: () => context.pushNamed(
                    AppRoutes.designSystemDocs,
                    extra: const DesignSystemDocsPage(),
                  ),
                  ds: ds,
                ),
                _ExampleCard(
                  icon: TrIcons.list,
                  title: 'Tela de Lista',
                  description: 'Listagem com busca, filtros, KPIs e paginação.',
                  onTap: () => context.go('/${AppRoutes.exampleList}'),
                  ds: ds,
                ),
                _ExampleCard(
                  icon: TrIcons.plus,
                  title: 'Formulário',
                  description: 'Tela de cadastro com validação e ações.',
                  onTap: () {
                    showTrToast(
                      context: context,
                      title: Text('Em desenvolvimento'),
                    );
                  },
                  ds: ds,
                ),
                _ExampleCard(
                  icon: TrIcons.pencil,
                  title: 'Tela de Detalhe',
                  description: 'Visualização de registro com ações.',
                  onTap: () {
                    showTrToast(
                      context: context,
                      title: Text('Em desenvolvimento'),
                    );
                  },
                  ds: ds,
                ),
                _ExampleCard(
                  icon: TrIcons.chartBar,
                  title: 'Dashboard',
                  description: 'Visão geral com métricas e gráficos.',
                  onTap: () {
                    showTrToast(
                      context: context,
                      title: Text('Em desenvolvimento'),
                    );
                  },
                  ds: ds,
                ),
                _ExampleCard(
                  icon: TrIcons.navigation,
                  title: 'Side Menu',
                  description: 'Menu lateral com seções e badges.',
                  onTap: () => context.pushNamed(
                    AppRoutes.sideMenu,
                    extra: const SideMenuExamplePage(),
                  ),
                  ds: ds,
                ),
                _ExampleCard(
                  icon: TrIcons.schedule,
                  title: 'Timeline',
                  description: 'Linha do tempo com eventos e estados.',
                  onTap: () => context.pushNamed(
                    AppRoutes.timeline,
                    extra: const TimelineExamplePage(),
                  ),
                  ds: ds,
                ),
                _ExampleCard(
                  icon: TrIcons.table,
                  title: 'Data Table',
                  description: 'Tabela de dados com ordenação e ações.',
                  onTap: () => context.pushNamed(
                    AppRoutes.dataTable,
                    extra: const DataTableExamplePage(),
                  ),
                  ds: ds,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Estrutura de uma Tela de Lista',
            description: 'Componentes principais usados em telas de listagem.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _StructureItem(
                    label: '1. Header',
                    description: 'Título + contador + ação primária',
                    ds: ds,
                  ),
                  _StructureItem(
                    label: '2. KPIs',
                    description: 'Cards de resumo com métricas',
                    ds: ds,
                  ),
                  _StructureItem(
                    label: '3. Busca + Filtros',
                    description: 'TrSearchField + TrSelectionGroup',
                    ds: ds,
                  ),
                  _StructureItem(
                    label: '4. Lista/Grid',
                    description: 'Conteúdo com empty/loading states',
                    ds: ds,
                  ),
                  _StructureItem(
                    label: '5. Paginação',
                    description: 'TrPagination (responsive)',
                    ds: ds,
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Navegação por Rota Nomeada',
            description:
                'Exemplo de como navegar para páginas usando pushNamed.',
            child: _CopyableCodeBlock(
              code: '''// Navegando para uma página de exemplo
context.pushNamed(
  AppRoutes.exampleList,
  extra: const ExampleListPage(),
);

// Com retorno de resultado
final result = await context.pushNamed<bool>(
  AppRoutes.formPage,
  extra: {'mode': 'edit'},
);

if (result == true) {
  // Atualizar dados
}

// Passando dados via extra
context.pushNamed(
  '/detail-page',
  extra: {'id': '123', 'mode': 'view'},
);''',
              ds: ds,
            ),
          ),
        ],
      ),
    );
  }
}

class _CopyableCodeBlock extends StatelessWidget {
  final String code;
  final TrTheme ds;

  const _CopyableCodeBlock({required this.code, required this.ds});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(
          color: ds.colors.outlineVariant.withValues(alpha: 0.3),
        ),
      ),
      child: SelectableText(
        code,
        style: ds.typography.bodySmall.copyWith(
          fontFamily: 'monospace',
          height: 1.5,
        ),
      ),
    );
  }
}

class _ExampleCard extends StatelessWidget {
  final TrIconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;
  final TrTheme ds;

  const _ExampleCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
    required this.ds,
  });

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: InkWell(
        onTap: onTap,
        borderRadius: ds.borderRadius.sm,
        child: Padding(
          padding: EdgeInsets.all(ds.spacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(ds.spacing.sm),
                decoration: BoxDecoration(
                  color: ds.colors.primaryContainer,
                  borderRadius: ds.borderRadius.sm,
                ),
                child: TrIcon(
                  icon,
                  size: 24,
                  color: ds.colors.onPrimaryContainer,
                ),
              ),
              SizedBox(height: ds.spacing.md),
              Text(
                title,
                style: ds.typography.titleMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.xs),
              Text(
                description,
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: ds.spacing.md),
              Row(
                children: [
                  Text(
                    'Ver exemplo',
                    style: ds.typography.labelMedium.copyWith(
                      color: ds.colors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: ds.spacing.xs),
                  TrIcon(
                    TrIcons.arrowRight,
                    size: 16,
                    color: ds.colors.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StructureItem extends StatelessWidget {
  final String label;
  final String description;
  final TrTheme ds;

  const _StructureItem({
    required this.label,
    required this.description,
    required this.ds,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.sm,
              vertical: ds.spacing.xxs,
            ),
            decoration: BoxDecoration(
              color: ds.colors.primaryContainer,
              borderRadius: ds.borderRadius.xs,
            ),
            child: Text(
              label,
              style: ds.typography.labelSmall.copyWith(
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
                color: ds.colors.onPrimaryContainer,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Expanded(child: Text(description, style: ds.typography.bodySmall)),
        ],
      ),
    );
  }
}
