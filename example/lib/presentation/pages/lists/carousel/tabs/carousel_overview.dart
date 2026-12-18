import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _slideBanner(
  BuildContext context, {
  required Color background,
  required Color foreground,
  required TrIconData icon,
  required String badge,
}) {
  final ds = TrTheme.of(context);
  return Container(
    color: background,
    padding: EdgeInsets.all(ds.spacing.lg),
    child: Align(
      alignment: Alignment.topRight,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.sm,
          vertical: ds.spacing.xxs,
        ),
        decoration: BoxDecoration(
          color: foreground.withValues(alpha: 0.14),
          borderRadius: ds.borderRadius.full,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TrIcon(icon, size: 14, color: foreground),
            SizedBox(width: ds.spacing.xxs),
            Text(
              badge,
              style: ds.typography.labelSmall.copyWith(color: foreground),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Aba Visão Geral da documentação de `TrCarouselSlider`.
final class CarouselOverview extends ComponentOverviewTab<TrCarouselSlider> {
  /// Cria uma [CarouselOverview].
  const CarouselOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _CarouselPlayground();

  @override
  List<DocumentationDoAndDont<TrCarouselSlider>> get usageDoAndDont => [
    DocumentationDoAndDont<TrCarouselSlider>(
      type: DoAndDontType.do_,
      title: 'Use para destaques visuais de campanhas e vitrines',
      description:
          'O carrossel destaca até 5 banners promocionais ou coleções em um '
          'espaço compacto de 180px de altura.',
      example: DocumentationExample<TrCarouselSlider>(
        title: 'Vitrine de campanhas',
        description: 'Três slides com sobreposição de título e subtítulo.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrCarouselSlider(
            headline: 'Coleção Inverno 2026',
            subhead: 'Frete grátis em pedidos acima de R\$ 199',
            items: [
              _slideBanner(
                context,
                background: ds.colors.primary,
                foreground: ds.colors.onPrimary,
                icon: TrIcons.star,
                badge: 'Destaque',
              ),
              _slideBanner(
                context,
                background: ds.colors.secondary,
                foreground: ds.colors.onSecondary,
                icon: TrIcons.categories,
                badge: 'Novidades',
              ),
            ],
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrCarouselSlider>(
      type: DoAndDontType.do_,
      title: 'Mantenha headline e subhead curtos (até 2 linhas)',
      description:
          'O overlay limita ambos os textos a maxLines: 2 com reticências. '
          'Títulos diretos garantem leitura rápida durante o auto-play.',
      code: '''
TrCarouselSlider(
  headline: 'Semana do Consumidor',
  subhead: 'Até 40% off em eletrônicos selecionados',
  items: banners,
)''',
    ),
    DocumentationDoAndDont<TrCarouselSlider>(
      type: DoAndDontType.do_,
      title: 'Use imagens ou cards com proporção horizontal (16:9)',
      description:
          'Como a altura interna é fixa em 180px, mídias horizontais com '
          'BoxFit.cover evitam cortes abruptos no assunto principal.',
      example: DocumentationExample<TrCarouselSlider>(
        title: 'Banner único sem indicadores',
        description: 'Com apenas 1 item, os pontos e o auto-play são omitidos.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrCarouselSlider(
            headline: 'Entrega no mesmo dia',
            subhead: 'Consulte a disponibilidade para o seu CEP',
            items: [
              _slideBanner(
                context,
                background: ds.colors.tertiary,
                foreground: ds.colors.onTertiary,
                icon: TrIcons.home,
                badge: 'Expresso',
              ),
            ],
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrCarouselSlider>(
      type: DoAndDontType.dont_,
      title: 'Não coloque excesso de slides no mesmo carrossel',
      description:
          'Mais de 5 ou 6 slides reduzem a descoberta dos itens finais e '
          'poluem a barra de indicadores de ponto.',
      code: '''
// Evite listas extensas no carrossel:
// Prefira TrListHorizontal para catálogos com muitos itens.
TrCarouselSlider(items: banners.take(5).toList())''',
    ),
    DocumentationDoAndDont<TrCarouselSlider>(
      type: DoAndDontType.dont_,
      title:
          'Não dependa do carrossel para avisos críticos ou ações obrigatórias',
      description:
          'O auto-play avança a cada 5 segundos e slides fora de foco podem '
          'passar despercebidos. Use banners estáticos ou alertas para avisos.',
      code: '''
// Incorreto para aviso de manutenção obrigatória:
TrCarouselSlider(
  headline: 'Sistema indisponível às 22h',
  items: [slide1, slide2],
)''',
    ),
    DocumentationDoAndDont<TrCarouselSlider>(
      type: DoAndDontType.dont_,
      title: 'Não passe lista vazia esperando placeholder visual',
      description:
          'Quando items é null ou vazio, TrCarouselSlider retorna '
          'SizedBox.shrink(). Trate o estado vazio na camada da tela.',
      code: '''
// Quando items está vazio, nada é renderizado:
const TrCarouselSlider(items: []) // -> SizedBox.shrink()''',
    ),
  ];

  @override
  List<DocumentationExample<TrCarouselSlider>> get realExamples => [
    DocumentationExample<TrCarouselSlider>(
      title: 'Home de e-commerce — Campanhas sazonais',
      description:
          'Carrossel principal no topo da loja com título e subtítulo.',
      componentBuilder: (context) {
        final ds = TrTheme.of(context);
        return TrCarouselSlider(
          headline: 'Ofertas de Outono',
          subhead: 'Descontos progressivos em toda a categoria casa',
          items: [
            _slideBanner(
              context,
              background: ds.colors.primary,
              foreground: ds.colors.onPrimary,
              icon: TrIcons.star,
              badge: '30% OFF',
            ),
            _slideBanner(
              context,
              background: ds.colors.secondary,
              foreground: ds.colors.onSecondary,
              icon: TrIcons.palette,
              badge: 'Relâmpago',
            ),
            _slideBanner(
              context,
              background: ds.colors.tertiary,
              foreground: ds.colors.onTertiary,
              icon: TrIcons.star,
              badge: 'Mais vendidos',
            ),
          ],
        );
      },
    ),
    DocumentationExample<TrCarouselSlider>(
      title: 'Vitrine editorial sem sobreposição de texto',
      description:
          'Slides com arte própria quando headline e subhead são omitidos.',
      componentBuilder: (context) {
        final ds = TrTheme.of(context);
        return TrCarouselSlider(
          items: [
            Container(
              color: ds.colors.primaryContainer,
              padding: EdgeInsets.all(ds.spacing.lg),
              alignment: Alignment.centerLeft,
              child: Text(
                'Guia de Estilo • Minimalismo Funcional',
                style: ds.typography.titleMedium.copyWith(
                  color: ds.colors.onPrimaryContainer,
                ),
              ),
            ),
            Container(
              color: ds.colors.secondaryContainer,
              padding: EdgeInsets.all(ds.spacing.lg),
              alignment: Alignment.centerLeft,
              child: Text(
                'Curadoria • Design Brasileiro',
                style: ds.typography.titleMedium.copyWith(
                  color: ds.colors.onSecondaryContainer,
                ),
              ),
            ),
          ],
        );
      },
    ),
    DocumentationExample<TrCarouselSlider>(
      title: 'Destaque único de onboarding',
      description: 'Banner estático de 1 item sem auto-play nem indicadores.',
      componentBuilder: (context) {
        final ds = TrTheme.of(context);
        return TrCarouselSlider(
          headline: 'Clube Trama+',
          subhead: 'Acumule pontos em cada pedido e troque por benefícios',
          items: [
            _slideBanner(
              context,
              background: ds.colors.primary,
              foreground: ds.colors.onPrimary,
              icon: TrIcons.favorite,
              badge: 'Assinatura',
            ),
          ],
        );
      },
    ),
  ];
}

class _CarouselPlayground extends StatefulWidget {
  const _CarouselPlayground();

  @override
  State<_CarouselPlayground> createState() => _CarouselPlaygroundState();
}

class _CarouselPlaygroundState extends State<_CarouselPlayground> {
  bool _showOverlay = true;
  int _slideCount = 3;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final slides = <Widget>[
      _slideBanner(
        context,
        background: ds.colors.primary,
        foreground: ds.colors.onPrimary,
        icon: TrIcons.star,
        badge: 'Slide 1',
      ),
      _slideBanner(
        context,
        background: ds.colors.secondary,
        foreground: ds.colors.onSecondary,
        icon: TrIcons.star,
        badge: 'Slide 2',
      ),
      _slideBanner(
        context,
        background: ds.colors.tertiary,
        foreground: ds.colors.onTertiary,
        icon: TrIcons.categories,
        badge: 'Slide 3',
      ),
    ].take(_slideCount).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TrCarouselSlider(
          headline: _showOverlay ? 'Coleção em Destaque' : null,
          subhead: _showOverlay
              ? 'Arraste para o lado ou aguarde o avanço automático'
              : null,
          items: slides,
        ),
        SizedBox(height: ds.spacing.md),
        Wrap(
          spacing: ds.spacing.sm,
          runSpacing: ds.spacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            TrButton(
              label: _showOverlay ? 'Ocultar texto' : 'Exibir texto',
              onPressed: () => setState(() => _showOverlay = !_showOverlay),
            ),
            TrButton(
              label: _slideCount == 3 ? 'Usar 1 slide' : 'Usar 3 slides',
              onPressed: () =>
                  setState(() => _slideCount = _slideCount == 3 ? 1 : 3),
            ),
          ],
        ),
      ],
    );
  }
}
