import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrCarouselSlider`.
final class CarouselCode extends ComponentCodeTab<TrCarouselSlider> {
  /// Cria uma [CarouselCode].
  const CarouselCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrCarouselSlider(
  headline: 'Coleção Inverno',
  subhead: 'Novidades com entrega expressa',
  items: [
    Image.asset('assets/banner_1.jpg', fit: BoxFit.cover),
    Image.asset('assets/banner_2.jpg', fit: BoxFit.cover),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Vitrine de campanhas na Home',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrCarouselSlider(
  headline: 'Semana do Consumidor',
  subhead: 'Até 40% de desconto em produtos selecionados',
  items: campaigns
      .map(
        (campaign) => GestureDetector(
          onTap: () => openCampaign(campaign.id),
          child: Image.network(campaign.imageUrl, fit: BoxFit.cover),
        ),
      )
      .toList(),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrCarouselSlider({items, headline, subhead})',
      whenToUse: 'Exibe uma lista de banners em carrossel com auto-play e indicadores.',
      requiredParameters: [],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'items',
      type: 'List<Widget>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Lista de widgets exibidos como slides. Quando null ou vazia, '
          'retorna SizedBox.shrink(). Com 2+ itens, ativa loop infinito, '
          'auto-play (5s) e indicadores de ponto.',
    ),
    DocumentationParameter(
      name: 'headline',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Título principal opcional exibido sobre o gradiente scrim '
          '(até 2 linhas com reticências).',
    ),
    DocumentationParameter(
      name: 'subhead',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Subtítulo opcional exibido abaixo do headline sobre o gradiente '
          'scrim (até 2 linhas com reticências).',
    ),
  ];
}
