import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/app_router.dart';
import 'package:trama_ui_example/presentation/pages/introduction/introduction_widgets.dart';
import 'package:trama_ui_example/presentation/widgets/documentation_widgets.dart';
import 'package:trama_ui_example/theme/catalog_theme_preset.dart';

class TokensPage extends StatelessWidget {
  const TokensPage({
    super.key,
    this.selectedTheme,
    this.onThemeSelected,
    this.onThemeModeChanged,
  });

  final CatalogThemeId? selectedTheme;
  final void Function(CatalogThemeId)? onThemeSelected;
  final VoidCallback? onThemeModeChanged;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Tokens de Design',
      description:
          'Tokens são valores atômicos que definem a identidade visual do design system. '
          'Eles garantem consistência entre plataformas e permitem alterar a aparência global '
          'apenas trocando o tema, sem modificar componentes.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildConceptSection(ds),
          SizedBox(height: ds.spacing.xl),
          _buildLiveComparison(ds),
          if (onThemeSelected != null) ...[
            SizedBox(height: ds.spacing.xl),
            _buildThemeShortcuts(ds),
          ],
          SizedBox(height: ds.spacing.xl),
          _buildFundamentosCards(ds),
          SizedBox(height: ds.spacing.xl),
          const NextStepCard(
            title: 'Princípios',
            nextRoute: '/${AppRoutes.principles}',
          ),
        ],
      ),
    );
  }

  Widget _buildConceptSection(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Conceito: Token Estático vs Token Semântico',
          style: ds.typography.titleMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Text(
          'Tokens estáticos (ex.: TrTokens.spaceMd) são valores fixos que não reagem à troca de tema. '
          'Tokens semânticos (ex.: TrTheme.of(context).colors.primary) são reativos: '
          'adaptam-se automaticamente ao tema claro/escuro e a presets globais.',
          style: ds.typography.bodyMedium.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.lg),
        const IntroCodeBlock(
          label: 'Dart',
          code: '''// Token estático (não reage a tema)
TrTokens.spaceMd  // sempre 16.0
TrTokens.radiusMd // sempre 8.0

// Token semântico (reativo ao tema)
TrTheme.of(context).spacing.md      // adapta ao preset
TrTheme.of(context).colors.primary  // adapta claro/escuro
TrTheme.of(context).borderRadius.md // adapta ao preset''',
        ),
      ],
    );
  }

  Widget _buildLiveComparison(TrTheme ds) {
    return ComponentSection(
      title: 'Comparativo Vivo',
      description:
          'Dois blocos idênticos lado a lado. O da esquerda usa valores fixos (hardcoded) — '
          'não lê TrTheme.of(context). O da direita usa tokens semânticos. '
          'Alterne o tema e observe o bloco da esquerda quebrar.',
      child: TrLayoutGrid(
        minColumnWidth: 280,
        children: [_HardcodedBlock(), _SemanticBlock()],
      ),
    );
  }

  Widget _buildThemeShortcuts(TrTheme ds) {
    return ComponentSection(
      title: 'Atalhos de Tema Global',
      description:
          'Temas de demonstração do catálogo. Cada atalho troca o tema global da aplicação '
          'e atualiza o comparativo vivo acima.',
      child: Wrap(
        spacing: ds.spacing.sm,
        runSpacing: ds.spacing.sm,
        children: [
          Text(
            'alterne o tema e observe o bloco da esquerda quebrar',
            style: ds.typography.labelLarge.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          for (final preset in catalogThemePresets)
            _ThemeShortcutChip(
              preset: preset,
              isSelected: selectedTheme == preset.id,
              onTap: () => onThemeSelected!(preset.id),
            ),
        ],
      ),
    );
  }

  Widget _buildFundamentosCards(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Fundamentos',
          style: ds.typography.titleMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.md),
        Text(
          'Navegue para as páginas de referência detalhada de cada fundamento.',
          style: ds.typography.bodyMedium.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.lg),
        TrLayoutGrid(
          minColumnWidth: 200,
          children: [
            IntroNavCard(
              icon: TrIcons.palette,
              title: 'Cores',
              description:
                  'Tokens de cor para superfícies, estados e hierarquia',
              route: '/${AppRoutes.colors}',
            ),
            IntroNavCard(
              icon: TrIcons.typography,
              title: 'Tipografia',
              description: 'Escalas de texto, pesos e line-height',
              route: '/${AppRoutes.typography}',
            ),
            IntroNavCard(
              icon: TrIcons.ruler,
              title: 'Espaçamento',
              description: 'Sistema de espaçamento consistente',
              route: '/${AppRoutes.spacing}',
            ),
            IntroNavCard(
              icon: TrIcons.square,
              title: 'Bordas',
              description: 'Raio de borda e larguras',
              route: '/${AppRoutes.borderRadius}',
            ),
            IntroNavCard(
              icon: TrIcons.shadow,
              title: 'Sombras',
              description: 'Elevação e profundidade visual',
              route: '/${AppRoutes.shadows}',
            ),
          ],
        ),
      ],
    );
  }
}

