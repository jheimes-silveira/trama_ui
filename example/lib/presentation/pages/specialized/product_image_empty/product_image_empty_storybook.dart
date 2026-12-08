import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _emptyBuildersAll = <String>[''];

/// Proporções disponíveis para a área reservada da imagem.
enum ProductImageEmptyAspect {
  square(label: 'Quadrado'),
  portrait(label: 'Retrato'),
  banner(label: 'Banner');

  const ProductImageEmptyAspect({required this.label});

  final String label;

  double get width {
    switch (this) {
      case square:
      case portrait:
        return 180;
      case banner:
        return double.infinity;
    }
  }

  double get height {
    switch (this) {
      case square:
        return 180;
      case portrait:
        return 240;
      case banner:
        return 120;
    }
  }
}

/// Contextos reais de apresentação do [TrProductImageEmpty] no preview.
enum ProductImageEmptyPresentationContext {
  productGrid(
    label: 'Grade',
    caption: 'Espaço reservado no card da grade de produtos.',
  ),
  productDetail(
    label: 'Ficha',
    caption: 'Imagem principal ausente na página do produto.',
  ),
  banner(
    label: 'Banner',
    caption: 'Faixa larga de destaque sem imagem.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Empty state sobre superfície neutra para inspeção.',
  );

  const ProductImageEmptyPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _ProductImageEmptyQuickPreset {
  const _ProductImageEmptyQuickPreset({
    required this.title,
    required this.aspect,
    required this.context,
  });

  final String title;
  final ProductImageEmptyAspect aspect;
  final ProductImageEmptyPresentationContext context;
}

const _quickPresets = <_ProductImageEmptyQuickPreset>[
  _ProductImageEmptyQuickPreset(
    title: 'Grade',
    aspect: ProductImageEmptyAspect.square,
    context: ProductImageEmptyPresentationContext.productGrid,
  ),
  _ProductImageEmptyQuickPreset(
    title: 'Ficha',
    aspect: ProductImageEmptyAspect.portrait,
    context: ProductImageEmptyPresentationContext.productDetail,
  ),
  _ProductImageEmptyQuickPreset(
    title: 'Banner',
    aspect: ProductImageEmptyAspect.banner,
    context: ProductImageEmptyPresentationContext.banner,
  ),
];

List<AttributeModel> _buildProductImageEmptyAttributes() {
  return <AttributeModel>[
    AttributeModel.enumType(
      name: 'aspect',
      description: 'Proporção da área reservada.',
      selectedValue: ProductImageEmptyAspect.square,
      values: ProductImageEmptyAspect.values,
      builders: _emptyBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrProductImageEmpty].
class ProductImageEmptyStorybookPage extends StatefulWidget {
  /// Cria uma [ProductImageEmptyStorybookPage].
  const ProductImageEmptyStorybookPage({super.key});

  @override
  Storybook<ProductImageEmptyStorybookPage> createState() =>
      _ProductImageEmptyStorybookPageState();
}

class _ProductImageEmptyStorybookPageState
    extends Storybook<ProductImageEmptyStorybookPage>
    with TrStorybookThemeMixin<ProductImageEmptyStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<ProductImageEmptyPresentationContext>
      _presentationContext =
      ValueNotifier<ProductImageEmptyPresentationContext>(
        ProductImageEmptyPresentationContext.productGrid,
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
  late final List<AttributeModel> attributes =
      _buildProductImageEmptyAttributes();

  @override
  String get title => 'TrProductImageEmpty';

  @override
  String get description =>
      'Ilustração de empty state para produtos sem imagem ou com falha de '
      'carregamento, com fallback para ícone quando o asset não está disponível.';

  @override
  String get nameObjectInDisplay => 'TrProductImageEmpty';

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

  void _applyQuickPreset(_ProductImageEmptyQuickPreset preset) {
    _setAttribute('aspect', preset.aspect);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica proporções reais de grade, ficha e banner.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, ProductImageEmptyPresentationContext context) {
    final aspect =
        _knob<ProductImageEmptyAspect>('aspect') ??
        ProductImageEmptyAspect.square;

    return StorybookSurfaceCard(
      child: Center(
        child: SizedBox(
          width: aspect == ProductImageEmptyAspect.banner
              ? double.infinity
              : aspect.width,
          height: aspect.height,
          child: const TrProductImageEmpty(),
        ),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<ProductImageEmptyPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: ProductImageEmptyPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
