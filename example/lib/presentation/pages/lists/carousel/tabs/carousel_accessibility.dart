import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrCarouselSlider`.
final class CarouselAccessibility
    extends ComponentAccessibilityTab<TrCarouselSlider> {
  /// Cria uma [CarouselAccessibility].
  const CarouselAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste (Mínimo)',
      description:
          'Aplica um gradiente scrim (ds.colors.scrim) sob headline e subhead '
          'com cor de primeiro plano adaptada ao tema claro/escuro.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.4',
      title: 'Redimensionamento de Texto',
      description:
          'Utiliza estilos tipográficos do TrTheme com maxLines: 2 e '
          'TextOverflow.ellipsis para evitar sobreposição em escalas maiores.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrCarouselSlider>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrCarouselSlider>(
      type: DoAndDontType.do_,
      title: 'Adicione Semantics descritivo em cada slide clicável',
      description:
          'Como cada item em items é um Widget arbitrário, envolva banners '
          'interativos com Semantics(button: true, label: ...) para leitores de tela.',
      code: '''
TrCarouselSlider(
  items: [
    Semantics(
      button: true,
      label: 'Abrir campanha Coleção Inverno com 30% de desconto',
      child: GestureDetector(onTap: openCampaign, child: bannerWidget),
    ),
  ],
)''',
    ),
    DocumentationDoAndDont<TrCarouselSlider>(
      type: DoAndDontType.do_,
      title: 'Use headline e subhead em vez de texto embutido na imagem',
      description:
          'Texto real renderizado pelo widget é lido por leitores de tela e '
          'respeita o fator de escala de fonte do sistema.',
      example: DocumentationExample<TrCarouselSlider>(
        title: 'Texto acessível sobre scrim',
        description: 'Headline e subhead reais legíveis por leitores de tela.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrCarouselSlider(
            headline: 'Ofertas Verificadas',
            subhead: 'Texto real com contraste protegido pelo scrim',
            items: [ColoredBox(color: ds.colors.primary)],
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrCarouselSlider>(
      type: DoAndDontType.dont_,
      title: 'Não coloque texto pequeno em imagens sem descrição alternativa',
      description:
          'Imagens com texto rasterizado não escalam com o sistema e ficam '
          'invisíveis para usuários de TalkBack e VoiceOver.',
      code: '''
// Evite Image sem semanticLabel quando a imagem carrega informação:
Image.network(url, semanticLabel: 'Banner promoção frete grátis')''',
    ),
    DocumentationDoAndDont<TrCarouselSlider>(
      type: DoAndDontType.dont_,
      title: 'Não esconda ações essenciais apenas em slides secundários',
      description:
          'Usuários com navegação assistiva podem não perceber a rotação '
          'automática de 5 segundos.',
      code: '''
// Ofereça também acesso direto à campanha na navegação principal.''',
    ),
  ];
}
