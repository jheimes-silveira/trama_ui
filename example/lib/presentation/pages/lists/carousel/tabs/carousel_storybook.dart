import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _carouselBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrCarouselSlider`.
final class CarouselStorybook extends ComponentStorybookTab<TrCarouselSlider> {
  /// Cria uma [CarouselStorybook].
  const CarouselStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrCarouselSlider>> get contexts => [
    DocumentationStorybookContext<TrCarouselSlider>(
      id: 'home_store',
      label: 'Home da Loja',
      caption: 'Vitrine de campanhas no topo da tela inicial.',
      contextBuilder: (context, component) {
        return StorybookSurfaceCard(child: component);
      },
    ),
    DocumentationStorybookContext<TrCarouselSlider>(
      id: 'editorial',
      label: 'Vitrine Editorial',
      caption: 'Destaques de curadoria com leitura confortável.',
      contextBuilder: (context, component) {
        return StorybookSurfaceCard(child: component);
      },
    ),
    DocumentationStorybookContext<TrCarouselSlider>(
      id: 'onboarding',
      label: 'Destaque de Benefício',
      caption: 'Banner promocional em fluxo de assinatura.',
      contextBuilder: (context, component) {
        return StorybookSurfaceCard(child: component);
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: '3 slides com overlay',
      description: 'Carrossel completo com título, subtítulo e auto-play.',
    ),
    DocumentationStorybookScenario(
      name: 'Somente título',
      description: 'Overlay apenas com headline.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem overlay',
      description: 'Slides puros sem gradiente scrim.',
    ),
    DocumentationStorybookScenario(
      name: 'Slide único',
      description: 'Banner estático sem indicadores de ponto.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrCarouselSlider> spec,
  ) {
    return _CarouselStorybookView(spec: spec);
  }
}

class _CarouselStorybookView extends StatefulWidget {
  const _CarouselStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrCarouselSlider> spec;

  @override
  Storybook<_CarouselStorybookView> createState() =>
      _CarouselStorybookViewState();
}

class _CarouselStorybookViewState extends Storybook<_CarouselStorybookView>
    with TrStorybookThemeMixin<_CarouselStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrCarouselSlider>>
  _presentationContext = ValueNotifier(widget.spec.contexts.first);

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: trStorybookFmTheme(TrTheme.light()),
          dark: trStorybookFmTheme(TrTheme.dark()),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _presentationContext.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = <AttributeModel>[
    AttributeModel(
      name: 'headline',
      type: 'String?',
      description: 'Título principal sobre o gradiente scrim.',
      selectedValue: VariableOption(value: 'Coleção Inverno 2026'),
      builders: _carouselBuildersAll,
    ),
    AttributeModel(
      name: 'subhead',
      type: 'String?',
      description: 'Subtítulo complementar abaixo do headline.',
      selectedValue: VariableOption(
        value: 'Frete grátis em pedidos acima de R\$ 199',
      ),
      builders: _carouselBuildersAll,
    ),
    AttributeModel(
      name: 'singleSlide',
      type: 'bool',
      description: 'Exibe apenas 1 slide (desativa auto-play e pontos).',
      selectedValue: VariableOption(value: false),
      builders: _carouselBuildersAll,
    ),
  ];

  @override
  String get title => 'TrCarouselSlider';

  @override
  String get description =>
      'Carrossel de destaques com paginação infinita, auto-play e overlay.';

  @override
  String get nameObjectInDisplay => 'TrCarouselSlider';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() => _previewTheme = null);
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyScenario(int index) {
    switch (index) {
      case 0:
        _setAttribute('headline', 'Coleção Inverno 2026');
        _setAttribute('subhead', 'Frete grátis em pedidos acima de R\$ 199');
        _setAttribute('singleSlide', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('headline', 'Semana do Consumidor');
        _setAttribute('subhead', '');
        _setAttribute('singleSlide', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('headline', '');
        _setAttribute('subhead', '');
        _setAttribute('singleSlide', false);
        _presentationContext.value = widget.spec.contexts[1];
      default:
        _setAttribute('headline', 'Clube Trama+');
        _setAttribute('subhead', 'Benefícios exclusivos em todos os pedidos');
        _setAttribute('singleSlide', true);
        _presentationContext.value = widget.spec.contexts[2];
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrCarouselSlider.',
      presets: <StorybookQuickPreset>[
        for (var i = 0; i < widget.spec.scenarios.length; i++)
          StorybookQuickPreset(
            label: widget.spec.scenarios[i].name,
            onTap: () => _applyScenario(i),
          ),
      ],
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final headline = _knob<String>('headline') ?? '';
    final subhead = _knob<String>('subhead') ?? '';
    final singleSlide = _knob<bool>('singleSlide') ?? false;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrCarouselSlider>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final ds = TrTheme.of(context);
        final allSlides = <Widget>[
          ColoredBox(color: ds.colors.primary),
          ColoredBox(color: ds.colors.secondary),
          ColoredBox(color: ds.colors.tertiary),
        ];
        final component = TrCarouselSlider(
          key: ValueKey<bool>(singleSlide),
          headline: headline.isEmpty ? null : headline,
          subhead: subhead.isEmpty ? null : subhead,
          items: singleSlide ? [allSlides.first] : allSlides,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
