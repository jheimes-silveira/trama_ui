import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class ScaffoldPage extends StatelessWidget {
  const ScaffoldPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrScaffold',
      description:
          'Scaffold estendido com suporte a múltiplos AppBars sincronizados com scroll e barra fixa inferior.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Estrutura do TrScaffold',
            description: 'Componentes principais.',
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
                    label: 'appBars',
                    description: 'Lista de TrAppBars que respondem ao scroll.',
                    color: ds.colors.primaryContainer,
                    ds: ds,
                  ),
                  _StructureItem(
                    label: 'body',
                    description: 'Conteúdo principal da página.',
                    color: ds.colors.secondaryContainer,
                    ds: ds,
                  ),
                  _StructureItem(
                    label: 'fixedBottomBar',
                    description: 'Barra de ações fixa no rodapé.',
                    color: ds.colors.tertiaryContainer,
                    ds: ds,
                  ),
                  _StructureItem(
                    label: 'bottomNavigationBar',
                    description: 'Navegação inferior.',
                    color: ds.colors.surfaceContainerHighest,
                    ds: ds,
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'AppBars com Scroll',
            description:
                'AppBars sincronizados que aparecem/ocultam durante scroll.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TrIcon(
                        TrIcons.checkCircle,
                        size: 20,
                        color: ds.colors.primary,
                      ),
                      SizedBox(width: ds.spacing.sm),
                      Text(
                        'AppBar Pinned (padrão em listagens)',
                        style: ds.typography.bodyMedium.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.xs),
                  Text(
                    'Fica visível no topo durante o scroll.',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  Row(
                    children: [
                      TrIcon(
                        TrIcons.arrowsOutCardinal,
                        size: 20,
                        color: ds.colors.primary,
                      ),
                      SizedBox(width: ds.spacing.sm),
                      Text(
                        'AppBar Floating (dashboards)',
                        style: ds.typography.bodyMedium.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.xs),
                  Text(
                    'Aparece/disparece conforme scroll.',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'FixedBottomBar',
            description: 'Barra fixa para ações primárias em formulários.',
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(ds.spacing.md),
                  decoration: BoxDecoration(
                    color: ds.colors.surfaceContainerHighest,
                    borderRadius: ds.borderRadius.sm,
                  ),
                  child: TrFixedBottomBar(
                    style: TrFixedBottomBarStyle.row,
                    textNegative: 'Cancelar',
                    onPressedNegative: () {},
                    textPositive: 'Salvar',
                    onPressedPositive: () {},
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                Container(
                  padding: EdgeInsets.all(ds.spacing.md),
                  decoration: BoxDecoration(
                    color: ds.colors.surfaceContainerHighest,
                    borderRadius: ds.borderRadius.sm,
                  ),
                  child: TrFixedBottomBar(
                    style: TrFixedBottomBarStyle.column,
                    textNegative: 'Cancelar',
                    onPressedNegative: () {},
                    textPositive: 'Salvar alterações',
                    onPressedPositive: () {},
                    isLoadingPositive: true,
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplo de Estrutura',
            description: 'Estrutura completa de uma página de listagem.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                'TrScaffold(\n'
                '  appBars: [\n'
                '    TrAppBar(\n'
                '      title: Text("Clientes"),\n'
                '      behavior: TrAppBarBehavior.pinned,\n'
                '      actions: [\n'
                '        TrIconButton(...),\n'
                '      ],\n'
                '    ),\n'
                '  ],\n'
                '  body: SafeArea(\n'
                '    top: false,\n'
                '    child: Column([...]),\n'
                '  ),\n'
                '  fixedBottomBar: TrFixedBottomBar(\n'
                '    textPositive: "Novo Cliente",\n'
                '    onPressedPositive: () {},\n'
                '  ),\n'
                ')',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
          ComponentSection(
            title: 'Regras de Uso',
            description: 'Boas práticas para TrScaffold.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UsageRule(
                  rule: 'AppBar pinned',
                  description:
                      'Use em listagens longas para manter o título visível.',
                ),
                UsageRule(
                  rule: 'AppBar floating',
                  description:
                      'Use em dashboards onde o scroll revela mais conteúdo.',
                ),
                UsageRule(
                  rule: 'FixedBottomBar',
                  description:
                      'Use em telas de formulário para manter ações acessíveis.',
                ),
                UsageRule(
                  rule: 'SafeArea',
                  description:
                      'Use SafeArea com top: false para sincronizar com appBars.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StructureItem extends StatelessWidget {
  final String label;
  final String description;
  final Color color;
  final TrTheme ds;

  const _StructureItem({
    required this.label,
    required this.description,
    required this.color,
    required this.ds,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(width: ds.spacing.sm),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.sm,
              vertical: ds.spacing.xxs,
            ),
            decoration: BoxDecoration(
              color: color,
              borderRadius: ds.borderRadius.xs,
            ),
            child: Text(
              label,
              style: ds.typography.labelSmall.copyWith(
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.sm),
          Expanded(child: Text(description, style: ds.typography.bodySmall)),
        ],
      ),
    );
  }
}
