import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _carouselBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrCarouselSlider] no preview.
enum CarouselPresentationContext {
  onboarding(
    label: 'Onboarding',
    caption: 'Banners de boas-vindas com overlay de texto.',
  ),
  productHighlight(
    label: 'Destaque de produto',
    caption: 'Banners promocionais com múltiplos slides.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Slide único sobre superfície neutra para inspeção.',
  );

  const CarouselPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _CarouselQuickPreset {
  const _CarouselQuickPreset({
    required this.title,
    required this.itemCount,
    required this.showOverlay,
    required this.context,
  });

  final String title;
  final int itemCount;
  final bool showOverlay;
  final CarouselPresentationContext context;
}

const _quickPresets = <_CarouselQuickPreset>[
  _CarouselQuickPreset(
    title: 'Slide único',
    itemCount: 1,
    showOverlay: false,
    context: CarouselPresentationContext.standalone,
  ),
  _CarouselQuickPreset(
    title: 'Onboarding (3)',
    itemCount: 3,
    showOverlay: true,
    context: CarouselPresentationContext.onboarding,
  ),
  _CarouselQuickPreset(
    title: 'Promoção (2)',
    itemCount: 2,
    showOverlay: false,
    context: CarouselPresentationContext.productHighlight,
  ),
];

List<AttributeModel> _buildCarouselAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'showOverlay',
      type: 'bool',
      description: 'Exibe headline e subhead sobre os itens.',
      selectedValue: VariableOption(value: true),
      builders: _carouselBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrCarouselSlider].
class CarouselStorybookPage extends StatefulWidget {
  /// Cria uma [CarouselStorybookPage].
  const CarouselStorybookPage({super.key});

  @override
  Storybook<CarouselStorybookPage> createState() =>
      _CarouselStorybookPageState();
}

class _CarouselStorybookPageState extends Storybook<CarouselStorybookPage>
    with TrStorybookThemeMixin<CarouselStorybookPage> {
  ThemeData? _previewTheme;
  int _itemCount = 3;

  final ValueNotifier<CarouselPresentationContext> _presentationContext =
      ValueNotifier<CarouselPresentationContext>(
        CarouselPresentationContext.onboarding,
      );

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
  late final List<AttributeModel> attributes = _buildCarouselAttributes();

  @override
  String get title => 'TrCarouselSlider';

  @override
  String get description =>
      'Carrossel de banners com auto-play condicional, overlay de texto e '
      'indicador de dots. Alterne quantidade de itens e overlay.';

  @override
  String get nameObjectInDisplay => 'TrCarouselSlider';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = null;
    });
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyQuickPreset(_CarouselQuickPreset preset) {
    _setAttribute('showOverlay', preset.showOverlay);
    setState(() => _itemCount = preset.itemCount);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica quantidades de slide e overlays reais.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  List<Widget> _banners(TrTheme ds) {
    final colors = <Color>[
      ds.colors.primaryContainer,
      ds.colors.secondaryContainer,
      ds.colors.tertiaryContainer,
    ];
    final onColors = <Color>[
      ds.colors.onPrimaryContainer,
      ds.colors.onSecondaryContainer,
      ds.colors.onTertiaryContainer,
    ];
    return List<Widget>.generate(_itemCount, (index) {
      return Container(
        color: colors[index % colors.length],
        alignment: Alignment.center,
        child: TrIcon(
          const <TrIconData>[
            TrIcons.image,
            TrIcons.images,
            TrIcons.slideshow,
          ][index % 3],
          size: 56,
          color: onColors[index % onColors.length],
        ),
      );
    });
  }

  Widget _buildStage(TrTheme ds, CarouselPresentationContext context) {
    final showOverlay = _knob<bool>('showOverlay') ?? false;
    return StorybookSurfaceCard(
      child: TrCarouselSlider(
        key: ValueKey<String>('carousel-$_itemCount-$showOverlay'),
        headline: showOverlay ? 'Bem-vindo ao Trama UI' : null,
        subhead: showOverlay ? 'Gestão contábil inteligente' : null,
        items: _banners(ds),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<CarouselPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: CarouselPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
