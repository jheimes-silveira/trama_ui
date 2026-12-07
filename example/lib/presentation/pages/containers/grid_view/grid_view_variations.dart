import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Variations documentation page for the TrGridView component.
class GridViewVariationsPage extends StatelessWidget {
  const GridViewVariationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(ds),
          SizedBox(height: ds.spacing.xl),
          _buildColumnVariations(ds),
          SizedBox(height: ds.spacing.xl),
          _buildSpacingVariations(ds),
          SizedBox(height: ds.spacing.xl),
          _buildContentVariations(ds),
          SizedBox(height: ds.spacing.xl),
          _buildScrollVariations(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Variações',
          style: ds.typography.headlineMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'TrGridView oferece diversas opções de configuração para criar diferentes layouts de grade '
          'e efeitos visuais adequados a cada caso de uso.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildColumnVariations(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Configurações de Colunas'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Ajuste o número de colunas usando o parâmetro crossAxisCount.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.lg),

        // 2 Columns
        _buildVariationExample(
          ds,
          'crossAxisCount: 2 (Padrão)',
          'Duas colunas são ideais para cards de conteúdo em telas móveis.',
          TrGridView(
            itemCount: 4,
            crossAxisCount: 2,
            crossAxisSpacing: ds.spacing.sm,
            mainAxisSpacing: ds.spacing.sm,
            itemBuilder: (context, index) =>
                _ColorTile(index: index, label: 'Item ${index + 1}'),
          ),
        ),
        SizedBox(height: ds.spacing.lg),

        // 3 Columns
        _buildVariationExample(
          ds,
          'crossAxisCount: 3',
          'Três colunas funcionam bem para itens compactos ou miniaturas.',
          TrGridView(
            itemCount: 6,
            crossAxisCount: 3,
            crossAxisSpacing: ds.spacing.sm,
            mainAxisSpacing: ds.spacing.sm,
            itemBuilder: (context, index) =>
                _ColorTile(index: index, label: '${index + 1}', compact: true),
          ),
        ),
        SizedBox(height: ds.spacing.lg),

