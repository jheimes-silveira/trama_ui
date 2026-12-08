import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';
import 'fading_network_product_image_safe_preview.dart';

const _fadingBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrFadingNetworkProductImage] no preview.
enum FadingNetworkProductImagePresentationContext {
  grid(
    label: 'Grade',
    caption: 'Imagem quadrada no card da grade de produtos.',
  ),
  detail(
    label: 'Ficha',
    caption: 'Imagem grande na página do produto.',
  ),
  banner(
    label: 'Banner',
    caption: 'Faixa larga de destaque com imagem.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Fallback visual sobre superfície neutra para inspeção.',
  );

  const FadingNetworkProductImagePresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _FadingQuickPreset {
  const _FadingQuickPreset({
    required this.title,
    required this.fit,
    required this.state,
    required this.context,
  });

  final String title;
  final BoxFit fit;
  final ProductImageFadeState state;
  final FadingNetworkProductImagePresentationContext context;
}

const _quickPresets = <_FadingQuickPreset>[
  _FadingQuickPreset(
    title: 'Carregada',
    fit: BoxFit.cover,
    state: ProductImageFadeState.loaded,
    context: FadingNetworkProductImagePresentationContext.grid,
  ),
  _FadingQuickPreset(
    title: 'Carregando',
    fit: BoxFit.contain,
    state: ProductImageFadeState.loading,
    context: FadingNetworkProductImagePresentationContext.detail,
  ),
  _FadingQuickPreset(
    title: 'Erro',
    fit: BoxFit.contain,
    state: ProductImageFadeState.error,
    context: FadingNetworkProductImagePresentationContext.banner,
  ),
];

List<AttributeModel> _buildFadingAttributes() {
  return <AttributeModel>[
    AttributeModel.enumType(
      name: 'state',
      description: 'Estado de carregamento simulado.',
      selectedValue: ProductImageFadeState.loaded,
      values: ProductImageFadeState.values,
      builders: _fadingBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'fit',
      description: 'Encaixe da imagem na área.',
      selectedValue: BoxFit.cover,
      values: const <BoxFit>[BoxFit.cover, BoxFit.contain, BoxFit.fill],
      builders: _fadingBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrFadingNetworkProductImage].
///
/// Em ambientes sem rede (headless/preview), exibe o fallback visual seguro
/// [FadingNetworkProductImageSafePreview] em vez de acessar a rede.
class FadingNetworkProductImageStorybookPage extends StatefulWidget {
  /// Cria uma [FadingNetworkProductImageStorybookPage].
  const FadingNetworkProductImageStorybookPage({super.key});

  @override
  Storybook<FadingNetworkProductImageStorybookPage> createState() =>
      _FadingNetworkProductImageStorybookPageState();
}

class _FadingNetworkProductImageStorybookPageState
    extends Storybook<FadingNetworkProductImageStorybookPage>
    with TrStorybookThemeMixin<FadingNetworkProductImageStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<FadingNetworkProductImagePresentationContext>
      _presentationContext =
      ValueNotifier<FadingNetworkProductImagePresentationContext>(
        FadingNetworkProductImagePresentationContext.grid,
      );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: TrTheme.light(),
          dark: TrTheme.dark(),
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
  late final List<AttributeModel> attributes = _buildFadingAttributes();

  @override
  String get title => 'TrFadingNetworkProductImage';

  @override
  String get description =>
      'Imagem de produto carregada da rede com fade-in. Requer rede; neste '
      'preview é exibido um fallback visual seguro.';

  @override
  String get nameObjectInDisplay => 'TrFadingNetworkProductImage';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = multipleThemeSettings.selectedThemes.currentTheme();
    });
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    if (value is Enum) {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: '$value',
        textInSelectedOptions: value.name,
      );
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_FadingQuickPreset preset) {
    _setAttribute('state', preset.state);
    _setAttribute('fit', preset.fit);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica estados de rede e encaixes reais.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(
    TrTheme ds,
    FadingNetworkProductImagePresentationContext context,
  ) {
    final state =
        _knob<ProductImageFadeState>('state') ?? ProductImageFadeState.loaded;
    final fit = _knob<BoxFit>('fit') ?? BoxFit.cover;

    final double width;
    final double height;
    switch (context) {
      case FadingNetworkProductImagePresentationContext.grid:
        width = 220;
        height = 220;
      case FadingNetworkProductImagePresentationContext.detail:
        width = 260;
        height = 340;
      case FadingNetworkProductImagePresentationContext.banner:
        width = double.infinity;
        height = 160;
      case FadingNetworkProductImagePresentationContext.standalone:
        width = 260;
        height = 200;
    }

    return StorybookSurfaceCard(
      child: Center(
        child: SizedBox(
          width: width,
          height: height,
          child: FadingNetworkProductImageSafePreview(
            width: width,
            height: height,
            fit: fit,
            state: state,
          ),
        ),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<FadingNetworkProductImagePresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: FadingNetworkProductImagePresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
