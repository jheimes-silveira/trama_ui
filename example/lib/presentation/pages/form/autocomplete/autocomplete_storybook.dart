import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _autocompleteBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrAutocomplete] no preview.
enum AutocompletePresentationContext {
  cities(
    label: 'Cidades',
    caption: 'Busca de destino em um fluxo de reserva de viagens.',
  ),
  tags(
    label: 'Tags',
    caption: 'Seleção de uma tag existente em um editor de conteúdo.',
  ),
  products(
    label: 'Produtos',
    caption: 'Busca de produto em um catálogo de e-commerce.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do campo sobre superfície neutra.',
  );

  const AutocompletePresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _AutocompleteQuickPreset {
  const _AutocompleteQuickPreset({
    required this.title,
    required this.clearable,
    required this.enabled,
    required this.openOnFocus,
    required this.context,
  });

  final String title;
  final bool clearable;
  final bool enabled;
  final bool openOnFocus;
  final AutocompletePresentationContext context;
}

const _quickPresets = <_AutocompleteQuickPreset>[
  _AutocompleteQuickPreset(
    title: 'Destino',
    clearable: true,
    enabled: true,
    openOnFocus: false,
    context: AutocompletePresentationContext.cities,
  ),
  _AutocompleteQuickPreset(
    title: 'Abrir ao focar',
    clearable: true,
    enabled: true,
    openOnFocus: true,
    context: AutocompletePresentationContext.tags,
  ),
  _AutocompleteQuickPreset(
    title: 'Catálogo',
    clearable: true,
    enabled: true,
    openOnFocus: false,
    context: AutocompletePresentationContext.products,
  ),
  _AutocompleteQuickPreset(
    title: 'Desabilitado',
    clearable: false,
    enabled: false,
    openOnFocus: false,
    context: AutocompletePresentationContext.standalone,
  ),
];

const _cities = <String>['São Paulo', 'Rio de Janeiro', 'Belo Horizonte'];
const _tags = <String>['flutter', 'dart', 'design-system'];
const _products = <String>['Notebook Pro', 'Monitor 4K', 'Teclado Mecânico'];

List<AttributeModel> _buildAutocompleteAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'clearable',
      type: 'bool',
      description: 'Exibe botão de limpar quando há texto.',
      selectedValue: VariableOption(value: true),
      builders: _autocompleteBuildersAll,
    ),
    AttributeModel(
      name: 'openOnFocus',
      type: 'bool',
      description: 'Abre as sugestões assim que o campo recebe foco.',
      selectedValue: VariableOption(value: false),
      builders: _autocompleteBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o campo.',
      selectedValue: VariableOption(value: true),
      builders: _autocompleteBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrAutocomplete].
class AutocompleteStorybookPage extends StatefulWidget {
  /// Cria uma [AutocompleteStorybookPage].
  const AutocompleteStorybookPage({super.key});

  @override
  Storybook<AutocompleteStorybookPage> createState() =>
      _AutocompleteStorybookPageState();
}

class _AutocompleteStorybookPageState
    extends Storybook<AutocompleteStorybookPage>
    with TrStorybookThemeMixin<AutocompleteStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<AutocompletePresentationContext> _presentationContext =
      ValueNotifier<AutocompletePresentationContext>(
        AutocompletePresentationContext.cities,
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
  late final List<AttributeModel> attributes = _buildAutocompleteAttributes();

  @override
  String get title => 'TrAutocomplete';

  @override
  String get description =>
      'Campo de texto com sugestões filtradas em tempo real, navegação por '
      'teclado e estados vazios localizados. Alterne contextos reais.';

  @override
  String get nameObjectInDisplay => 'TrAutocomplete';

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

  void _applyQuickPreset(_AutocompleteQuickPreset preset) {
    _setAttribute('clearable', preset.clearable);
    _setAttribute('enabled', preset.enabled);
    _setAttribute('openOnFocus', preset.openOnFocus);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica combinações de limpeza, foco e contexto.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  List<String> _optionsFor(AutocompletePresentationContext context) {
    return switch (context) {
      AutocompletePresentationContext.cities => _cities,
      AutocompletePresentationContext.tags => _tags,
      AutocompletePresentationContext.products => _products,
      AutocompletePresentationContext.standalone => _tags,
    };
  }

  Widget _buildStage(TrTheme ds, AutocompletePresentationContext context) {
    return StorybookSurfaceCard(
      child: TrAutocomplete(
        options: _optionsFor(context),
        label: const Text('Sugestões'),
        hint: 'Digite para filtrar...',
        clearable: _knob<bool>('clearable') ?? true,
        enabled: _knob<bool>('enabled') ?? true,
        openOnFocus: _knob<bool>('openOnFocus') ?? false,
        onSelected: (_) {},
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<AutocompletePresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: AutocompletePresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
