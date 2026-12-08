import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _inputBuildersAll = <String>[''];

/// Contextos reais de apresentação do input (`TrTextField`) no preview.
enum InputPresentationContext {
  name(
    label: 'Nome',
    caption: 'Campo de texto genérico em um formulário de cadastro.',
  ),
  cpf(
    label: 'CPF',
    caption: 'Entrada de CPF com máscara brasileira.',
  ),
  password(
    label: 'Senha',
    caption: 'Campo de senha com alternância de visibilidade.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do campo sobre superfície neutra.',
  );

  const InputPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _InputQuickPreset {
  const _InputQuickPreset({
    required this.title,
    required this.clearable,
    required this.enabled,
    required this.context,
  });

  final String title;
  final bool clearable;
  final bool enabled;
  final InputPresentationContext context;
}

const _quickPresets = <_InputQuickPreset>[
  _InputQuickPreset(
    title: 'Nome',
    clearable: true,
    enabled: true,
    context: InputPresentationContext.name,
  ),
  _InputQuickPreset(
    title: 'CPF',
    clearable: true,
    enabled: true,
    context: InputPresentationContext.cpf,
  ),
  _InputQuickPreset(
    title: 'Senha',
    clearable: false,
    enabled: true,
    context: InputPresentationContext.password,
  ),
  _InputQuickPreset(
    title: 'Desabilitado',
    clearable: false,
    enabled: false,
    context: InputPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildInputAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'clearable',
      type: 'bool',
      description: 'Exibe botão de limpar (campo genérico).',
      selectedValue: VariableOption(value: true),
      builders: _inputBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o campo genérico.',
      selectedValue: VariableOption(value: true),
      builders: _inputBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente input (`TrTextField`).
class InputStorybookPage extends StatefulWidget {
  /// Cria uma [InputStorybookPage].
  const InputStorybookPage({super.key});

  @override
  Storybook<InputStorybookPage> createState() => _InputStorybookPageState();
}

class _InputStorybookPageState extends Storybook<InputStorybookPage>
    with TrStorybookThemeMixin<InputStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<InputPresentationContext> _presentationContext =
      ValueNotifier<InputPresentationContext>(InputPresentationContext.name);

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
  late final List<AttributeModel> attributes = _buildInputAttributes();

  @override
  String get title => 'TrTextField';

  @override
  String get description =>
      'Campo de texto com construtores nomeados para máscaras brasileiras. '
      'Alterne contextos reais e inspecione estados.';

  @override
  String get nameObjectInDisplay => 'TrTextField';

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

  void _applyQuickPreset(_InputQuickPreset preset) {
    _setAttribute('clearable', preset.clearable);
    _setAttribute('enabled', preset.enabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica máscaras, limpeza e habilitação.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, InputPresentationContext context) {
    final Widget field = switch (context) {
      InputPresentationContext.cpf => TrTextField.cpf(
          label: const Text('CPF'),
        ),
      InputPresentationContext.password => TrTextField.password(
          label: const Text('Senha'),
        ),
      _ => TrTextField(
          label: const Text('Nome completo'),
          hint: 'Ex.: Ana Souza',
          clearable: _knob<bool>('clearable') ?? true,
          enabled: _knob<bool>('enabled') ?? true,
        ),
    };
    return StorybookSurfaceCard(child: field);
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<InputPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: InputPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
