import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class CarouselPage extends StatelessWidget {
  const CarouselPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    final banners = [
      _BannerData(
        title: 'Bem-vindo ao Trama UI',
        subtitle: 'Gestão contábil inteligente para produtores rurais',
        color: ds.colors.primaryContainer,
        textColor: ds.colors.onPrimaryContainer,
      ),
      _BannerData(
        title: 'LCDPR Simplificada',
        subtitle: 'Declaração de ativos digitais facilitada',
        color: ds.colors.secondaryContainer,
        textColor: ds.colors.onSecondaryContainer,
      ),
      _BannerData(
        title: 'Suporte Especializado',
        subtitle: 'Equipe pronta para ajudar você',
        color: ds.colors.tertiaryContainer,
        textColor: ds.colors.onTertiaryContainer,
      ),
    ];

    return DocumentationPage(
      title: 'TrCarouselSlider',
      description:
          'Carrossel de banners com auto-play, overlay de headline/subhead e indicador de dots.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Uso Básico',
            description: 'Carousel com lista de widgets de banners.',
            child: TrCarouselSlider(
              items: banners
                  .map(
                    (banner) => Container(
                      decoration: BoxDecoration(
                        color: banner.color,
                        borderRadius: ds.borderRadius.md,
                      ),
                      padding: EdgeInsets.all(ds.spacing.lg),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            banner.title,
                            style: ds.typography.headlineMedium.copyWith(
                              color: banner.textColor,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: ds.spacing.sm),
                          Text(
                            banner.subtitle,
                            style: ds.typography.bodyMedium.copyWith(
                              color: banner.textColor.withValues(alpha: 0.8),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          ComponentSection(
            title: 'Com Headline e Subhead',
            description: 'Carousel com texto de overlay.',
            child: TrCarouselSlider(
              headline: 'Gestão Contábil Inteligente',
              subhead: 'Simplifique sua vida financeira',
              items: List.generate(
                3,
                (index) => Container(
                  color: [
                    ds.colors.primary,
                    ds.colors.secondary,
                    ds.colors.tertiary,
                  ][index],
                  child: Center(
                    child: TrIcon(
                      [TrIcons.image, TrIcons.images, TrIcons.slideshow][index],
                      size: 64,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Sem Auto-play',
            description:
                'Carousel estático (auto-play é habilitado automaticamente quando há mais de 1 item).',
            child: TrCarouselSlider(
              items: [
                Container(
                  decoration: BoxDecoration(
                    color: ds.colors.primaryContainer,
                    borderRadius: ds.borderRadius.md,
                  ),
                  child: Center(
                    child: Text(
                      'Banner Único',
                      style: ds.typography.titleLarge,
                    ),
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso do TrCarouselSlider.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                'TrCarouselSlider(\n'
                '  items: banners\n'
                '    .map((b) => BannerWidget(banner: b))\n'
                '    .toList(),\n'
                ')\n\n'
                '// Com headline e subhead\n'
                'TrCarouselSlider(\n'
                '  headline: "Título do Banner",\n'
                '  subhead: "Subtítulo descritivo",\n'
                '  items: bannerImages,\n'
                ')',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerData {
  final String title;
  final String subtitle;
  final Color color;
  final Color textColor;

  const _BannerData({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.textColor,
  });
}
