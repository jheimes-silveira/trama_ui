import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _multiSelectBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrMultiSelect] no preview interativo.
enum MultiSelectPresentationContext {
  skills(
    label: 'Habilidades',
    caption: 'Lista plana de habilidades com chips removíveis.',
  ),
  stack(
    label: 'Stack',
    caption: 'Seleção limitada de tecnologias com máximo definido.',
  ),
  grouped(
    label: 'Categorias',
    caption: 'Seções agrupadas com busca em um catálogo.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do componente sobre superfície neutra.',
  );

  const MultiSelectPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _MultiSelectQuickPreset {
  const _MultiSelectQuickPreset({
    required this.title,
    required this.clearable,
    required this.enabled,
    required this.context,
  });

  final String title;
  final bool clearable;
  final bool enabled;
  final MultiSelectPresentationContext context;
}

const _quickPresets = <_MultiSelectQuickPreset>[
  _MultiSelectQuickPreset(
    title: 'Habilidades',
    clearable: true,
    enabled: true,
    context: MultiSelectPresentationContext.skills,
  ),
  _MultiSelectQuickPreset(
    title: 'Stack (máx. 2)',
    clearable: true,
    enabled: true,
    context: MultiSelectPresentationContext.stack,
  ),
  _MultiSelectQuickPreset(
    title: 'Categorias',
    clearable: true,
    enabled: true,
    context: MultiSelectPresentationContext.grouped,
  ),
  _MultiSelectQuickPreset(
    title: 'Desabilitado',
    clearable: false,
    enabled: false,
    context: MultiSelectPresentationContext.standalone,
  ),
];

const _options = <TrSelectOption<String>>[
  TrSelectOption<String>(value: 'Dart', label: 'Dart'),
  TrSelectOption<String>(value: 'Flutter', label: 'Flutter'),
  TrSelectOption<String>(value: 'Kotlin', label: 'Kotlin'),
];

const _sections = <TrSelectSection<String>>[
  TrSelectSection<String>(
    label: 'Linguagens',
    options: <TrSelectOption<String>>[
      TrSelectOption<String>(value: 'Dart', label: 'Dart'),
      TrSelectOption<String>(value: 'Kotlin', label: 'Kotlin'),
    ],
  ),
  TrSelectSection<String>(
    label: 'Frameworks',
    options: <TrSelectOption<String>>[
      TrSelectOption<String>(value: 'Flutter', label: 'Flutter'),
      TrSelectOption<String>(value: 'Compose', label: 'Compose'),
    ],
  ),
];

List<AttributeModel> _buildMultiSelectAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'clearable',
      type: 'bool',
      description: 'Exibe botão de limpar todas as seleções.',
      selectedValue: VariableOption(value: true),
      builders: _multiSelectBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o componente.',
      selectedValue: VariableOption(value: true),
      builders: _multiSelectBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrMultiSelect].
class MultiSelectStorybookPage extends StatefulWidget {
  /// Cria uma [MultiSelectStorybookPage].
  const MultiSelectStorybookPage({super.key});

  @override
  Storybook<MultiSelectStorybookPage> createState() =>
      _MultiSelectStorybookPageState();
}

class _MultiSelectStorybookPageState extends Storybook<MultiSelectStorybookPage>
    with TrStorybookThemeMixin<MultiSelectStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<MultiSelectPresentationContext> _presentationContext =
      ValueNotifier<MultiSelectPresentationContext>(
        MultiSelectPresentationContext.skills,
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
  late final List<AttributeModel> attributes = _buildMultiSelectAttributes();

  @override
  String get title => 'TrMultiSelect';

  @override
  String get description =>
      'Seleção múltipla com chips removíveis, busca e seções agrupadas. '
      'Alterne contextos reais e inspecione estados.';

  @override
  String get nameObjectInDisplay => 'TrMultiSelect';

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

  void _applyQuickPreset(_MultiSelectQuickPreset preset) {
    _setAttribute('clearable', preset.clearable);
    _setAttribute('enabled', preset.enabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica limite, limpeza e contexto de dados.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, MultiSelectPresentationContext context) {
    final clearable = _knob<bool>('clearable') ?? true;
    final enabled = _knob<bool>('enabled') ?? true;

    if (context == MultiSelectPresentationContext.grouped) {
      return StorybookSurfaceCard(
        child: TrMultiSelect<String>.search(
          label: const Text('Categorias'),
          placeholder: 'Busque ou navegue pelas seções',
          clearable: clearable,
          enabled: enabled,
          sections: _sections,
          onChanged: (_) {},
        ),
      );
    }

    return StorybookSurfaceCard(
      child: TrMultiSelect<String>(
        initialValue: const <String>{'Dart'},
        label: const Text('Habilidades'),
        max: context == MultiSelectPresentationContext.stack ? 2 : null,
        clearable: clearable,
        enabled: enabled,
        options: _options,
        onChanged: (_) {},
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<MultiSelectPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: MultiSelectPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
