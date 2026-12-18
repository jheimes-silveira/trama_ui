import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _sliderBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrSlider`.
final class SliderStorybook extends ComponentStorybookTab<TrSlider> {
  /// Cria uma [SliderStorybook].
  const SliderStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrSlider>> get contexts => [
    DocumentationStorybookContext<TrSlider>(
      id: 'filter',
      label: 'Filtro de Busca',
      caption: 'Ajuste de raio de distância em painel lateral.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrSlider>(
      id: 'audio',
      label: 'Controle de Áudio',
      caption: 'Regulagem de volume em player de mídia.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrSlider>(
      id: 'quota',
      label: 'Alocação de Recursos',
      caption: 'Definição de limite em painel administrativo.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão (50%)',
      description: 'Slider contínuo habilitado.',
    ),
    DocumentationStorybookScenario(
      name: 'Com marcas',
      description: 'Passos discretos de 25 com marcas visíveis.',
    ),
    DocumentationStorybookScenario(
      name: 'Com erro',
      description: 'Exibe alerta de validação.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Controle somente leitura.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrSlider> spec,
  ) {
    return _SliderStorybookView(spec: spec);
  }
}

class _SliderStorybookView extends StatefulWidget {
  const _SliderStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrSlider> spec;

  @override
  Storybook<_SliderStorybookView> createState() => _SliderStorybookViewState();
}

class _SliderStorybookViewState extends Storybook<_SliderStorybookView>
    with TrStorybookThemeMixin<_SliderStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrSlider>>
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
      name: 'value',
      type: 'double',
      description: 'Valor atual entre 0 e 100.',
      selectedValue: VariableOption(value: 50.0),
      builders: _sliderBuildersAll,
    ),
    AttributeModel(
      name: 'showMarks',
      type: 'bool',
      description: 'Exibe marcas de passo de 25 em 25.',
      selectedValue: VariableOption(value: false),
      builders: _sliderBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita interação.',
      selectedValue: VariableOption(value: true),
      builders: _sliderBuildersAll,
    ),
    AttributeModel(
      name: 'hasError',
      type: 'bool',
      description: 'Exibe mensagem de erro.',
      selectedValue: VariableOption(value: false),
      builders: _sliderBuildersAll,
    ),
  ];

  @override
  String get title => 'TrSlider';

  @override
  String get description =>
      'Controle deslizante contínuo ou discreto com marcas e suporte a teclado.';

  @override
  String get nameObjectInDisplay => 'TrSlider';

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
        _setAttribute('value', 50.0);
        _setAttribute('showMarks', false);
        _setAttribute('enabled', true);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('value', 75.0);
        _setAttribute('showMarks', true);
        _setAttribute('enabled', true);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('value', 90.0);
        _setAttribute('showMarks', true);
        _setAttribute('enabled', true);
        _setAttribute('hasError', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('value', 40.0);
        _setAttribute('showMarks', false);
        _setAttribute('enabled', false);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrSlider.',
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
    final value = (_knob<double>('value') ?? 50.0).clamp(0.0, 100.0);
    final showMarks = _knob<bool>('showMarks') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;
    final hasError = _knob<bool>('hasError') ?? false;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrSlider>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrSlider(
          value: value,
          min: 0,
          max: 100,
          step: showMarks ? 25 : null,
          marks: showMarks ? const [0, 25, 50, 75, 100] : null,
          enabled: enabled,
          label: Text('Valor selecionado: ${value.round()}%'),
          error: hasError ? const Text('Limite recomendado excedido') : null,
          onChanged: enabled
              ? (next) {
                  _setAttribute('value', next);
                  onUpdateAttributes(attributes);
                  setState(() {});
                }
              : null,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
