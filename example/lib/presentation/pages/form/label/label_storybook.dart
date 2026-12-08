import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _labelBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrLabel] no preview interativo.
enum LabelPresentationContext {
  form(
    label: 'Formulário',
    caption: 'Rótulo padrão acima de um campo de formulário.',
  ),
  validation(
    label: 'Validação',
    caption: 'Estado de erro destacando rótulo e mensagem.',
  ),
  disabled(
    label: 'Desabilitado',
    caption: 'Rótulo esmaecido para um campo não editável.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do rótulo sobre superfície neutra.',
  );

  const LabelPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _LabelQuickPreset {
  const _LabelQuickPreset({
    required this.title,
    required this.hasError,
    required this.disabled,
    required this.context,
  });

  final String title;
  final bool hasError;
  final bool disabled;
  final LabelPresentationContext context;
}

const _quickPresets = <_LabelQuickPreset>[
  _LabelQuickPreset(
    title: 'Padrão',
    hasError: false,
    disabled: false,
    context: LabelPresentationContext.form,
  ),
  _LabelQuickPreset(
    title: 'Erro',
    hasError: true,
    disabled: false,
    context: LabelPresentationContext.validation,
  ),
  _LabelQuickPreset(
    title: 'Desabilitado',
    hasError: false,
    disabled: true,
    context: LabelPresentationContext.disabled,
  ),
];

List<AttributeModel> _buildLabelAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'hasError',
      type: 'bool',
      description: 'Aplica TrLabelState.error com mensagem de validação.',
      selectedValue: VariableOption(value: false),
      builders: _labelBuildersAll,
    ),
    AttributeModel(
      name: 'disabled',
      type: 'bool',
      description: 'Aplica TrLabelState.disabled (texto esmaecido).',
      selectedValue: VariableOption(value: false),
      builders: _labelBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrLabel].
class LabelStorybookPage extends StatefulWidget {
  /// Cria uma [LabelStorybookPage].
  const LabelStorybookPage({super.key});

  @override
  Storybook<LabelStorybookPage> createState() => _LabelStorybookPageState();
}

class _LabelStorybookPageState extends Storybook<LabelStorybookPage>
    with TrStorybookThemeMixin<LabelStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<LabelPresentationContext> _presentationContext =
      ValueNotifier<LabelPresentationContext>(
        LabelPresentationContext.form,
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
  late final List<AttributeModel> attributes = _buildLabelAttributes();

  @override
  String get title => 'TrLabel';

  @override
  String get description =>
      'Primitiva de rótulo que combina label, description, error e o controle '
      'de formulário em layout horizontal ou vertical.';

  @override
  String get nameObjectInDisplay => 'TrLabel';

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

  void _applyQuickPreset(_LabelQuickPreset preset) {
    _setAttribute('hasError', preset.hasError);
    _setAttribute('disabled', preset.disabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica estados normal, erro e desabilitado.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  TrLabelState _state() {
    if (_knob<bool>('disabled') ?? false) return TrLabelState.disabled;
    if (_knob<bool>('hasError') ?? false) return TrLabelState.error;
    return TrLabelState.normal;
  }

  Widget _buildStage(TrTheme ds, LabelPresentationContext context) {
    final state = _state();
    return StorybookSurfaceCard(
      child: TrLabel(
        state: state,
        label: const Text('Endereço de e-mail'),
        description: const Text('Usado para login e notificações.'),
        error: state == TrLabelState.error
            ? const Text('Informe um e-mail válido')
            : null,
        expands: true,
        child: TrTextField(
          hint: 'nome@empresa.com.br',
          enabled: state != TrLabelState.disabled,
        ),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<LabelPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: LabelPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
