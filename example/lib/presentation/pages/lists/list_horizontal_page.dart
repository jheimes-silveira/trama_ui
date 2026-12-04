import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class ListHorizontalPage extends StatelessWidget {
  const ListHorizontalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrListHorizontal',
      description:
          'Lista horizontal com título opcional e botão "Ver tudo". Suporta 4 tamanhos: small, medium, large e productTile.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Tamanho Small',
            description:
                'Items compactos para navegação rápida (altura: 96px).',
            child: TrListHorizontal(
              title: 'Categorias',
              size: CardSize.small,
              onPressedShowAll: () {},
              items: List.generate(
                6,
                (index) => Container(
                  padding: EdgeInsets.all(ds.spacing.sm),
                  decoration: BoxDecoration(
                    color: ds.colors.primaryContainer,
                    borderRadius: ds.borderRadius.sm,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TrIcon(
                        [
                          TrIcons.user,
                          TrIcons.briefcase,
                          TrIcons.receipt,
                          TrIcons.chartLine,
                          TrIcons.calendar,
                          TrIcons.folder,
                        ][index],
                        size: 24,
                        color: ds.colors.onPrimaryContainer,
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'Item ${index + 1}',
                        style: ds.typography.labelSmall.copyWith(
                          color: ds.colors.onPrimaryContainer,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Tamanho Medium',
            description: 'Items em cards com borda (altura: 160px).',
            child: TrListHorizontal(
              title: 'Produtos em destaque',
              size: CardSize.medium,
              onPressedShowAll: () {},
              items: List.generate(
                4,
                (index) => SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: ds.colors.surfaceContainerHighest,
                            borderRadius: ds.borderRadius.onlyTop,
                          ),
                          child: Center(
                            child: TrIcon(
                              TrIcons.image,
                              size: 32,
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(ds.spacing.sm),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Produto ${index + 1}',
                              style: ds.typography.labelMedium.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              'R\$ ${((index + 1) * 29.90).toStringAsFixed(2)}',
                              style: ds.typography.labelSmall.copyWith(
                                color: ds.colors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Tamanho Large',
            description: 'Items maiores com mais detalhes (altura: 200px).',
            child: TrListHorizontal(
              title: 'Clientes recentes',
              size: CardSize.large,
              onPressedShowAll: () {},
              items: List.generate(
                3,
                (index) => SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: ds.colors.primaryContainer,
                            borderRadius: ds.borderRadius.onlyTop,
                          ),
                          child: Center(
                            child: TrIcon(
                              TrIcons.user,
                              size: 48,
                              color: ds.colors.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(ds.spacing.md),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Cliente ${index + 1}',
                              style: ds.typography.titleSmall.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: ds.spacing.xs),
                            Text(
                              'Status: Ativo',
                              style: ds.typography.bodySmall.copyWith(
                                color: ds.colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Sem Título',
            description: 'Lista horizontal sem título nem botão "Ver tudo".',
            child: TrListHorizontal(
              size: CardSize.small,
              items: List.generate(
                5,
                (index) => Container(
                  width: 80,
                  padding: EdgeInsets.all(ds.spacing.sm),
                  decoration: BoxDecoration(
                    color: ds.colors.secondaryContainer,
                    borderRadius: ds.borderRadius.sm,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TrIcon(
                        TrIcons.bell,
                        size: 24,
                        color: ds.colors.onSecondaryContainer,
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'Item ${index + 1}',
                        style: ds.typography.labelSmall.copyWith(
                          color: ds.colors.onSecondaryContainer,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Lista Vazia',
            description: 'Comportamento quando não há items.',
            child: TrListHorizontal(title: 'Sem items', items: const []),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso do TrListHorizontal.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                'TrListHorizontal(\n'
                '  title: "Produtos em destaque",\n'
                '  size: CardSize.medium,\n'
                '  onPressedShowAll: () {\n'
                '    Modular.to.pushNamed("/products");\n'
                '  },\n'
                '  items: products\n'
                '    .map((p) => ProductCard(product: p))\n'
                '    .toList(),\n'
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
