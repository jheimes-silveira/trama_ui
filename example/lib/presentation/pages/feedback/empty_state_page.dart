import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class EmptyStatePage extends StatelessWidget {
  const EmptyStatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrEmptyState',
      description:
          'Tela vazia padronizada: ícone em container circular + título + descrição.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Uso Básico',
            description: 'Empty state simples.',
            child: Center(
              child: TrEmptyState(
                icon: TrIcons.fileText,
                title: 'Nenhum documento encontrado',
                description: 'Adicione seu primeiro documento para começar.',
              ),
            ),
          ),
          ComponentSection(
            title: 'Com Ação',
            description: 'Empty state com botão de ação.',
            child: Center(
              child: Column(
                children: [
                  TrEmptyState(
                    icon: TrIcons.account,
                    title: 'Nenhum cliente cadastrado',
                    description:
                        'Cadastre seu primeiro cliente para gerenciar suas informações.',
                  ),
                  SizedBox(height: ds.spacing.lg),
                  TrButton(
                    label: 'Cadastrar cliente',
                    variant: TrButtonVariant.primary,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Ícones por Contexto',
            description: 'Empty states para diferentes contextos.',
            child: Column(
              children: [
                _EmptyStateExample(
                  icon: TrIcons.fileText,
                  title: 'Nenhum documento',
                  description: 'Suas faturas aparecerão aqui.',
                  ds: ds,
                ),
                SizedBox(height: ds.spacing.lg),
                _EmptyStateExample(
                  icon: TrIcons.search,
                  title: 'Nenhum resultado',
                  description: 'Tente ajustar sua busca ou filtros.',
                  ds: ds,
                ),
                SizedBox(height: ds.spacing.lg),
                _EmptyStateExample(
                  icon: TrIcons.chartBar,
                  title: 'Lista vazia',
                  description: 'Não há itens para exibir no momento.',
                  ds: ds,
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Com Ícone Personalizado',
            description: 'Empty state com ícone customizado.',
            child: Center(
              child: Column(
                children: [
                  TrEmptyState(
                    icon: TrIcons.parcel,
                    title: 'Sem produtos',
                    description: 'Adicione produtos ao seu catálogo.',
                  ),
                  SizedBox(height: ds.spacing.lg),
                  TrButton(
                    label: 'Adicionar produto',
                    variant: TrButtonVariant.primary,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Em Contexto de Lista',
            description: 'Empty state em uma listagem.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.md,
              ),
              child: Column(
                children: [
                  TrEmptyState(
                    icon: TrIcons.users,
                    title: 'Nenhum cliente encontrado',
                    description:
                        'Ajuste os filtros ou cadastre um novo cliente.',
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Regras de Uso',
            description: 'Boas práticas para empty states.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _UsageRule(
                  rule: 'Ícone ilustrativo',
                  description: 'Use ícone relevante ao contexto, não genérico.',
                ),
                _UsageRule(
                  rule: 'Título claro',
                  description:
                      'Explique o que está vazio em linguagem simples.',
                ),
                _UsageRule(
                  rule: 'Descrição + ação',
                  description: 'Diga o que fazer para resolver (se aplicável).',
                ),
                _UsageRule(
                  rule: 'Ação opcional',
                  description: 'Ofereça CTA quando houver uma ação clara.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso do TrEmptyState.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                '// Básico\n'
                'TrEmptyState(\n'
                '  icon: TrIcons.fileText,\n'
                '  title: "Nenhum documento",\n'
                '  description: "Adicione seu primeiro documento.",\n'
                ')\n\n'
                '// Com ação (botão separado)\n'
                'TrEmptyState(\n'
                '  icon: TrIcons.account,\n'
                '  title: "Nenhum cliente",\n'
                '  description: "Cadastre seu primeiro cliente.",\n'
                ')\n'
                'TrButton(\n'
                '  label: "Cadastrar",\n'
                '  onPressed: () {},\n'
                ')\n\n'
                '// Em state machine\n'
                'controller.items.isEmpty\n'
                ' ? TrEmptyState(...)\n'
                '  : _buildList()',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyStateExample extends StatelessWidget {
  final TrIconData icon;
  final String title;
  final String description;
  final TrTheme ds;

  const _EmptyStateExample({
    required this.icon,
    required this.title,
    required this.description,
    required this.ds,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ds.spacing.lg),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.md,
      ),
      child: TrEmptyState(icon: icon, title: title, description: description),
    );
  }
}

class _UsageRule extends StatelessWidget {
  final String rule;
  final String description;

  const _UsageRule({required this.rule, required this.description});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(TrIcons.checkCircle, size: 16, color: ds.colors.success),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: ds.typography.bodyMedium,
                children: [
                  TextSpan(
                    text: '$rule: ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: description),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
