import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Variations documentation page for the TrCard component.
class CardVariationsPage extends StatefulWidget {
  const CardVariationsPage({super.key});

  @override
  State<CardVariationsPage> createState() => _CardVariationsPageState();
}

class _CardVariationsPageState extends State<CardVariationsPage> {
  int _tappedCount = 0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBasicCard(ds),
          SizedBox(height: ds.spacing.xl),
          _buildInteractiveCard(ds),
          SizedBox(height: ds.spacing.xl),
          _buildDocumentCard(ds),
          SizedBox(height: ds.spacing.xl),
          _buildEventCard(ds),
          SizedBox(height: ds.spacing.xl),
          _buildStatCard(ds),
          SizedBox(height: ds.spacing.xl),
          _buildCustomPaddingCard(ds),
        ],
      ),
    );
  }

  Widget _buildBasicCard(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Card Básico'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Um card simples com espaçamento interno e estilização padrão.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Título do Card', style: ds.typography.titleMedium),
              SizedBox(height: ds.spacing.xs),
              Text(
                'Este é um componente de card básico com estilização padrão. Ele inclui borda e sombra sutis para separação visual.',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
TrCard(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Título do Card'),
      Text('Descrição do conteúdo do card...'),
    ],
  ),
)
'''),
      ],
    );
  }

  Widget _buildInteractiveCard(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Card Interativo'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Cards podem responder a toques do usuário por meio do callback onTap. Toda a superfície do card é clicável.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          onTap: () {
            setState(() => _tappedCount++);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Card tocado! ($_tappedCount ${_tappedCount == 1 ? 'vez' : 'vezes'})',
                ),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(borderRadius: ds.borderRadius.sm),
              ),
            );
          },
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: ds.colors.primaryContainer,
                  borderRadius: ds.borderRadius.md,
                ),
                child: TrIcon(
                  TrIcons.star,
                  size: 24,
                  color: ds.colors.onPrimaryContainer,
                ),
              ),
              SizedBox(width: ds.spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Card Interativo', style: ds.typography.titleMedium),
                    SizedBox(height: ds.spacing.xxs),
                    Text(
                      'Toque em qualquer lugar deste card',
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              TrIcon(
                TrIcons.chevronRight,
                size: 24,
                color: ds.colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
TrCard(
  onTap: () {
    // Trata o toque
  },
  child: Row(
    children: [
      Icon(Icons.star),
      Expanded(
        child: Column(
          children: [
            Text('Card Interativo'),
            Text('Toque em qualquer lugar'),
          ],
        ),
      ),
      Icon(Icons.chevron_right),
    ],
  ),
)
'''),
      ],
    );
  }

  Widget _buildDocumentCard(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Card de Documento'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Use este padrão para exibir informações de documentos com indicadores de status.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Row(
            children: [
              TrIcon(TrIcons.fileText, size: 32, color: ds.colors.primary),
              SizedBox(width: ds.spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Card de Documento', style: ds.typography.titleMedium),
                    SizedBox(height: ds.spacing.xxs),
                    Text(
                      'lucrativa_2024.pdf',
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ds.spacing.sm,
                  vertical: ds.spacing.xxs,
                ),
                decoration: BoxDecoration(
                  color: ds.colors.successContainer,
                  borderRadius: ds.borderRadius.xs,
                ),
                child: Text(
                  'Aprovado',
                  style: ds.typography.labelSmall.copyWith(
                    color: ds.colors.onSuccessContainer,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
TrCard(
  child: Row(
    children: [
      TrIcon(TrIcons.fileText, size: 32),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Card de Documento'),
            Text('documento.pdf'),
          ],
        ),
      ),
      Container(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: ds.colors.successContainer,
          borderRadius: ds.borderRadius.xs,
        ),
        child: Text('Aprovado'),
      ),
    ],
  ),
)
'''),
      ],
    );
  }

  Widget _buildEventCard(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Card de Evento'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Use este padrão para exibir informações de eventos ou compromissos.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  TrIcon(TrIcons.calendar, size: 20, color: ds.colors.primary),
                  SizedBox(width: ds.spacing.sm),
                  Text('Detalhes do Evento', style: ds.typography.titleSmall),
                ],
              ),
              SizedBox(height: ds.spacing.sm),
              Text(
                'Reunião de planejamento para o próximo trimestre. Participantes: equipe de contabilidade.',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: ds.spacing.md),
              Row(
                children: [
                  TrIcon(
                    TrIcons.schedule,
                    size: 16,
                    color: ds.colors.onSurfaceVariant,
                  ),
                  SizedBox(width: ds.spacing.xxs),
                  Text(
                    '14:00 - 15:30',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                  SizedBox(width: ds.spacing.lg),
                  TrIcon(
                    TrIcons.locationOn,
                    size: 16,
                    color: ds.colors.onSurfaceVariant,
                  ),
                  SizedBox(width: ds.spacing.xxs),
                  Text(
                    'Sala de Reuniões A',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
TrCard(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          TrIcon(TrIcons.calendar),
          SizedBox(width: 8),
          Text('Detalhes do Evento'),
        ],
      ),
      SizedBox(height: 8),
      Text('Descrição do evento...'),
      SizedBox(height: 16),
      Row(
        children: [
          TrIcon(TrIcons.schedule),
          Text('14:00 - 15:30'),
          SizedBox(width: 16),
          TrIcon(TrIcons.locationOn),
          Text('Sala de Reuniões A'),
        ],
      ),
    ],
  ),
)
'''),
      ],
    );
  }

  Widget _buildStatCard(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Card de Estatísticas'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Use este padrão para exibir métricas e estatísticas principais.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          padding: EdgeInsets.all(ds.spacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: ds.colors.secondaryContainer,
                      borderRadius: ds.borderRadius.full,
                    ),
                    child: Center(
                      child: Text(
                        'R\$',
                        style: ds.typography.titleSmall.copyWith(
                          color: ds.colors.onSecondaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: ds.spacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Receita Mensal',
                          style: ds.typography.bodyMedium,
                        ),
                        Text(
                          'Maio de 2024',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ds.spacing.md),
              Text(
                'R\$ 125.450,00',
                style: ds.typography.headlineMedium.copyWith(
                  fontWeight: FontWeight.bold,
                  color: ds.colors.primary,
                ),
              ),
              SizedBox(height: ds.spacing.xs),
              Row(
                children: [
                  TrIcon(TrIcons.chartBar, size: 16, color: ds.colors.success),
                  SizedBox(width: ds.spacing.xxs),
                  Text(
                    '+12,5% em relação ao mês anterior',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.success,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
TrCard(
  padding: EdgeInsets.all(ds.spacing.lg),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: ds.colors.secondaryContainer,
              borderRadius: ds.borderRadius.full,
            ),
            child: Center(child: Text('R\$')),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Receita Mensal'),
                Text('Maio de 2024'),
              ],
            ),
          ),
        ],
      ),
      SizedBox(height: 16),
      Text('R\$ 125.450,00', style: headlineMedium),
      Row(
        children: [
          Icon(Icons.bar_chart),
          Text('+12,5% em relação ao mês anterior'),
        ],
      ),
    ],
  ),
)
'''),
      ],
    );
  }

  Widget _buildCustomPaddingCard(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Padding Personalizado'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Você pode personalizar o espaçamento interno (padding) do conteúdo do card.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          padding: EdgeInsets.all(ds.spacing.lg),
          child: Text(
            'Card com padding personalizado (ds.spacing.lg em todos os lados). '
            'O padding controla o espaço entre a borda do card e seu conteúdo.',
            style: ds.typography.bodyMedium,
          ),
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
// Todos os lados
TrCard(
  padding: EdgeInsets.all(ds.spacing.lg),
  child: Text('Conteúdo'),
)

// Apenas horizontal
TrCard(
  padding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
  child: Text('Conteúdo'),
)

// Lados específicos
TrCard(
  padding: EdgeInsets.only(
    left: ds.spacing.lg,
    right: ds.spacing.md,
    top: ds.spacing.sm,
    bottom: ds.spacing.sm,
  ),
  child: Text('Conteúdo'),
)
'''),
      ],
    );
  }

  Widget _buildSectionTitle(TrTheme ds, String title) {
    return Text(
      title,
      style: ds.typography.titleLarge.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildCodeSnippet(TrTheme ds, String code) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: SelectableText(
        code.trim(),
        style: ds.typography.bodySmall.copyWith(
          fontFamily: 'monospace',
          color: ds.colors.onSurfaceVariant,
        ),
      ),
    );
  }
}
