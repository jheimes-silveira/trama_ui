import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/app_router.dart';
import 'package:trama_ui_example/presentation/pages/introduction/introduction_widgets.dart';
import 'package:trama_ui_example/presentation/widgets/documentation_widgets.dart';
import 'package:trama_ui_example/theme/catalog_theme_preset.dart';
import 'package:url_launcher/url_launcher.dart';

/// Página inicial de boas-vindas do catálogo: proposta de valor do Design
/// System, dupla porta de entrada (codar vs. avaliar), mini-cenário vivo
/// reativo ao tema global, atalhos de tema, cards de cenários e rodapé
/// sequencial para a trilha de introdução.
class HomePage extends StatelessWidget {
  /// Cria uma [HomePage].
  ///
  /// Os parâmetros de tema são opcionais: quando [onThemeSelected] é nulo, a
  /// seção de atalhos de tema é omitida integralmente (compatível com
  /// `const HomePage()` usado pelo menu, pelo `errorPageBuilder` e por testes).
  const HomePage({
    super.key,
    this.selectedTheme,
    this.onThemeSelected,
    this.onThemeModeChanged,
  });

  /// Tema atualmente selecionado no catálogo, destacado no atalho ativo.
  final CatalogThemeId? selectedTheme;

  /// Callback de troca do tema global; quando nulo, os atalhos são omitidos.
  final ValueChanged<CatalogThemeId>? onThemeSelected;

  /// Callback de alternância claro/escuro injetado pelo shell do catálogo.
  final VoidCallback? onThemeModeChanged;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final onThemeSelected = this.onThemeSelected;

