import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _sliderBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrSlider] no preview interativo.
enum SliderPresentationContext {
  volume(
    label: 'Volume',
    caption: 'Controle de volume de áudio com passos definidos.',
  ),
  brightness(
    label: 'Brilho',
    caption: 'Ajuste contínuo de brilho de tela.',
  ),
  budget(
    label: 'Orçamento',
    caption: 'Seleção de faixa de valor em um filtro.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do controle sobre superfície neutra.',
  );

  const SliderPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _SliderQuickPreset {
  const _SliderQuickPreset({
    required this.title,
    required this.showMarks,
    required this.enabled,
    required this.context,
  });

  final String title;
  final bool showMarks;
  final bool enabled;
  final SliderPresentationContext context;
}

const _quickPresets = <_SliderQuickPreset>[
  _SliderQuickPreset(
    title: 'Volume (marks)',
    showMarks: true,
    enabled: true,
    context: SliderPresentationContext.volume,
  ),
  _SliderQuickPreset(
    title: 'Contínuo',
    showMarks: false,
    enabled: true,
    context: SliderPresentationContext.brightness,
  ),
  _SliderQuickPreset(
    title: 'Desabilitado',
    showMarks: true,
    enabled: false,
    context: SliderPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildSliderAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'showMarks',
      type: 'bool',
      description: 'Exibe marcas nos pontos de passo.',
      selectedValue: VariableOption(value: true),
      builders: _sliderBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o controle.',
      selectedValue: VariableOption(value: true),
      builders: _sliderBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrSlider].
class SliderStorybookPage extends StatefulWidget {
  /// Cria uma [SliderStorybookPage].
  const SliderStorybookPage({super.key});

  @override
  Storybook<SliderStorybookPage> createState() => _SliderStorybookPageState();
}

class _SliderStorybookPageState extends Storybook<SliderStorybookPage>
    with TrStorybookThemeMixin<SliderStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<SliderPresentationContext> _presentationContext =
      ValueNotifier<SliderPresentationContext>(
        SliderPresentationContext.volume,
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
  late final List<AttributeModel> attributes = _buildSliderAttributes();

  @override
  String get title => 'TrSlider';

  @override
  String get description =>
      'Controle deslizante contínuo ou com passos, clamp estrito em [min..max] '
      'e suporte a teclado. Alterne contextos reais e inspecione estados.';

  @override
  String get nameObjectInDisplay => 'TrSlider';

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
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyQuickPreset(_SliderQuickPreset preset) {
    _setAttribute('showMarks', preset.showMarks);
    _setAttribute('enabled', preset.enabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica marcas de passo e habilitação.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, SliderPresentationContext context) {
    final label = switch (context) {
      SliderPresentationContext.volume => 'Volume',
      SliderPresentationContext.brightness => 'Brilho',
      SliderPresentationContext.budget => 'Orçamento',
      SliderPresentationContext.standalone => 'Valor',
    };
    final showMarks = _knob<bool>('showMarks') ?? true;
    return StorybookSurfaceCard(
      child: TrSlider(
        value: 40,
        min: 0,
        max: 100,
        step: showMarks ? 25 : null,
        marks: showMarks ? const <double>[0, 25, 50, 75, 100] : null,
        enabled: _knob<bool>('enabled') ?? true,
        label: Text(label),
        semanticsLabel: label,
        onChanged: (_) {},
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<SliderPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: SliderPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
