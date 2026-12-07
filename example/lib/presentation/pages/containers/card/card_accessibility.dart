import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Accessibility documentation page for the TrCard component.
class CardAccessibilityPage extends StatelessWidget {
  const CardAccessibilityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildOverview(ds),
          SizedBox(height: ds.spacing.xl),
          _buildKeyboardNavigation(ds),
          SizedBox(height: ds.spacing.xl),
          _buildScreenReader(ds),
          SizedBox(height: ds.spacing.xl),
          _buildTouchTargets(ds),
          SizedBox(height: ds.spacing.xl),
          _buildColorContrast(ds),
          SizedBox(height: ds.spacing.xl),
          _buildChecklist(ds),
        ],
      ),
    );
  }

  Widget _buildOverview(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Visão Geral de Acessibilidade'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O TrCard foi desenvolvido pensando em acessibilidade. O componente utiliza InkWell, '
          'que fornece feedback tátil adequado e se integra aos recursos de acessibilidade '
          'da plataforma.',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Recursos Nativos de Acessibilidade',
                style: ds.typography.titleSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              _buildBulletPoint(ds, 'InkWell fornece feedback nativo de toque'),
              _buildBulletPoint(ds, 'Envolvimento semântico adequado dos widgets'),
              _buildBulletPoint(
                ds,
                'Suporte a rótulos semânticos personalizados',
              ),
              _buildBulletPoint(ds, 'Suporte à navegação por teclado'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildKeyboardNavigation(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Navegação por Teclado'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Quando um card é interativo (possui onTap), os usuários devem conseguir '
          'navegar até ele e ativá-lo usando o teclado:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildKeyRow(ds, 'Tab', 'Move o foco para o card'),
              Divider(color: ds.colors.outlineVariant),
              _buildKeyRow(
                ds,
                'Enter / Espaço',
                'Ativa o card (dispara onTap)',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildKeyRow(
                ds,
                'Setas',
                'Navega dentro do conteúdo do card caso existam elementos focáveis',
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Text(
          'Para cards interativos, garanta o envolvimento adequado com '
          'FocusableActionDetector ou Semantics:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
// Card interativo com acessibilidade adequada
TrCard(
  onTap: () => _onCardTap(),
  child: Semantics(
    button: true,
    label: 'Abrir detalhes do relatório trimestral',
    hint: 'Toque duas vezes para abrir',
    child: Row(
      children: [
        TrIcon(TrIcons.fileText),
        Expanded(child: Text('Relatório Trimestral')),
      ],
    ),
  ),
)
'''),
      ],
    );
  }

  Widget _buildKeyRow(TrTheme ds, String key, String action) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.sm,
              vertical: ds.spacing.xxs,
            ),
            decoration: BoxDecoration(
              color: ds.colors.surfaceContainerHighest,
              borderRadius: ds.borderRadius.xs,
              border: Border.all(color: ds.colors.outline),
            ),
            child: Text(
              key,
              style: ds.typography.bodySmall.copyWith(
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Expanded(child: Text(action, style: ds.typography.bodyMedium)),
        ],
      ),
    );
  }

  Widget _buildScreenReader(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Suporte a Leitores de Tela'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Use o widget Semantics para fornecer descrições significativas para leitores de tela:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        _buildCodeSnippet(ds, '''
// Card de documento com suporte a leitor de tela
TrCard(
  onTap: () => _openDocument(doc),
  child: Semantics(
    label: 'Documento: Relatório Anual 2024, '
           'Status: Aprovado, '
           'Criado em 15 de março de 2024',
    child: Row(
      children: [
        TrIcon(TrIcons.fileText),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Relatório Anual 2024'),
              Text('Aprovado'),
            ],
          ),
        ),
      ],
    ),
  ),
)

// Card de item de lista com contador
// Exemplo com objeto Category:
class Category {
  final String name;
  final int itemCount;
  Category(this.name, this.itemCount);
}

void example(Category category) {
  TrCard(
    onTap: () => _openCategory(category),
    child: Semantics(
      label: '\${category.name}, '
             '\${category.itemCount} itens, '
             'toque para visualizar',
      child: Row(
        children: [
          TrIcon(TrIcons.folder),
          Expanded(child: Text(category.name)),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: ds.colors.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text('\${category.itemCount}'),
          ),
        ],
      ),
    ),
  );
}
'''),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TrIcon(TrIcons.lightbulb, size: 20, color: ds.colors.primary),
              SizedBox(width: ds.spacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Boa Prática',
                      style: ds.typography.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: ds.spacing.xxs),
                    Text(
                      'Inclua todas as informações relevantes no rótulo semântico: '
                      'título, status, metadados e ação esperada.',
                      style: ds.typography.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTouchTargets(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Tamanho da Área de Toque'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Garanta que cards interativos atendam aos requisitos mínimos de área de toque:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: ds.colors.primaryContainer,
                      borderRadius: ds.borderRadius.sm,
                    ),
                    child: Center(
                      child: Text(
                        '48px',
                        style: ds.typography.labelMedium.copyWith(
                          color: ds.colors.onPrimaryContainer,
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
                          'Área de Toque Mínima',
                          style: ds.typography.titleSmall.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '48x48px conforme WCAG 2.1 Nível AA',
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
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Text(
          'O TrCard oferece automaticamente uma área de toque em toda a sua superfície. Para cards '
          'com múltiplos elementos interativos internos, garanta que cada elemento também '
          'atenda ao requisito de tamanho mínimo.',
          style: ds.typography.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildColorContrast(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Contraste de Cores'),
        SizedBox(height: ds.spacing.md),
        Text(
          'O TrCard utiliza cores do design system que atendem aos requisitos de contraste da WCAG. '
          'Ao personalizar o conteúdo do card, garanta o contraste do texto:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildContrastRow(
                ds,
                'Texto Comum',
                ds.colors.onSurface,
                ds.colors.surface,
                'Mínimo 4.5:1 (AA)',
                true,
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildContrastRow(
                ds,
                'Texto Grande',
                ds.colors.onSurface,
                ds.colors.surface,
                'Mínimo 3:1 (AA)',
                true,
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildContrastRow(
                ds,
                'Componentes de UI',
                ds.colors.onSurfaceVariant,
                ds.colors.surface,
                'Mínimo 3:1 (AA)',
                true,
              ),
            ],
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Text(
          'Ao adicionar elementos com cores personalizadas dentro de cards, verifique as taxas de contraste '
          'usando ferramentas como o WebAIM Contrast Checker.',
          style: ds.typography.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildContrastRow(
    TrTheme ds,
    String element,
    Color foreground,
    Color background,
    String requirement,
    bool passes,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(element, style: ds.typography.bodyMedium),
          ),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: foreground,
              borderRadius: ds.borderRadius.xs,
              border: Border.all(color: ds.colors.outline),
            ),
          ),
          SizedBox(width: ds.spacing.sm),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: background,
              borderRadius: ds.borderRadius.xs,
              border: Border.all(color: ds.colors.outline),
            ),
          ),
          SizedBox(width: ds.spacing.md),
          Expanded(
            child: Text(
              requirement,
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ),
          TrIcon(
            passes ? TrIcons.checkCircle : TrIcons.cancel,
            size: 20,
            color: passes ? ds.colors.success : ds.colors.error,
          ),
        ],
      ),
    );
  }

  Widget _buildChecklist(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(ds, 'Checklist de Acessibilidade'),
        SizedBox(height: ds.spacing.md),
        Text(
          'Use este checklist ao implementar cards:',
          style: ds.typography.bodyMedium,
        ),
        SizedBox(height: ds.spacing.md),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildChecklistItem(
                ds,
                'Adicionar rótulos semânticos descritivos a cards interativos',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildChecklistItem(
                ds,
                'Garantir que os callbacks onTap sejam acessíveis pelo teclado',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildChecklistItem(
                ds,
                'Verificar o contraste de cores de todos os textos',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildChecklistItem(
                ds,
                'Testar com leitores de tela (TalkBack, VoiceOver)',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildChecklistItem(
                ds,
                'Garantir que as áreas de toque atendam ao mínimo de 48x48px',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildChecklistItem(
                ds,
                'Evitar depender apenas da cor para transmitir informações',
              ),
              Divider(color: ds.colors.outlineVariant),
              _buildChecklistItem(
                ds,
                'Fornecer indicadores visuais de foco para navegação por teclado',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChecklistItem(TrTheme ds, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(TrIcons.check, size: 20, color: ds.colors.primary),
          SizedBox(width: ds.spacing.sm),
          Expanded(child: Text(text, style: ds.typography.bodyMedium)),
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
