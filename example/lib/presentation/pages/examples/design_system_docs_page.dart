import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';

class DesignSystemDocsPage extends StatefulWidget {
  const DesignSystemDocsPage({super.key});

  @override
  State<DesignSystemDocsPage> createState() => _DesignSystemDocsPageState();
}

class _DesignSystemDocsPageState extends State<DesignSystemDocsPage> {
  final _scrollController = ScrollController();
  String _activeSection = 'introducao';

  final Map<String, String> _sections = {
    'introducao': 'Introdução',
    'principios': 'Princípios',
    'comecar': 'Como Começar',
    'fundamentos': 'Fundamentos',
    'componentes': 'Componentes',
  };

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(String sectionId) {
    setState(() => _activeSection = sectionId);
    final offset = _getSectionOffset(sectionId);
    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  double _getSectionOffset(String sectionId) {
    switch (sectionId) {
      case 'introducao':
        return 0;
      case 'principios':
        return 400;
      case 'comecar':
        return 1200;
      case 'fundamentos':
        return 2200;
      case 'componentes':
        return 3400;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final currentUrl = GoRouterState.of(context).uri.path;

    return Scaffold(
      backgroundColor: ds.colors.background,
      body: Column(
        children: [
          _buildUrlBar(context, ds, currentUrl),
          Expanded(
            child: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 900;

                  if (isWide) {
                    return Row(
                      children: [
                        _buildSidebar(ds),
                        Expanded(child: _buildScrollableContent(ds)),
                      ],
                    );
                  }

                  return _buildScrollableContent(ds);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUrlBar(BuildContext context, TrTheme ds, String url) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.sm,
      ),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        border: Border(
          bottom: BorderSide(
            color: ds.colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: Row(
        children: [
          TrIcon(TrIcons.link, size: 16, color: ds.colors.onSurfaceVariant),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: SelectableText(
              url,
              style: ds.typography.bodySmall.copyWith(
                fontFamily: 'monospace',
                color: ds.colors.primary,
              ),
            ),
          ),
          TrIconButton(
            icon: TrIcons.arrowBack,
            onPressed: () => context.pop(),
            tooltip: 'Voltar',
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildScrollableContent(TrTheme ds) {
    return SingleChildScrollView(
      controller: _scrollController,
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.xxl,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeroSection(ds),
              _buildSection(
                ds,
                id: 'introducao',
                title: 'Introdução',
                icon: TrIcons.info,
                content: _buildIntroducaoContent(ds),
              ),
              _buildSection(
                ds,
                id: 'principios',
                title: 'Princípios',
                icon: TrIcons.principle,
                content: _buildPrincipiosContent(ds),
              ),
              _buildSection(
                ds,
                id: 'comecar',
                title: 'Como Começar',
                icon: TrIcons.rocket,
                content: _buildComecarContent(ds),
              ),
              _buildSection(
                ds,
                id: 'fundamentos',
                title: 'Fundamentos',
                icon: TrIcons.foundation,
                content: _buildFundamentosContent(ds),
              ),
              _buildSection(
                ds,
                id: 'componentes',
                title: 'Componentes',
                icon: TrIcons.widgets,
                content: _buildComponentesContent(ds),
              ),
              SizedBox(height: ds.spacing.xxxxl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSidebar(TrTheme ds) {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: ds.colors.surface,
        border: Border(right: BorderSide(color: ds.colors.outlineVariant)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(ds.spacing.lg),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: ds.colors.outlineVariant),
                ),
              ),
              child: Row(
                children: [
                  TrIcon(TrIcons.diamond, size: 28, color: ds.colors.primary),
                  SizedBox(width: ds.spacing.sm),
                  Text(
                    'Trama UI',
                    style: ds.typography.titleLarge.copyWith(
                      color: ds.colors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(ds.spacing.md),
                children: _sections.entries.map((entry) {
                  final isActive = _activeSection == entry.key;
                  return _SidebarItem(
                    label: entry.value,
                    isActive: isActive,
                    onTap: () => _scrollToSection(entry.key),
                    ds: ds,
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection(TrTheme ds) {
    return Container(
      padding: EdgeInsets.all(ds.spacing.xxl),
      margin: EdgeInsets.only(bottom: ds.spacing.xxxxl),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [ds.colors.primary, ds.colors.primary.withValues(alpha: 0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: ds.borderRadius.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              TrIcon(TrIcons.diamond, size: 48, color: ds.colors.onPrimary),
              SizedBox(width: ds.spacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Design System',
                      style: ds.typography.displayMedium.copyWith(
                        color: ds.colors.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Componentes e diretrizes visuais do Trama UI',
                      style: ds.typography.bodyLarge.copyWith(
                        color: ds.colors.onPrimary.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.xl),
          Row(
            children: [
              _HeroStat(label: 'Versão', value: '1.0.0', ds: ds),
              SizedBox(width: ds.spacing.xl),
              _HeroStat(label: 'Componentes', value: '40+', ds: ds),
              SizedBox(width: ds.spacing.xl),
              _HeroStat(label: 'Status', value: 'Ativo', ds: ds),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    TrTheme ds, {
    required String id,
    required String title,
    required TrIconData icon,
    required Widget content,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: ds.spacing.xxxxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(ds.spacing.sm),
                decoration: BoxDecoration(
                  color: ds.colors.primary.withValues(alpha: 0.1),
                  borderRadius: ds.borderRadius.sm,
                ),
                child: TrIcon(icon, size: 24, color: ds.colors.primary),
              ),
              SizedBox(width: ds.spacing.md),
              Text(
                title,
                style: ds.typography.headlineLarge.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
            ],
          ),
          SizedBox(height: ds.spacing.lg),
          content,
        ],
      ),
    );
  }

  Widget _buildIntroducaoContent(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'O Design System Trama UI é uma coleção de componentes, diretrizes e padrões visuais que garantem consistência e qualidade na experiência do usuário em todas as nossas aplicações.',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.lg),
        _InfoGrid(
          items: [
            _InfoItem(
              icon: TrIcons.palette,
              title: 'Design Consistente',
              description:
                  'Componentes padronizados que garantem visual uniforme em todas as plataformas.',
            ),
            _InfoItem(
              icon: TrIcons.speed,
              title: 'Performance',
              description:
                  'Otimizado para renderização eficiente e carregamento rápido.',
            ),
            _InfoItem(
              icon: TrIcons.users,
              title: 'Acessibilidade',
              description:
                  'Construído seguindo as melhores práticas de WCAG para garantir uso por todos.',
            ),
            _InfoItem(
              icon: TrIcons.briefcase,
              title: 'Código Limpo',
              description:
                  'API intuitiva e bem documentada para facilitar a implementação.',
            ),
          ],
          ds: ds,
        ),
        SizedBox(height: ds.spacing.lg),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Recursos Principais',
                style: ds.typography.titleMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.md),
              _FeatureList(
                features: [
                  'Sistema de cores dinâmico com suporte a temas claro e escuro',
                  'Componentes responsivos que se adaptam a diferentes tamanhos de tela',
                  'Tokens de design para espaçamento, tipografia e elevação',
                  'Ícones vetoriais otimizados e consistentes',
                  'Componentes de formulário com validação integrada',
                ],
                ds: ds,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPrincipiosContent(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PrincipleCard(
          number: '1',
          title: 'Clareza',
          description:
              'Interfaces limpas e objetivos claros. Cada elemento tem um propósito específico e comunica sua função de forma imediata.',
          icon: TrIcons.visibility,
          ds: ds,
        ),
        SizedBox(height: ds.spacing.md),
        _PrincipleCard(
          number: '2',
          title: 'Consistência',
          description:
              'Padrões visuais e comportamentais mantidos em toda a aplicação. Usuários encontram familiaridade em cada interação.',
          icon: TrIcons.refresh,
          ds: ds,
        ),
        SizedBox(height: ds.spacing.md),
        _PrincipleCard(
          number: '3',
          title: 'Eficiência',
          description:
              'Fluxos otimizados que economizam tempo. Cada interação é projetada para ser rápida e intuitiva.',
          icon: TrIcons.speed,
          ds: ds,
        ),
        SizedBox(height: ds.spacing.md),
        _PrincipleCard(
          number: '4',
          title: 'Acessibilidade',
          description:
              'Design inclusivo que funciona para todos. Cores, contraste e navegação pensados para diferentes necessidades.',
          icon: TrIcons.users,
          ds: ds,
        ),
      ],
    );
  }

  Widget _buildComecarContent(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Comece a usar o Design System em poucos passos:',
          style: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.lg),
        _StepCard(
          step: '1',
          title: 'Instale a dependência',
          description: 'Adicione o package ao seu pubspec.yaml',
          code: 'dependencies:\n  trama_ui: ^1.0.0',
          ds: ds,
        ),
        SizedBox(height: ds.spacing.md),
        _StepCard(
          step: '2',
          title: 'Configure o tema',
          description: 'Wrap sua aplicação com TrProvider',
          code: 'TrProvider(\n  child: MyApp(),\n)',
          ds: ds,
        ),
        SizedBox(height: ds.spacing.md),
        _StepCard(
          step: '3',
          title: 'Use os componentes',
          description: 'Importe e utilize os componentes do DS',
          code: 'import \'package:trama_ui/trama_ui.dart\';',
          ds: ds,
        ),
        SizedBox(height: ds.spacing.lg),
        Container(
          padding: EdgeInsets.all(ds.spacing.md),
          decoration: BoxDecoration(
            color: ds.colors.primaryContainer.withValues(alpha: 0.3),
            borderRadius: ds.borderRadius.sm,
          ),
          child: Row(
            children: [
              TrIcon(TrIcons.lightbulb, size: 24, color: ds.colors.primary),
              SizedBox(width: ds.spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dica',
                      style: ds.typography.titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ds.colors.primary,
                      ),
                    ),
                    Text(
                      'Use TrTheme.of(context) para acessar cores, espaçamento e tipografia em qualquer lugar da sua aplicação.',
                      style: ds.typography.bodyMedium.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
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

  Widget _buildFundamentosContent(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FundamentoSection(
          title: 'Cores',
          description:
              'O sistema de cores define a paleta visual da aplicação.',
          ds: ds,
          child: _ColorPalette(ds: ds),
        ),
        SizedBox(height: ds.spacing.xl),
        _FundamentoSection(
          title: 'Tipografia',
          description: 'Hierarquia textual clara para melhor legibilidade.',
          ds: ds,
          child: _TypographyShowcase(ds: ds),
        ),
        SizedBox(height: ds.spacing.xl),
        _FundamentoSection(
          title: 'Espaçamento',
          description: 'Sistema de grids e espaçamentos consistente.',
          ds: ds,
          child: _SpacingShowcase(ds: ds),
        ),
        SizedBox(height: ds.spacing.xl),
        _FundamentoSection(
          title: 'Elevação',
          description: 'Sombra e profundidade para criar hierarquia visual.',
          ds: ds,
          child: _ElevationShowcase(ds: ds),
        ),
      ],
    );
  }

  Widget _buildComponentesContent(TrTheme ds) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TrLayoutGrid(
          minColumnWidth: 200,
          children: [
            _ComponentCard(
              icon: TrIcons.button,
              title: 'TrButton',
              description: 'Botões primários, secundários e de texto',
              ds: ds,
            ),
            _ComponentCard(
              icon: TrIcons.textField,
              title: 'TrTextField',
              description: 'Campos de entrada com validação',
              ds: ds,
            ),
            _ComponentCard(
              icon: TrIcons.card,
              title: 'TrCard',
              description: 'Cards com elevação e ações',
              ds: ds,
            ),
            _ComponentCard(
              icon: TrIcons.table,
              title: 'TrTable',
              description: 'Tabelas responsivas com ordenação',
              ds: ds,
            ),
            _ComponentCard(
              icon: TrIcons.navigation,
              title: 'TrNavigation',
              description: 'Navegação lateral e inferior',
              ds: ds,
            ),
            _ComponentCard(
              icon: TrIcons.chart,
              title: 'TrChart',
              description: 'Gráficos e visualizações de dados',
              ds: ds,
            ),
          ],
        ),
        SizedBox(height: ds.spacing.lg),
        TrCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Explore mais componentes',
                style: ds.typography.titleMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              Text(
                'Acesse a documentação completa de cada componente para ver exemplos e APIs.',
                style: ds.typography.bodyMedium.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
              SizedBox(height: ds.spacing.md),
              TrButton(
                label: 'Ver Galeria de Exemplos',
                variant: TrButtonVariant.outline,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.label,
    required this.isActive,
    required this.onTap,
    required this.ds,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: ds.borderRadius.sm,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.md,
          vertical: ds.spacing.sm,
        ),
        decoration: BoxDecoration(
          color: isActive ? ds.colors.primary.withValues(alpha: 0.1) : null,
          borderRadius: ds.borderRadius.sm,
        ),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 20,
              decoration: BoxDecoration(
                color: isActive ? ds.colors.primary : Colors.transparent,
                borderRadius: ds.borderRadius.xs,
              ),
            ),
            SizedBox(width: ds.spacing.sm),
            Text(
              label,
              style: ds.typography.bodyMedium.copyWith(
                color: isActive ? ds.colors.primary : ds.colors.onSurface,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  const _HeroStat({required this.label, required this.value, required this.ds});

  final String label;
  final String value;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: ds.typography.labelSmall.copyWith(
            color: ds.colors.onPrimary.withValues(alpha: 0.7),
          ),
        ),
        Text(
          value,
          style: ds.typography.titleLarge.copyWith(
            color: ds.colors.onPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _InfoGrid extends StatelessWidget {
  const _InfoGrid({required this.items, required this.ds});

  final List<_InfoItem> items;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return TrLayoutGrid(
      minColumnWidth: 180,
      children: items.map((item) => _InfoCard(item: item, ds: ds)).toList(),
    );
  }
}

class _InfoItem {
  final TrIconData icon;
  final String title;
  final String description;

  const _InfoItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.item, required this.ds});

  final _InfoItem item;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(item.icon, size: 28, color: ds.colors.primary),
          SizedBox(height: ds.spacing.sm),
          Text(
            item.title,
            style: ds.typography.titleSmall.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            item.description,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureList extends StatelessWidget {
  const _FeatureList({required this.features, required this.ds});

  final List<String> features;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: features
          .map(
            (f) => Padding(
              padding: EdgeInsets.only(bottom: ds.spacing.xs),
              child: Row(
                children: [
                  TrIcon(TrIcons.check, size: 16, color: ds.colors.success),
                  SizedBox(width: ds.spacing.sm),
                  Expanded(child: Text(f, style: ds.typography.bodyMedium)),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}

class _PrincipleCard extends StatelessWidget {
  const _PrincipleCard({
    required this.number,
    required this.title,
    required this.description,
    required this.icon,
    required this.ds,
  });

  final String number;
  final String title;
  final String description;
  final TrIconData icon;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: ds.colors.primary,
              borderRadius: ds.borderRadius.full,
            ),
            child: Center(
              child: Text(
                number,
                style: ds.typography.titleLarge.copyWith(
                  color: ds.colors.onPrimary,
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
                Row(
                  children: [
                    TrIcon(icon, size: 20, color: ds.colors.primary),
                    SizedBox(width: ds.spacing.xs),
                    Text(
                      title,
                      style: ds.typography.titleMedium.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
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
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.step,
    required this.title,
    required this.description,
    required this.code,
    required this.ds,
  });

  final String step;
  final String title;
  final String description;
  final String code;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: ds.colors.primaryContainer,
              borderRadius: ds.borderRadius.full,
            ),
            child: Center(
              child: Text(
                step,
                style: ds.typography.titleMedium.copyWith(
                  color: ds.colors.primary,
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
                SizedBox(height: ds.spacing.sm),
                Container(
                  padding: EdgeInsets.all(ds.spacing.sm),
                  decoration: BoxDecoration(
                    color: ds.colors.surfaceContainerHighest,
                    borderRadius: ds.borderRadius.sm,
                  ),
                  child: Text(
                    code,
                    style: ds.typography.bodySmall.copyWith(
                      fontFamily: 'monospace',
                      color: ds.colors.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FundamentoSection extends StatelessWidget {
  const _FundamentoSection({
    required this.title,
    required this.description,
    required this.ds,
    required this.child,
  });

  final String title;
  final String description;
  final TrTheme ds;
  final Widget child;

  @override
  Widget build(BuildContext context) {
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
        child,
      ],
    );
  }
}

class _ColorPalette extends StatelessWidget {
  const _ColorPalette({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _ColorSwatch(color: ds.colors.primary, label: 'Primary', ds: ds),
        _ColorSwatch(color: ds.colors.secondary, label: 'Secondary', ds: ds),
        _ColorSwatch(color: ds.colors.tertiary, label: 'Tertiary', ds: ds),
        _ColorSwatch(color: ds.colors.success, label: 'Success', ds: ds),
        _ColorSwatch(color: ds.colors.warning, label: 'Warning', ds: ds),
        _ColorSwatch(color: ds.colors.error, label: 'Error', ds: ds),
      ],
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch({
    required this.color,
    required this.label,
    required this.ds,
  });

  final Color color;
  final String label;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Container(
            height: 60,
            decoration: BoxDecoration(
              color: color,
              borderRadius: ds.borderRadius.sm,
            ),
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            label,
            style: ds.typography.labelSmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _TypographyShowcase extends StatelessWidget {
  const _TypographyShowcase({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Display Large', style: ds.typography.displayLarge),
        Text('Display Medium', style: ds.typography.displayMedium),
        Text('Headline Large', style: ds.typography.headlineLarge),
        Text('Headline Medium', style: ds.typography.headlineMedium),
        Text('Body Large', style: ds.typography.bodyLarge),
        Text('Body Medium', style: ds.typography.bodyMedium),
        Text('Label Large', style: ds.typography.labelLarge),
      ],
    );
  }
}

class _SpacingShowcase extends StatelessWidget {
  const _SpacingShowcase({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _SpacingBlock(size: ds.spacing.xxs, label: 'xxs', ds: ds),
        _SpacingBlock(size: ds.spacing.xs, label: 'xs', ds: ds),
        _SpacingBlock(size: ds.spacing.sm, label: 'sm', ds: ds),
        _SpacingBlock(size: ds.spacing.md, label: 'md', ds: ds),
        _SpacingBlock(size: ds.spacing.lg, label: 'lg', ds: ds),
        _SpacingBlock(size: ds.spacing.xl, label: 'xl', ds: ds),
      ],
    );
  }
}

class _SpacingBlock extends StatelessWidget {
  const _SpacingBlock({
    required this.size,
    required this.label,
    required this.ds,
  });

  final double size;
  final String label;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 40,
          height: size,
          color: ds.colors.primary.withValues(alpha: 0.3),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          label,
          style: ds.typography.labelSmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _ElevationShowcase extends StatelessWidget {
  const _ElevationShowcase({required this.ds});

  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _ElevationLevel(level: '1', ds: ds),
        _ElevationLevel(level: '2', ds: ds),
        _ElevationLevel(level: '3', ds: ds),
      ],
    );
  }
}

class _ElevationLevel extends StatelessWidget {
  const _ElevationLevel({required this.level, required this.ds});

  final String level;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    final elevation = double.tryParse(level) ?? 1;
    return Container(
      width: 80,
      height: 60,
      margin: EdgeInsets.only(right: ds.spacing.sm),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.sm,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1 * elevation),
            blurRadius: elevation * 4,
            offset: Offset(0, elevation),
          ),
        ],
      ),
      child: Center(
        child: Text(
          'L$level',
          style: ds.typography.labelMedium.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _ComponentCard extends StatelessWidget {
  const _ComponentCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.ds,
  });

  final TrIconData icon;
  final String title;
  final String description;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrIcon(icon, size: 28, color: ds.colors.primary),
          SizedBox(height: ds.spacing.sm),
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
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
