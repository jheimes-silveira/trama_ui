import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Code documentation page for the TrCard component.
class CardCodePage extends StatelessWidget {
  const CardCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildImportSection(ds),
          SizedBox(height: ds.spacing.xl),
          _buildBasicUsage(ds),
          SizedBox(height: ds.spacing.xl),
          _buildWithTap(ds),
          SizedBox(height: ds.spacing.xl),
          _buildCustomPadding(ds),
          SizedBox(height: ds.spacing.xl),
          _buildProperties(ds),
          SizedBox(height: ds.spacing.xl),
          _buildFullExample(ds),
        ],
      ),
    );
  }

  Widget _buildImportSection(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Importação'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Importe o pacote trama_ui para usar o TrCard:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
import 'package:trama_ui/trama_ui.dart';
'''),
      ],
    );
  }

  Widget _buildBasicUsage(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Uso Básico'),
        SizedBox(height: ds.spacing.md),
        Text(
          'A forma mais simples de usar o TrCard:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
TrCard(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Título do Card',
        style: ds.typography.titleMedium,
      ),
      SizedBox(height: ds.spacing.xs),
      Text(
        'O conteúdo do card vai aqui...',
        style: ds.typography.bodyMedium,
      ),
    ],
  ),
)
'''),
        SizedBox(height: ds.spacing.md),
        Text(
          'Resultado:',
          style: ds.typography.bodyMedium.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: ds.spacing.sm),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Título do Card', style: ds.typography.titleMedium),
              SizedBox(height: ds.spacing.xs),
              Text(
                'O conteúdo do card vai aqui...',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWithTap(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Com Interação de Toque'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Adicione interatividade com o callback onTap:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
TrCard(
  onTap: () {
    // Navegar para detalhes
    Modular.to.pushNamed('/details');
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
          color: ds.colors.onPrimaryContainer,
        ),
      ),
      SizedBox(width: ds.spacing.md),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Card Interativo'),
            Text('Toque para navegar'),
          ],
        ),
      ),
      TrIcon(TrIcons.chevronRight),
    ],
  ),
)
'''),
      ],
    );
  }

  Widget _buildCustomPadding(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Padding Personalizado'),
        SizedBox(height: ds.spacing.md),
        Text('Sobrescreva o padding padrão:', style: ds.typography.bodyMedium),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
// Padding compacto
TrCard(
  padding: EdgeInsets.all(ds.spacing.sm),
  child: Text('Conteúdo compacto'),
)

// Padding amplo
TrCard(
  padding: EdgeInsets.all(ds.spacing.lg),
  child: Text('Conteúdo espaçoso'),
)

// Apenas padding horizontal
TrCard(
  padding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
  child: Text('Padding horizontal'),
)
'''),
      ],
    );
  }

  Widget _buildProperties(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Propriedades'),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPropertyRow(
                ds,
                'child',
                'Widget',
                'Obrigatório',
                'O conteúdo do card',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildPropertyRow(
                ds,
                'onTap',
                'VoidCallback?',
                'Opcional',
                'Callback acionado ao tocar no card',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildPropertyRow(
                ds,
                'padding',
                'EdgeInsetsGeometry?',
                'Opcional',
                'Espaçamento interno (padrão: EdgeInsets.all(ds.spacing.md))',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildPropertyRow(
                ds,
                'elevation',
                'double?',
                'Opcional',
                'Elevação personalizada (raramente utilizada)',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPropertyRow(
    TrTheme ds,
    String name,
    String type,
    String required,
    String description,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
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
              style: ds.typography.bodySmall.copyWith(
                fontFamily: 'monospace',
                color: ds.colors.onPrimaryContainer,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.sm),
          Text(
            type,
            style: ds.typography.bodySmall.copyWith(
              fontFamily: 'monospace',
              color: ds.colors.secondary,
            ),
          ),
          SizedBox(width: ds.spacing.sm),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.xs,
              vertical: 2,
            ),
            decoration: BoxDecoration(
              color: required == 'Obrigatório'
                  ? ds.colors.errorContainer
                  : ds.colors.surfaceContainerHighest,
              borderRadius: ds.borderRadius.xs,
            ),
            child: Text(
              required,
              style: ds.typography.labelSmall.copyWith(
                color: required == 'Obrigatório'
                    ? ds.colors.onErrorContainer
                    : ds.colors.onSurfaceVariant,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Expanded(
            child: Text(
              description,
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFullExample(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Exemplo Completo'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Um exemplo completo exibindo uma lista de cards:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
// Exemplo de lista de cards
class DocumentList extends StatelessWidget {
  final List<Document> documents;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return ListView.separated(
      padding: EdgeInsets.all(ds.spacing.md),
      itemCount: documents.length,
      separatorBuilder: (_, __) => SizedBox(height: ds.spacing.md),
      itemBuilder: (context, index) {
        final doc = documents[index];
        return TrCard(
          onTap: () => _openDocument(doc),
          child: Row(
            children: [
              TrIcon(
                TrIcons.fileText,
                size: 32,
                color: ds.colors.primary,
              ),
              SizedBox(width: ds.spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(doc.name, style: ds.typography.titleMedium),
                    Text(
                      doc.date,
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              _buildStatusBadge(ds, doc.status),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatusBadge(TrTheme ds, DocumentStatus status) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.sm,
        vertical: ds.spacing.xxs,
      ),
      decoration: BoxDecoration(
        color: status == DocumentStatus.approved
            ? ds.colors.successContainer
            : ds.colors.warningContainer,
        borderRadius: ds.borderRadius.xs,
      ),
      child: Text(
        status.label,
        style: ds.typography.labelSmall,
      ),
    );
  }
}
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
