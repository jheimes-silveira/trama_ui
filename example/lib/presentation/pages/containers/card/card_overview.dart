import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Overview documentation page for the TrCard component.
class CardOverviewPage extends StatelessWidget {
  const CardOverviewPage({super.key});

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
          'TrCard',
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
            'Contêiner',
            style: ds.typography.labelMedium.copyWith(
              color: ds.colors.onPrimaryContainer,
            ),
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Text(
          'O TrCard é um componente contêiner versátil que exibe conteúdo em uma superfície elevada '
          'com borda. Ele oferece suporte a interações de toque e espaçamento interno personalizável, '
          'sendo ideal para exibir conteúdo agrupado, itens de lista e elementos interativos.',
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
          'Um card é uma superfície de material que serve como ponto de entrada para informações '
          'mais detalhadas. Cards exibem conteúdo composto por diferentes elementos, cujo tamanho ou '
          'ações suportadas podem variar.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Características Principais',
                style: ds.typography.titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              _buildBulletPoint(ds, 'Superfície elevada com sombra sutil'),
              _buildBulletPoint(ds, 'Contêiner com borda e cantos arredondados'),
              _buildBulletPoint(
                ds,
                'Suporte a interações de toque via callback onTap',
              ),
              _buildBulletPoint(
                ds,
                'Espaçamento interno (padding) personalizável',
              ),
              _buildBulletPoint(ds, 'Controle opcional de elevação'),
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
          'O componente TrCard é composto pelas seguintes partes, que trabalham juntas '
          'para criar um contêiner visualmente distinto.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildAnatomyPart(
                ds,
                '1. Container',
                'O invólucro externo que fornece a superfície elevada com sombra e borda.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '2. ClipRRect',
                'Recorta o conteúdo para acompanhar os cantos arredondados.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '3. Material + InkWell',
                'Fornece o efeito ripple nas interações de toque.',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '4. Padding',
                'Espaçamento interno ao redor do conteúdo (padrão: ds.spacing.md).',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildAnatomyPart(
                ds,
                '5. Conteúdo Filho (child)',
                'O conteúdo propriamente dito exibido dentro do card.',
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
                    'Exibir conteúdo agrupado ou relacionado',
                  ),
                  _buildBulletPoint(ds, 'Criar itens de lista interativos'),
                  _buildBulletPoint(ds, 'Mostrar resumos de documentos'),
                  _buildBulletPoint(
                    ds,
                    'Apresentar informações orientadas a ações',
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
                    'Exibição simples de texto não interativo',
                  ),
                  _buildBulletPoint(
                    ds,
                    'Criação de layouts complexos (use contêineres)',
                  ),
                  _buildBulletPoint(ds, 'Exibição de grandes tabelas de dados'),
                  _buildBulletPoint(ds, 'Elementos puramente decorativos'),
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
        'Hierarquia de Conteúdo',
        'Use cards para agrupar conteúdo relacionado. Mantenha o conteúdo focado em um único tópico ou ação.',
      ),
      _buildBestPracticeCard(
        ds,
        'Espaçamento Consistente',
        'Use os tokens de espaçamento do design system para manter um padding consistente em todos os cards.',
      ),
      _buildBestPracticeCard(
        ds,
        'Feedback Interativo',
        'Forneça sempre feedback visual quando um card for clicável. Use estados de hover na web e efeitos ripple no mobile.',
      ),
      _buildBestPracticeCard(
        ds,
        'Uso de Elevação',
        'Use a elevação com moderação. Elevações maiores devem indicar maior importância ou interatividade.',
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
          Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(text, style: ds.typography.bodyMedium)),
        ],
      ),
    );
  }
}
