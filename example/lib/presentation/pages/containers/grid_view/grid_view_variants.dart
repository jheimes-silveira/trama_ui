import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Visual variants and configurations for [TrGridView].
class GridViewVariantsPage extends StatelessWidget {
  /// Creates a [GridViewVariantsPage].
  const GridViewVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrGridView — Variantes',
      description: 'Layouts de linhas alinhadas (TrGridLayout.rows com stretch, start, center e end), masonry (TrGridLayout.masonry), tiles com múltiplas colunas (columnSpan), colunas responsivas (TrGridColumns), rolagem horizontal e ordem reversa.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Linhas Alinhadas (TrGridLayout.rows) e TrGridRowFit',
            description: 'Cada linha assume a altura do seu item mais alto. O parâmetro fit define como os itens menores ocupam o espaço restante: stretch (padrão), start, center ou end.',
            child: Column(
              children: <Widget>[
                for (final fit in TrGridRowFit.values) ...<Widget>[
                  TrCard(
                    padding: EdgeInsets.all(ds.spacing.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'TrGridLayout.rows(fit: TrGridRowFit.${fit.name})',
                          style: ds.typography.labelMedium.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                        SizedBox(height: ds.spacing.xs),
                        TrGridView(
                          crossAxisCount: 3,
                          layout: TrGridLayout.rows(fit: fit),
                          crossAxisSpacing: ds.spacing.sm,
                          mainAxisSpacing: ds.spacing.sm,
                          itemCount: 3,
                          itemBuilder: (context, index) => _VariantTile(
                            title: 'Card ${index + 1}',
                            subtitle: index == 1
                                ? 'Card mais alto com texto em três linhas para expandir a altura da linha.'
                                : 'Curto',
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                ],
              ],
            ),
          ),
          ComponentSection(
            title: 'Masonry (TrGridLayout.masonry)',
            description: 'Estilo Pinterest: cada tile mantém sua altura natural e é posicionado na coluna que termina primeiro.',
            child: TrCard(
              padding: EdgeInsets.all(ds.spacing.md),
              child: TrGridView(
                crossAxisCount: 3,
                layout: const TrGridLayout.masonry(),
                crossAxisSpacing: ds.spacing.sm,
                mainAxisSpacing: ds.spacing.sm,
                itemCount: 6,
                itemBuilder: (context, index) => _VariantTile(
                  title: 'Nota #${index + 1}',
                  subtitle: switch (index % 3) {
                    0 => 'Texto curto.',
                    1 => 'Texto médio com duas linhas de conteúdo para variar a altura.',
                    _ => 'Texto mais longo ocupando várias linhas para demonstrar o empilhamento livre do layout masonry.',
                  },
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Tiles com Múltiplas Colunas (columnSpan)',
            description: 'Itens podem ocupar 2 ou mais colunas em ambos os layouts. Um span maior que o total de colunas ocupa a linha inteira (ex.: banner no topo).',
            child: TrCard(
              padding: EdgeInsets.all(ds.spacing.md),
              child: TrGridView(
                crossAxisCount: 3,
                crossAxisSpacing: ds.spacing.sm,
                mainAxisSpacing: ds.spacing.sm,
                itemCount: 5,
                columnSpan: (i) => i == 0 ? 3 : (i == 1 ? 2 : 1),
                itemBuilder: (context, index) => _VariantTile(
                  title: switch (index) {
                    0 => 'Banner Full-Width (span: 3)',
                    1 => 'Destaque (span: 2)',
                    _ => 'Item ${index + 1}',
                  },
                  subtitle: 'columnSpan dinâmico',
                  highlighted: index < 2,
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Colunas Responsivas (TrGridColumns)',
            description: 'TrGridColumns.minExtent mantém largura mínima legível (com teto opcional maxCount), enquanto TrGridColumns.maxExtent limita a largura máxima.',
            child: TrCard(
              padding: EdgeInsets.all(ds.spacing.md),
              child: TrGridView(
                columns: const TrGridColumns.minExtent(150, maxCount: 4),
                crossAxisSpacing: ds.spacing.sm,
                mainAxisSpacing: ds.spacing.sm,
                itemCount: 6,
                itemBuilder: (context, index) => _VariantTile(
                  title: 'Tile ${index + 1}',
                  subtitle: 'minExtent: 150, max: 4',
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Grade Horizontal (scrollDirection: Axis.horizontal)',
            description: 'No modo horizontal, as colunas viram faixas verticais e cada tile define sua própria largura.',
            child: TrCard(
              padding: EdgeInsets.all(ds.spacing.md),
              child: SizedBox(
                height: 160,
                child: TrGridView.builder(
                  scrollDirection: Axis.horizontal,
                  crossAxisCount: 2,
                  crossAxisSpacing: ds.spacing.sm,
                  mainAxisSpacing: ds.spacing.sm,
                  itemCount: 10,
                  itemBuilder: (context, index) => _VariantTile(
                    title: 'Item ${index + 1}',
                    subtitle: index.isEven ? 'Curto' : 'Largura maior no eixo',
                  ),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Ordem Reversa (reverse: true)',
            description: 'Inverte a direção de empilhamento das linhas no eixo principal.',
            child: TrCard(
              padding: EdgeInsets.all(ds.spacing.md),
              child: TrGridView(
                crossAxisCount: 3,
                crossAxisSpacing: ds.spacing.sm,
                mainAxisSpacing: ds.spacing.sm,
                reverse: true,
                itemCount: 6,
                itemBuilder: (context, index) => _VariantTile(
                  title: 'Item ${index + 1}',
                  subtitle: 'reverse',
                ),
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Resumo das configurações suportadas por TrGridView.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrGridLayout.rows (stretch / start / center / end)',
                  description: 'Linhas alinhadas pela altura do maior item, com controle de encaixe via TrGridRowFit.',
                ),
                VariantItem(
                  name: 'TrGridLayout.masonry',
                  description: 'Colunas estilo Pinterest onde cada tile mantém sua altura natural.',
                ),
                VariantItem(
                  name: 'Multi-Column Spanning (columnSpan)',
                  description: 'Permite banners full-width e cards em destaque ocupando múltiplas colunas.',
                ),
                VariantItem(
                  name: 'TrGridColumns (count / minExtent / maxExtent)',
                  description: 'Resolve automaticamente o número de colunas a partir do espaço real da grade.',
                ),
                VariantItem(
                  name: 'TrGridView.builder e TrSliverGridView',
                  description: 'Construção lazy sob demanda, paginação com onEndReached, header/footer e uso em CustomScrollView.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VariantTile extends StatelessWidget {
  const _VariantTile({
    required this.title,
    required this.subtitle,
    this.highlighted = false,
  });

  final String title;
  final String subtitle;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Container(
      padding: EdgeInsets.all(ds.spacing.sm),
      decoration: BoxDecoration(
        color: highlighted
            ? ds.colors.primaryContainer.withValues(alpha: 0.4)
            : ds.colors.background,
        borderRadius: ds.borderRadius.sm,
        border: Border.all(
          color: highlighted ? ds.colors.primary : ds.colors.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            title,
            style: ds.typography.labelLarge.copyWith(
              color: ds.colors.onSurface,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            subtitle,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