        // 4 Columns
        _buildVariationExample(
          ds,
          'crossAxisCount: 4',
          'Quatro colunas são adequadas para widgets pequenos ou ícones.',
          TrGridView(
            itemCount: 8,
            crossAxisCount: 4,
            crossAxisSpacing: ds.spacing.sm,
            mainAxisSpacing: ds.spacing.sm,
            itemBuilder: (context, index) => _IconTile(index: index),
          ),
        ),
      ],
    );
  }

  Widget _buildSpacingVariations(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Variações de Espaçamento'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Controle o espaçamento entre os itens da grade com crossAxisSpacing e mainAxisSpacing.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.lg),

        // No spacing
        _buildVariationExample(
          ds,
          'Sem Espaçamento',
          'Os itens ficam agrupados sem espaços entre si.',
          TrGridView(
            itemCount: 4,
            crossAxisCount: 2,
            itemBuilder: (context, index) =>
                _ColorTile(index: index, label: '${index + 1}'),
          ),
        ),
        SizedBox(height: ds.spacing.lg),

        // Small spacing
        _buildVariationExample(
          ds,
          'Espaçamento Pequeno (ds.spacing.sm)',
          'Intervalos mínimos para um layout limpo e compacto.',
          TrGridView(
            itemCount: 4,
            crossAxisCount: 2,
            crossAxisSpacing: ds.spacing.sm,
            mainAxisSpacing: ds.spacing.sm,
            itemBuilder: (context, index) =>
                _ColorTile(index: index, label: '${index + 1}'),
          ),
        ),
        SizedBox(height: ds.spacing.lg),

        // Large spacing
        _buildVariationExample(
          ds,
          'Espaçamento Grande (ds.spacing.lg)',
          'Intervalos generosos para um layout amplo e arejado.',
          TrGridView(
            itemCount: 4,
            crossAxisCount: 2,
            crossAxisSpacing: ds.spacing.lg,
            mainAxisSpacing: ds.spacing.lg,
            padding: EdgeInsets.all(ds.spacing.md),
            itemBuilder: (context, index) =>
                _ColorTile(index: index, label: '${index + 1}'),
          ),
        ),
      ],
    );
  }

  Widget _buildContentVariations(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Variações de Conteúdo'),
        SizedBox(height: ds.spacing.md),
        Text(
          'TrGridView pode exibir diversos tipos de conteúdo, incluindo imagens, ícones e textos.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.lg),

        // Product Cards
        _buildVariationExample(
          ds,
          'Cards de Produto',
          'Exemplo prático com cards de produto contendo imagem, título, preço e ação.',
          TrGridView(
            itemCount: 2,
            crossAxisCount: 2,
            crossAxisSpacing: ds.spacing.md,
            mainAxisSpacing: ds.spacing.md,
            padding: EdgeInsets.all(ds.spacing.sm),
            itemBuilder: (context, index) => _ProductCard(index: index),
          ),
        ),
        SizedBox(height: ds.spacing.lg),

        // Icon Grid
        _buildVariationExample(
          ds,
          'Grade de Ícones',
          'Ideal para grades de recursos ou interfaces de seleção de ferramentas.',
          TrGridView(
            itemCount: 6,
            crossAxisCount: 3,
            crossAxisSpacing: ds.spacing.md,
            mainAxisSpacing: ds.spacing.md,
            itemBuilder: (context, index) => _FeatureTile(index: index),
          ),
        ),
      ],
    );
  }

  Widget _buildScrollVariations(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Comportamento de Rolagem'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Controle como a grade lida com a rolagem por meio do parâmetro physics.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.lg),

        TrLayoutGrid(
          minColumnWidth: 280,
          children: [
            TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TrIcon(TrIcons.key, size: 20, color: ds.colors.primary),
                      SizedBox(width: ds.spacing.sm),
                      Text(
                        'NeverScrollableScrollPhysics',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  Text(
                    'Comportamento padrão. A grade não rola de forma independente e depende do '
                    'contêiner rolável pai. Use quando o componente estiver inserido em um pai rolável.',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TrIcon(
                        TrIcons.arrowsOutCardinal,
                        size: 20,
                        color: ds.colors.primary,
                      ),
                      SizedBox(width: ds.spacing.sm),
                      Text(
                        'AlwaysScrollableScrollPhysics',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  Text(
                    'Habilita a rolagem independente. Use quando a grade precisar de rolagem própria '
                    'fora de um contêiner pai rolável.',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionTitle(TrTheme ds, String title) {
    return Text(
      title,
      style: ds.typography.titleLarge.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildVariationExample(
    TrTheme ds,
    String title,
    String description,
    Widget grid,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: ds.typography.titleMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          description,
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.md),
        SizedBox(
          height: 200,
          child: Container(
            decoration: BoxDecoration(
              color: ds.colors.surfaceContainerHighest,
              borderRadius: ds.borderRadius.md,
            ),
            child: ClipRRect(borderRadius: ds.borderRadius.md, child: grid),
          ),
        ),
      ],
    );
  }
}

// Helper widgets for demonstrating variations

class _ColorTile extends StatelessWidget {
  const _ColorTile({
    required this.index,
    required this.label,
    this.compact = false,
  });

  final int index;
  final String label;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final colors = [
      ds.colors.primaryContainer,
      ds.colors.secondaryContainer,
      ds.colors.tertiaryContainer,
      ds.colors.surfaceContainerHighest,
    ];

    return Container(
      decoration: BoxDecoration(
        color: colors[index % colors.length],
        borderRadius: ds.borderRadius.sm,
      ),
      child: Center(
        child: Text(
          label,
          style: compact
              ? ds.typography.titleSmall.copyWith(fontWeight: FontWeight.bold)
              : ds.typography.bodyMedium,
        ),
      ),
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final icons = [
      TrIcons.home,
      TrIcons.search,
      TrIcons.gear,
      TrIcons.person,
      TrIcons.favorite,
      TrIcons.notifications,
    ];

    return Container(
      decoration: BoxDecoration(
        color: ds.colors.primaryContainer,
        borderRadius: ds.borderRadius.md,
      ),
      child: Center(child: TrIcon(icons[index % icons.length], size: 28)),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final products = [
      ('Notebook Pro', 'R\$ 4.299,00'),
      ('Fone Wireless', 'R\$ 299,00'),
    ];
    final (name, price) = products[index % products.length];

    return Container(
      padding: EdgeInsets.all(ds.spacing.sm),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.md,
        border: Border.all(color: ds.colors.outline.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 60,
            width: double.infinity,
            decoration: BoxDecoration(
              color: ds.colors.primaryContainer,
              borderRadius: ds.borderRadius.sm,
            ),
            child: Center(
              child: TrIcon(TrIcons.parcel, size: 28, color: ds.colors.primary),
            ),
          ),
          SizedBox(height: ds.spacing.xs),
          Text(
            name,
            style: ds.typography.labelMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            price,
            style: ds.typography.labelSmall.copyWith(
              color: ds.colors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final features = [
      (TrIcons.uploadSimple, 'Nuvem'),
      (TrIcons.buildings, 'Segurança'),
      (TrIcons.chartBar, 'Análises'),
      (TrIcons.users, 'Equipe'),
      (TrIcons.gear, 'Configurações'),
      (TrIcons.chat, 'Suporte'),
    ];
    final (icon, label) = features[index % features.length];

    return Container(
      padding: EdgeInsets.all(ds.spacing.sm),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.md,
        border: Border.all(color: ds.colors.outline.withValues(alpha: 0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TrIcon(icon, size: 28, color: ds.colors.primary),
          SizedBox(height: ds.spacing.xxs),
          Text(
            label,
            style: ds.typography.labelSmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
