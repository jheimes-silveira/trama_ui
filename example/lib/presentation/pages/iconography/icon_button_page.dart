import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class IconButtonPage extends StatelessWidget {
  const IconButtonPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrIconButton',
      description:
          'Botão de ícone com suporte a tooltip integrado. '
          'Use para ações em AppBar, ListTile e botões compactos. '
          'O tooltip exibe automaticamente o semanticLabel do ícone se não for fornecido.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Uso Básico',
            description:
                'TrIconButton requer icon e onPressed. O tooltip é opcional e '
                'usa o semanticLabel do ícone por padrão.',
            child: Row(
              children: [
                TrIconButton(icon: TrIcons.add, onPressed: () {}),
                SizedBox(width: ds.spacing.md),
                TrIconButton(icon: TrIcons.refresh, onPressed: () {}),
                SizedBox(width: ds.spacing.md),
                TrIconButton(icon: TrIcons.copy, onPressed: () {}),
                SizedBox(width: ds.spacing.md),
                TrIconButton(icon: TrIcons.share, onPressed: () {}),
              ],
            ),
          ),
          ComponentSection(
            title: 'Tooltip Personalizado',
            description:
                'Forneça um tooltip customizado para melhor experiência do usuário.',
            child: Row(
              children: [
                TrIconButton(
                  icon: TrIcons.search,
                  onPressed: () {},
                  tooltip: 'Buscar produtos',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.tune,
                  onPressed: () {},
                  tooltip: 'Filtrar resultados',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.list,
                  onPressed: () {},
                  tooltip: 'Ordenar por nome',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Variantes de Cor',
            description:
                'Diferentes cores para diferentes contextos e estados.',
            child: Row(
              children: [
                TrIconButton(
                  icon: TrIcons.check,
                  onPressed: () {},
                  color: ds.colors.success,
                  tooltip: 'Confirmar',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.close,
                  onPressed: () {},
                  color: ds.colors.error,
                  tooltip: 'Cancelar',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.warning,
                  onPressed: () {},
                  color: ds.colors.warning,
                  tooltip: 'Aviso',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.info,
                  onPressed: () {},
                  color: ds.colors.primary,
                  tooltip: 'Informação',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Tamanhos',
            description:
                'Use o parâmetro size para especificar o tamanho do ícone em pixels. '
                'O hit target mínimo é 48px para acessibilidade.',
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _SizeButton(size: 32, label: 'Small'),
                SizedBox(width: ds.spacing.lg),
                _SizeButton(size: 40, label: 'Medium'),
                SizedBox(width: ds.spacing.lg),
                _SizeButton(size: 48, label: 'Large'),
              ],
            ),
          ),
          ComponentSection(
            title: 'Estados',
            description: 'Estado normal e desabilitado.',
            child: Row(
              children: [
                TrIconButton(
                  icon: TrIcons.star,
                  onPressed: () {},
                  tooltip: 'Normal',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.star,
                  onPressed: null,
                  tooltip: 'Desabilitado',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Tamanhos Customizados',
            description:
                'Passe um valor double para size para obter um ícone do tamanho específico.',
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                TrIconButton(
                  icon: TrIcons.home,
                  onPressed: () {},
                  size: 16,
                  tooltip: '16px',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.home,
                  onPressed: () {},
                  size: 20,
                  tooltip: '20px',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.home,
                  onPressed: () {},
                  size: 24,
                  tooltip: '24px',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.home,
                  onPressed: () {},
                  size: 32,
                  tooltip: '32px',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.home,
                  onPressed: () {},
                  size: 40,
                  tooltip: '40px',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Grupo de Ações',
            description: 'Uso típico em AppBar ou barras de ferramentas.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TrIconButton(
                    icon: TrIcons.refresh,
                    onPressed: () {},
                    tooltip: 'Atualizar',
                  ),
                  SizedBox(width: ds.spacing.xs),
                  TrIconButton(
                    icon: TrIcons.tune,
                    onPressed: () {},
                    tooltip: 'Filtros',
                  ),
                  SizedBox(width: ds.spacing.xs),
                  TrIconButton(
                    icon: TrIcons.moreVertical,
                    onPressed: () {},
                    tooltip: 'Mais opções',
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Ações de CRUD',
            description:
                'Exemplo de botões para operações de criação, edição e exclusão.',
            child: Row(
              children: [
                TrIconButton(
                  icon: TrIcons.add,
                  onPressed: () {},
                  color: ds.colors.success,
                  tooltip: 'Adicionar novo',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.copy,
                  onPressed: () {},
                  color: ds.colors.primary,
                  tooltip: 'Duplicar',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.close,
                  onPressed: () {},
                  color: ds.colors.error,
                  tooltip: 'Remover',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Navegação',
            description: 'Botões para navegação entre páginas.',
            child: Row(
              children: [
                TrIconButton(
                  icon: TrIcons.arrowBack,
                  onPressed: () {},
                  tooltip: 'Voltar',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.arrowForward,
                  onPressed: () {},
                  tooltip: 'Avançar',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.firstPage,
                  onPressed: () {},
                  tooltip: 'Primeira página',
                ),
                SizedBox(width: ds.spacing.md),
                TrIconButton(
                  icon: TrIcons.lastPage,
                  onPressed: () {},
                  tooltip: 'Última página',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso do TrIconButton.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                '// Básico\n'
                'TrIconButton(\n'
                '  icon: TrIcons.refresh,\n'
                '  onPressed: () {},\n'
                ')\n\n'
                '// Com tooltip customizado\n'
                'TrIconButton(\n'
                '  icon: TrIcons.copy,\n'
                '  onPressed: () {},\n'
                '  tooltip: "Copiar item",\n'
                ')\n\n'
                '// Com cor customizada\n'
                'TrIconButton(\n'
                '  icon: TrIcons.add,\n'
                '  onPressed: () {},\n'
                '  color: ds.colors.success,\n'
                '  tooltip: "Adicionar",\n'
                ')\n\n'
                '// Desabilitado\n'
                'TrIconButton(\n'
                '  icon: TrIcons.share,\n'
                '  onPressed: null,\n'
                '  tooltip: "Compartilhar",\n'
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

class _SizeButton extends StatelessWidget {
  final double size;
  final String label;

  const _SizeButton({required this.size, required this.label});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      children: [
        TrIconButton(
          icon: TrIcons.search,
          onPressed: () {},
          size: size,
          tooltip: '$size px',
        ),
        SizedBox(height: ds.spacing.xs),
        Text(
          label,
          style: ds.typography.labelSmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