/// Bloco didático com valores fixos (hardcoded) — **não** lê TrTheme.of(context).
/// Esta é a única exceção autorizada à regra "zero cor hardcoded" no projeto.
class _HardcodedBlock extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const Color hardcodedBackground = Color(0xFFFFFFFF);
    const Color hardcodedText = Color(0xFF000000);
    const Color hardcodedPrimary = Color(0xFF1976D2);
    const Color hardcodedOnPrimary = Color(0xFFFFFFFF);
    const double hardcodedRadius = 8.0;
    const double hardcodedSpacing = 16.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Valor fixo (hardcoded)',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: hardcodedText,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(hardcodedSpacing),
          decoration: BoxDecoration(
            color: hardcodedBackground,
            borderRadius: BorderRadius.circular(hardcodedRadius),
            border: Border.all(color: hardcodedPrimary, width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Título do Card',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: hardcodedText,
                ),
              ),
              SizedBox(height: hardcodedSpacing / 2),
              Text(
                'Descrição do card com texto fixo.',
                style: const TextStyle(fontSize: 14, color: hardcodedText),
              ),
              SizedBox(height: hardcodedSpacing),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: hardcodedPrimary,
                    foregroundColor: hardcodedOnPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(hardcodedRadius),
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: hardcodedSpacing / 2,
                    ),
                  ),
                  onPressed: () {},
                  child: const Text('Botão Primário'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Bloco que usa tokens semânticos do TrTheme — reage a tema claro/escuro e presets.
class _SemanticBlock extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Token semântico',
          style: ds.typography.titleMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ds.spacing.xs),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.surface,
            borderRadius: ds.borderRadius.md,
            border: Border.all(color: ds.colors.primary, width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Título do Card',
                style: ds.typography.titleMedium.copyWith(
                  fontWeight: FontWeight.bold,
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.xs),
              Text(
                'Descrição do card com tokens semânticos.',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: ds.spacing.md),
              SizedBox(
                width: double.infinity,
                child: TrButton(label: 'Botão Primário', onPressed: () {}),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ThemeShortcutChip extends StatelessWidget {
  const _ThemeShortcutChip({
    required this.preset,
    required this.isSelected,
    required this.onTap,
  });

  final CatalogThemePreset preset;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: ds.borderRadius.md,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.md,
          vertical: ds.spacing.sm,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? ds.colors.primaryContainer
              : ds.colors.surfaceContainerHighest,
          borderRadius: ds.borderRadius.md,
          border: Border.all(
            color: isSelected
                ? ds.colors.primary
                : ds.colors.outlineVariant.withValues(alpha: 0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: preset.previewColors[0],
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            SizedBox(width: ds.spacing.xs),
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: preset.previewColors[1],
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            SizedBox(width: ds.spacing.xs),
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: preset.previewColors[2],
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            SizedBox(width: ds.spacing.sm),
            Text(
              preset.name,
              style: ds.typography.labelLarge.copyWith(
                color: isSelected
                    ? ds.colors.onPrimaryContainer
                    : ds.colors.onSurface,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
