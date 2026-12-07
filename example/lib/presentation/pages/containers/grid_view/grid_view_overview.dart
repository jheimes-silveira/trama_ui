import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Overview documentation page for the TrGridView component.
class GridViewOverviewPage extends StatelessWidget {
  const GridViewOverviewPage({super.key});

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
          _buildDefinition(ds),
          SizedBox(height: ds.spacing.xl),
          _buildAnatomy(ds),
          SizedBox(height: ds.spacing.xl),
          _buildWhenToUse(ds),
          SizedBox(height: ds.spacing.xl),
          _buildBestPractices(ds),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'TrGridView',
          style: ds.typography.headlineMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: ds.spacing.md,
            vertical: ds.spacing.xs,
          ),
          decoration: BoxDecoration(
            color: ds.colors.primaryContainer,
            borderRadius: ds.borderRadius.sm,
          ),
          child: Text(
            'Layout • Animação',
            style: ds.typography.labelMedium.copyWith(
              color: ds.colors.onPrimaryContainer,
            ),
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Text(
          'TrGridView é um componente de grade responsiva com animações escalonadas de revelação. '
          'Ele utiliza um layout de grade alinhada com número de colunas e espaçamentos configuráveis, '
          'oferecendo uma animação de entrada elegante para os itens da grade.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildDefinition(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Definição'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Uma grade (grid view) é um componente de layout que organiza itens em linhas e colunas. '
          'O TrGridView oferece uma animação escalonada de revelação em que os itens entram em sequência, '
          'criando uma experiência visual refinada.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Principais Características',
                style: ds.typography.titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              _buildBulletPoint(
                ds,
                'Layout de grade alinhada com colunas configuráveis',
              ),
              _buildBulletPoint(
                ds,
                'Animação escalonada de revelação para os itens',
              ),
              _buildBulletPoint(
                ds,
                'Espaçamento personalizável nos eixos transversal e principal',
              ),
              _buildBulletPoint(
                ds,
                'Controle integrado de comportamento de rolagem',
              ),
              _buildBulletPoint(ds, 'Responsivo a diferentes tamanhos de tela'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAnatomy(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Anatomia'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O componente TrGridView é composto pelas seguintes partes:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAnatomyPart(
                ds,
                '1. ConstrainedBox',
                'Define as restrições de altura para o contêiner da grade.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '2. AlignedGridView.count',
                'Implementação base da grade com colunas e espaçamentos configuráveis.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '3. AnimationController',
                'Controla a temporização da animação escalonada de revelação com base na quantidade de itens.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '4. _DSGridStaggeredItem',
                'Wrapper que aplica animações de opacidade, translação e escala a cada item.',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAnatomyPart(TrTheme ds, String title, String description) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: ds.typography.titleSmall.copyWith(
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
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhenToUse(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Quando Usar'),
        SizedBox(height: ds.spacing.md),
        TrLayoutGrid(
          minColumnWidth: 250,
          children: [
            TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TrIcon(TrIcons.checkCircle, color: ds.colors.success),
                      SizedBox(width: ds.spacing.sm),
                      Text(
                        'Use Quando',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  _buildBulletPoint(
                    ds,
                    'Exibir catálogos de produtos ou coleções',
                  ),
                  _buildBulletPoint(ds, 'Criar galerias de imagens'),
                  _buildBulletPoint(ds, 'Apresentar widgets de dashboard'),
                  _buildBulletPoint(ds, 'Construir layouts baseados em cards'),
                ],
              ),
            ),
            TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TrIcon(TrIcons.cancel, color: ds.colors.error),
                      SizedBox(width: ds.spacing.sm),
                      Text(
                        'Evite Quando',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  _buildBulletPoint(
                    ds,
                    'Grandes volumes de dados (prefira paginação)',
                  ),
                  _buildBulletPoint(
                    ds,
                    'Layouts complexos do tipo mestre-detalhe',
                  ),
                  _buildBulletPoint(ds, 'Edição inline dentro das células'),
                  _buildBulletPoint(ds, 'Necessidade de linhas com altura fixa'),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBestPractices(TrTheme ds) {
    final practices = [
      _buildBestPracticeCard(
        ds,
        'Duração da Animação',
        'A duração da animação escala conforme a quantidade de itens. Em grades muito extensas, considere carregar menos itens inicialmente.',
      ),
      _buildBestPracticeCard(
        ds,
        'Consistência de Espaçamento',
        'Use os tokens de espaçamento do design system (ds.spacing) para manter intervalos consistentes entre os itens.',
      ),
      _buildBestPracticeCard(
        ds,
        'Colunas Responsivas',
        'Ajuste crossAxisCount conforme a largura da tela usando LayoutBuilder para obter layouts ideais.',
      ),
      _buildBestPracticeCard(
        ds,
        'Estado Vazio',
        'Trate o cenário de estado vazio para evitar exibir uma grade animando sem nenhum item.',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Boas Práticas'),
        SizedBox(height: ds.spacing.md),
        TrLayoutGrid(minColumnWidth: 250, children: practices),
      ],
    );
  }

  Widget _buildBestPracticeCard(TrTheme ds, String title, String description) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: ds.typography.titleSmall.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ds.spacing.xs),
          Text(
            description,
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(TrTheme ds, String title) {
    return Text(
      title,
      style: ds.typography.titleLarge.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildBulletPoint(TrTheme ds, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.xxs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(text, style: ds.typography.bodyMedium)),
        ],
      ),
    );
  }
}
