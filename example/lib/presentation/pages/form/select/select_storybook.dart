import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _selectBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrSelect] no preview interativo.
enum SelectPresentationContext {
  language(
    label: 'Linguagem',
    caption: 'Lista plana curta para escolha de linguagem principal.',
  ),
  country(
    label: 'País',
    caption: 'Lista pesquisável de países em um formulário de endereço.',
  ),
  category(
    label: 'Categoria',
    caption: 'Seções agrupadas de categorias de produtos.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do dropdown sobre superfície neutra.',
  );

  const SelectPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _SelectQuickPreset {
  const _SelectQuickPreset({
    required this.title,
    required this.clearable,
    required this.enabled,
    required this.context,
  });

  final String title;
  final bool clearable;
  final bool enabled;
  final SelectPresentationContext context;
}

const _quickPresets = <_SelectQuickPreset>[
  _SelectQuickPreset(
    title: 'Linguagem',
    clearable: true,
    enabled: true,
    context: SelectPresentationContext.language,
  ),
  _SelectQuickPreset(
    title: 'País (busca)',
    clearable: true,
    enabled: true,
    context: SelectPresentationContext.country,
  ),
  _SelectQuickPreset(
    title: 'Categoria',
    clearable: false,
    enabled: true,
    context: SelectPresentationContext.category,
  ),
  _SelectQuickPreset(
    title: 'Desabilitado',
    clearable: false,
    enabled: false,
    context: SelectPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildSelectAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'clearable',
      type: 'bool',
      description: 'Exibe botão de limpar quando há seleção.',
      selectedValue: VariableOption(value: true),
      builders: _selectBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o componente.',
      selectedValue: VariableOption(value: true),
      builders: _selectBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrSelect].
class SelectStorybookPage extends StatefulWidget {
  /// Cria uma [SelectStorybookPage].
  const SelectStorybookPage({super.key});

  @override
  Storybook<SelectStorybookPage> createState() => _SelectStorybookPageState();
}

class _SelectStorybookPageState extends Storybook<SelectStorybookPage>
    with TrStorybookThemeMixin<SelectStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<SelectPresentationContext> _presentationContext =
      ValueNotifier<SelectPresentationContext>(
        SelectPresentationContext.language,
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
  late final List<AttributeModel> attributes = _buildSelectAttributes();

  @override
  String get title => 'TrSelect';

  @override
  String get description =>
      'Dropdown de seleção única com busca opcional, seções agrupadas e '
      'overlay ancorado. Alterne contextos reais e inspecione estados.';

  @override
  String get nameObjectInDisplay => 'TrSelect';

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

  void _applyQuickPreset(_SelectQuickPreset preset) {
    _setAttribute('clearable', preset.clearable);
    _setAttribute('enabled', preset.enabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica limpeza, habilitação e contexto de dados.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, SelectPresentationContext context) {
    final clearable = _knob<bool>('clearable') ?? true;
    final enabled = _knob<bool>('enabled') ?? true;

    if (context == SelectPresentationContext.language) {
      return StorybookSurfaceCard(
        child: TrSelect<String>(
          initialValue: 'Dart',
          label: const Text('Linguagem principal'),
          clearable: clearable,
          enabled: enabled,
          options: const <TrSelectOption<String>>[
            TrSelectOption<String>(value: 'Dart', label: 'Dart'),
            TrSelectOption<String>(value: 'Kotlin', label: 'Kotlin'),
            TrSelectOption<String>(value: 'Swift', label: 'Swift'),
          ],
          onChanged: (_) {},
        ),
      );
    }

    return StorybookSurfaceCard(
      child: TrSelect<String>.search(
        label: const Text('Seleção'),
        placeholder: 'Selecione uma opção',
        clearable: clearable,
        enabled: enabled,
        sections: const <TrSelectSection<String>>[
          TrSelectSection<String>(
            label: 'Sugestões',
            options: <TrSelectOption<String>>[
              TrSelectOption<String>(value: 'A', label: 'Opção A'),
              TrSelectOption<String>(value: 'B', label: 'Opção B'),
            ],
          ),
        ],
        onChanged: (_) {},
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<SelectPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: SelectPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
