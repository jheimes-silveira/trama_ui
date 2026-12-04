import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class AppBarPage extends StatelessWidget {
  const AppBarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrAppBar',
      description:
          'Barra superior com BackdropFilter e 3 comportamentos: normal, floating e pinned.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Comportamentos',
            description: '3 modos de comportamento do AppBar.',
            child: Column(
              children: [
                _BehaviorExample(
                  name: 'Normal',
                  description:
                      'Comportamento padrão, acompanha o scroll normalmente.',
                  behavior: TrAppBarBehavior.normal,
                  ds: ds,
                ),
                SizedBox(height: ds.spacing.md),
                _BehaviorExample(
                  name: 'Floating',
                  description:
                      'Flutua sobre o conteúdo, aparece/disparece com scroll.',
                  behavior: TrAppBarBehavior.floating,
                  ds: ds,
                ),
                SizedBox(height: ds.spacing.md),
                _BehaviorExample(
                  name: 'Pinned',
                  description: 'Fica fixo no topo, sempre visível.',
                  behavior: TrAppBarBehavior.pinned,
                  ds: ds,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Com Leading',
            description: 'AppBar com botão de voltar.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: TrAppBar(
                leading: IconButton(
                  icon: TrIcon(TrIcons.arrowBack, color: ds.colors.onSurface),
                  onPressed: () {},
                ),
                title: Text(
                  'Título da Página',
                  style: ds.typography.titleLarge,
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Com Actions',
            description: 'AppBar com ícones de ação.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: TrAppBar(
                title: Text('Página', style: ds.typography.titleLarge),
                actions: [
                  TrIconButton(
                    icon: TrIcons.refresh,
                    onPressed: () {},
                    tooltip: 'Atualizar',
                  ),
                  TrIconButton(
                    icon: TrIcons.tune,
                    onPressed: () {},
                    tooltip: 'Filtrar',
                  ),
                  TrIconButton(
                    icon: TrIcons.moreVertical,
                    onPressed: () {},
                    tooltip: 'Mais',
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Propriedades configuráveis do TrAppBar.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ParamRow(
                  param: 'title',
                  type: 'Widget?',
                  description: 'Widget de título (geralmente Text).',
                ),
                ParamRow(
                  param: 'leading',
                  type: 'Widget?',
                  description:
                      'Widget à esquerda (geralmente IconButton/BackButton).',
                ),
                ParamRow(
                  param: 'actions',
                  type: 'List<Widget>?',
                  description: 'Lista de widgets de ação à direita.',
                ),
                ParamRow(
                  param: 'behavior',
                  type: 'TrAppBarBehavior',
                  defaultValue: 'normal',
                  description: 'Comportamento de scroll.',
                ),
                ParamRow(
                  param: 'centerTitle',
                  type: 'bool?',
                  description: 'Se o título deve estar centralizado.',
                ),
                ParamRow(
                  param: 'leadingWidth',
                  type: 'double?',
                  description: 'Largura do slot do leading.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso do TrAppBar.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                '// Básico\n'
                'TrAppBar(\n'
                '  title: Text("Título"),\n'
                ')\n\n'
                '// Com ações\n'
                'TrAppBar(\n'
                '  title: Text("Clientes"),\n'
                '  actions: [\n'
                '    TrIconButton(\n'
                '      icon: TrIcons.refresh,\n'
                '      onPressed: () {},\n'
                '    ),\n'
                '  ],\n'
                ')\n\n'
                '// Com leading\n'
                'TrAppBar(\n'
                '  leading: BackButton(...),\n'
                '  title: Text("Editar Cliente"),\n'
                '  behavior: TrAppBarBehavior.pinned,\n'
                ')',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BehaviorExample extends StatelessWidget {
  final String name;
  final String description;
  final TrAppBarBehavior behavior;
  final TrTheme ds;

  const _BehaviorExample({
    required this.name,
    required this.description,
    required this.behavior,
    required this.ds,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
                  name,
                  style: ds.typography.labelMedium.copyWith(
                    fontWeight: FontWeight.bold,
                    color: ds.colors.onPrimaryContainer,
                  ),
                ),
              ),
              SizedBox(width: ds.spacing.sm),
              Text(
                behavior.name,
                style: ds.typography.bodySmall.copyWith(
                  fontFamily: 'monospace',
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.xs),
          Text(
            description,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
