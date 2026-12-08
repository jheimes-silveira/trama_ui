import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _chosenBuildersAll = <String>[''];

/// Contextos reais de apresentação do `TrChosen` no preview interativo.
enum ChosenPresentationContext {
  single(
    label: 'Seleção única',
    caption: 'Escolha de um país em um formulário de endereço.',
  ),
  multiple(
    label: 'Seleção múltipla',
    caption: 'Seleção de tecnologias com limite de itens.',
  ),
  grouped(
    label: 'Grupos',
    caption: 'Opções agrupadas por categoria.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do componente sobre superfície neutra.',
  );

  const ChosenPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _ChosenQuickPreset {
  const _ChosenQuickPreset({
    required this.title,
    required this.allowClear,
    required this.disabled,
    required this.context,
  });

  final String title;
  final bool allowClear;
  final bool disabled;
  final ChosenPresentationContext context;
}

const _quickPresets = <_ChosenQuickPreset>[
  _ChosenQuickPreset(
    title: 'País',
    allowClear: true,
    disabled: false,
    context: ChosenPresentationContext.single,
  ),
  _ChosenQuickPreset(
    title: 'Tecnologias',
    allowClear: false,
    disabled: false,
    context: ChosenPresentationContext.multiple,
  ),
  _ChosenQuickPreset(
    title: 'Grupos',
    allowClear: true,
    disabled: false,
    context: ChosenPresentationContext.grouped,
  ),
  _ChosenQuickPreset(
    title: 'Desabilitado',
    allowClear: false,
    disabled: true,
    context: ChosenPresentationContext.standalone,
  ),
];

const _countries = <TrChosenOption<String>>[
  TrChosenOption<String>(value: 'Brasil', label: 'Brasil'),
  TrChosenOption<String>(value: 'Argentina', label: 'Argentina'),
  TrChosenOption<String>(value: 'Chile', label: 'Chile'),
];

const _stack = <TrChosenOption<String>>[
  TrChosenOption<String>(value: 'Dart', label: 'Dart'),
  TrChosenOption<String>(value: 'Flutter', label: 'Flutter'),
  TrChosenOption<String>(value: 'Kotlin', label: 'Kotlin'),
];

const _grouped = <TrChosenOption<String>>[
  TrChosenOption<String>(
    value: 'languages',
    label: 'Linguagens',
    children: <TrChosenOption<String>>[
      TrChosenOption<String>(value: 'Dart', label: 'Dart'),
      TrChosenOption<String>(value: 'Kotlin', label: 'Kotlin'),
    ],
  ),
  TrChosenOption<String>(
    value: 'frameworks',
    label: 'Frameworks',
    children: <TrChosenOption<String>>[
      TrChosenOption<String>(value: 'Flutter', label: 'Flutter'),
      TrChosenOption<String>(value: 'Compose', label: 'Compose'),
    ],
  ),
];

List<AttributeModel> _buildChosenAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'allowClear',
      type: 'bool',
      description: 'Exibe botão de limpar quando há seleção (modo único).',
      selectedValue: VariableOption(value: true),
      builders: _chosenBuildersAll,
    ),
    AttributeModel(
      name: 'disabled',
      type: 'bool',
      description: 'Desabilita todo o componente.',
      selectedValue: VariableOption(value: false),
      builders: _chosenBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente `TrChosen`.
class ChosenStorybookPage extends StatefulWidget {
  /// Cria uma [ChosenStorybookPage].
  const ChosenStorybookPage({super.key});

  @override
  Storybook<ChosenStorybookPage> createState() => _ChosenStorybookPageState();
}

class _ChosenStorybookPageState extends Storybook<ChosenStorybookPage>
    with TrStorybookThemeMixin<ChosenStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<ChosenPresentationContext> _presentationContext =
      ValueNotifier<ChosenPresentationContext>(
        ChosenPresentationContext.single,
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
  late final List<AttributeModel> attributes = _buildChosenAttributes();

  @override
  String get title => 'TrChosen';

  @override
  String get description =>
      'Componente de seleção avançado com busca, seleção múltipla e opções '
      'agrupadas. Alterne contextos reais e inspecione estados.';

  @override
  String get nameObjectInDisplay => 'TrChosenSingle';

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

  void _applyQuickPreset(_ChosenQuickPreset preset) {
    _setAttribute('allowClear', preset.allowClear);
    _setAttribute('disabled', preset.disabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica modos de seleção, limpeza e contexto.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, ChosenPresentationContext context) {
    final allowClear = _knob<bool>('allowClear') ?? true;
    final disabled = _knob<bool>('disabled') ?? false;

    return switch (context) {
      ChosenPresentationContext.multiple => StorybookSurfaceCard(
        child: TrChosenMultiple<String>(
          options: _stack,
          values: const <String>['Dart'],
          maxSelectedOptions: 2,
          disabled: disabled,
          onChanged: (_) {},
        ),
      ),
      ChosenPresentationContext.grouped => StorybookSurfaceCard(
        child: TrChosenSingle<String>(
          options: _grouped,
          value: 'Dart',
          allowClear: allowClear,
          disabled: disabled,
          onChanged: (_) {},
        ),
      ),
      ChosenPresentationContext.standalone => StorybookSurfaceCard(
        child: TrChosenSingle<String>(
          options: _countries,
          value: 'Brasil',
          size: TrChosenSize.large,
          disabled: disabled,
          onChanged: (_) {},
        ),
      ),
      ChosenPresentationContext.single => StorybookSurfaceCard(
        child: TrChosenSingle<String>(
          options: _countries,
          value: 'Brasil',
          allowClear: allowClear,
          disabled: disabled,
          onChanged: (_) {},
        ),
      ),
    };
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<ChosenPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: ChosenPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