    return Material(
      color: ds.colors.background,
      child: DocumentationPage(
        title: 'Bem-vindo ao Trama UI',
        description:
            'Design system Flutter completo para construir produtos consistentes, '
            'acessíveis e com identidade própria — temas ao vivo e tokens '
            'semânticos sem código extra.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildPubDevLink(context, ds),
            _buildHero(context, ds),
            _buildLiveScenario(context, ds),
            const BuiltWithChips(
              items: [
                ('TextField', '/${AppRoutes.textField}'),
                ('Button', '/${AppRoutes.button}'),
                ('Badge', '/${AppRoutes.badge}'),
                ('Toast', '/${AppRoutes.toast}'),
              ],
            ),
            SizedBox(height: ds.spacing.xl),
            if (onThemeSelected != null)
              _buildThemeShortcuts(context, ds, onThemeSelected),
            _buildScenarioCards(context, ds),
            const NextStepCard(
              title: 'Como usar',
              nextRoute: '/${AppRoutes.gettingStarted}',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context, TrTheme ds) {
    return ComponentSection(
      title: 'Por que usar o Trama UI?',
      description:
          'Mais de 50 componentes • 4 temas ao vivo em claro e escuro • '
          'acessibilidade WCAG AA • pt_BR nativo',
      child: Wrap(
        spacing: ds.spacing.sm,
        runSpacing: ds.spacing.sm,
        children: [
          TrButton(
            label: 'Começar agora',
            variant: TrButtonVariant.primary,
            onPressed: () => context.go('/${AppRoutes.gettingStarted}'),
          ),
          TrButton(
            label: 'Entender os Tokens',
            variant: TrButtonVariant.outline,
            onPressed: () => context.go('/${AppRoutes.tokens}'),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveScenario(BuildContext context, TrTheme ds) {
    return ComponentSection(
      title: 'Experimente agora',
      description: 'Este cenário usa o tema atual do catálogo.',
      child: Align(
        alignment: Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: TrCard(
            title: Text('Cadastro rápido', style: ds.typography.titleLarge),
            subtitle: const Text(
              'CPF com máscara automática e feedback imediato ao salvar.',
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TrTextField.cpf(label: const Text('CPF'), clearable: true),
                SizedBox(height: ds.spacing.md),
                TrButton(
                  label: 'Salvar',
                  variant: TrButtonVariant.primary,
                  onPressed: () => showTrToast(
                    context: context,
                    title: const Text('Salvo com sucesso'),
                    variant: TrToastVariant.success,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildThemeShortcuts(
    BuildContext context,
    TrTheme ds,
    ValueChanged<CatalogThemeId> onThemeSelected,
  ) {
    return ComponentSection(
      title: 'Temas do catálogo',
      description:
          'Atalhos compactos para trocar o tema global ao vivo — o mesmo '
          'efeito do seletor no topo da página.',
      child: Wrap(
        spacing: ds.spacing.sm,
        runSpacing: ds.spacing.sm,
        children: [
          for (final preset in catalogThemePresets)
            _ThemeShortcutChip(
              preset: preset,
              isSelected: preset.id == selectedTheme,
              onTap: () => onThemeSelected(preset.id),
            ),
        ],
      ),
    );
  }

  Widget _buildScenarioCards(BuildContext context, TrTheme ds) {
    return ComponentSection(
      title: 'Explore por cenário',
      description: 'Quatro portas de entrada conforme o seu objetivo.',
      child: TrLayoutGrid(
        minColumnWidth: 220,
        children: const [
          IntroNavCard(
            icon: TrIcons.palette,
            title: 'Multi-marca e white-label',
            description:
                'Tokens semânticos e temas trocáveis para atender várias '
                'marcas com a mesma base de componentes.',
            route: '/${AppRoutes.tokens}',
          ),
          IntroNavCard(
            icon: TrIcons.textField,
            title: 'Formulários brasileiros',
            description:
                'Máscaras e validações prontas para o Brasil: CPF, telefone '
                'e datas em pt_BR.',
            route: '/${AppRoutes.textField}',
          ),
          IntroNavCard(
            icon: TrIcons.accessibility,
            title: 'Acessibilidade nativa',
            description:
                'Contraste WCAG AA, foco visível e navegação por teclado '
                'desde o primeiro uso.',
            route: '/${AppRoutes.principles}',
          ),
          IntroNavCard(
            icon: TrIcons.foundation,
            title: 'Fundamentos do DS',
            description:
                'Cores, tipografia, espaçamento e bordas: a base que '
                'sustenta todos os componentes.',
            route: '/${AppRoutes.colors}',
          ),
        ],
      ),
    );
  }

  /// Banner em destaque no topo da página que abre o link do pub.dev no
  /// navegador externo.
  Widget _buildPubDevLink(BuildContext context, TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TrTappable(
          semanticsLabel:
              'Explore o pacote completo no pub.dev, abre em nova aba',
          borderRadius: ds.borderRadius.md,
          onPress: () async {
            final uri = Uri.parse('https://pub.dev/packages/trama_ui');
            if (!await launchUrl(uri)) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Não foi possível abrir o link'),
                  ),
                );
              }
            }
          },
          child: Container(
            constraints: const BoxConstraints(minHeight: 72),
            padding: EdgeInsets.symmetric(
              horizontal: ds.spacing.lg,
              vertical: ds.spacing.md,
            ),
            decoration: BoxDecoration(
              color: ds.colors.primaryContainer,
              borderRadius: ds.borderRadius.md,
              border: Border.all(color: ds.colors.primary, width: 2),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: ds.colors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: TrIcon(
                    TrIcons.link,
                    size: 22,
                    color: ds.colors.onPrimary,
                  ),
                ),
                SizedBox(width: ds.spacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Explore o pacote completo no pub.dev',
                        style: ds.typography.titleMedium.copyWith(
                          color: ds.colors.onPrimaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xxs),
                      Text(
                        'pub.dev/packages/trama_ui',
                        style: ds.typography.bodyMedium.copyWith(
                          color: ds.colors.onPrimaryContainer.withValues(
                            alpha: 0.75,
                          ),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: ds.spacing.sm),
                TrIcon(
                  TrIcons.arrowRight,
                  size: 24,
                  color: ds.colors.onPrimaryContainer,
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: ds.spacing.xl),
      ],
    );
  }
}

/// Atalho compacto de troca de tema: amostra de cores do preset, nome e
/// destaque do tema atualmente selecionado.
class _ThemeShortcutChip extends StatelessWidget {
  const _ThemeShortcutChip({
    required this.preset,
    required this.isSelected,
    required this.onTap,
  });

  /// Preset representado pelo atalho.
  final CatalogThemePreset preset;

  /// Quando `true`, o atalho é o tema atualmente selecionado.
  final bool isSelected;

  /// Callback executado ao tocar, recebendo o `preset.id` pelo caller.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrTappable(
      selected: isSelected,
      semanticsButton: true,
      semanticsLabel: 'Tema ${preset.name}',
      borderRadius: ds.borderRadius.sm,
      onPress: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 44),
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.sm,
          vertical: ds.spacing.xs,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? ds.colors.primaryContainer.withValues(alpha: 0.55)
              : ds.colors.surfaceContainerHighest,
          borderRadius: ds.borderRadius.sm,
          border: Border.all(
            color: isSelected ? ds.colors.primary : ds.colors.outlineVariant,
            width: isSelected ? 2 : ds.borderWidth,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ExcludeSemantics(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final color in preset.previewColors) ...[
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(color: ds.colors.outlineVariant),
                      ),
                    ),
                    SizedBox(width: ds.spacing.xxs),
                  ],
                ],
              ),
            ),
            SizedBox(width: ds.spacing.xs),
            Text(preset.name, style: ds.typography.labelLarge),
            if (isSelected) ...[
              SizedBox(width: ds.spacing.xs),
              TrIcon(TrIcons.check, size: 16, color: ds.colors.primary),
            ],
          ],
        ),
      ),
    );
  }
}
