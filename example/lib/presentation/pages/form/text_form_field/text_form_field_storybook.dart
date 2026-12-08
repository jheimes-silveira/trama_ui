import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _textFormFieldBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrTextFormField] no preview.
enum TextFormFieldPresentationContext {
  signup(
    label: 'Cadastro',
    caption: 'Nome completo em um formulário de criação de conta.',
  ),
  login(
    label: 'Login',
    caption: 'Senha em um formulário de autenticação.',
  ),
  address(
    label: 'Endereço',
    caption: 'Logradouro obrigatório em um formulário de entrega.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do campo sobre superfície neutra.',
  );

  const TextFormFieldPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _TextFormFieldQuickPreset {
  const _TextFormFieldQuickPreset({
    required this.title,
    required this.enabled,
    required this.obscureText,
    required this.clearable,
    required this.context,
  });

  final String title;
  final bool enabled;
  final bool obscureText;
  final bool clearable;
  final TextFormFieldPresentationContext context;
}

const _quickPresets = <_TextFormFieldQuickPreset>[
  _TextFormFieldQuickPreset(
    title: 'Cadastro',
    enabled: true,
    obscureText: false,
    clearable: true,
    context: TextFormFieldPresentationContext.signup,
  ),
  _TextFormFieldQuickPreset(
    title: 'Senha',
    enabled: true,
    obscureText: true,
    clearable: false,
    context: TextFormFieldPresentationContext.login,
  ),
  _TextFormFieldQuickPreset(
    title: 'Endereço',
    enabled: true,
    obscureText: false,
    clearable: true,
    context: TextFormFieldPresentationContext.address,
  ),
  _TextFormFieldQuickPreset(
    title: 'Desabilitado',
    enabled: false,
    obscureText: false,
    clearable: false,
    context: TextFormFieldPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildTextFormFieldAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o campo.',
      selectedValue: VariableOption(value: true),
      builders: _textFormFieldBuildersAll,
    ),
    AttributeModel(
      name: 'obscureText',
      type: 'bool',
      description: 'Oculta o texto digitado (senha).',
      selectedValue: VariableOption(value: false),
      builders: _textFormFieldBuildersAll,
    ),
    AttributeModel(
      name: 'clearable',
      type: 'bool',
      description: 'Exibe botão de limpar.',
      selectedValue: VariableOption(value: true),
      builders: _textFormFieldBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrTextFormField].
class TextFormFieldStorybookPage extends StatefulWidget {
  /// Cria uma [TextFormFieldStorybookPage].
  const TextFormFieldStorybookPage({super.key});

  @override
  Storybook<TextFormFieldStorybookPage> createState() =>
      _TextFormFieldStorybookPageState();
}

class _TextFormFieldStorybookPageState
    extends Storybook<TextFormFieldStorybookPage>
    with TrStorybookThemeMixin<TextFormFieldStorybookPage> {
  ThemeData? _previewTheme;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final ValueNotifier<TextFormFieldPresentationContext> _presentationContext =
      ValueNotifier<TextFormFieldPresentationContext>(
        TextFormFieldPresentationContext.signup,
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
  late final List<AttributeModel> attributes = _buildTextFormFieldAttributes();

  @override
  String get title => 'TrTextFormField';

  @override
  String get description =>
      'Wrapper FormField em torno de TrTextField com validação integrada, '
      'máscaras e estado de erro. Alterne contextos reais e inspecione knobs.';

  @override
  String get nameObjectInDisplay => 'TrTextFormField';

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

  void _applyQuickPreset(_TextFormFieldQuickPreset preset) {
    _setAttribute('enabled', preset.enabled);
    _setAttribute('obscureText', preset.obscureText);
    _setAttribute('clearable', preset.clearable);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica combinações de estado, senha e contexto.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  (String, String) _labelsFor(TextFormFieldPresentationContext context) {
    return switch (context) {
      TextFormFieldPresentationContext.signup => (
        'Nome completo',
        'Digite seu nome',
      ),
      TextFormFieldPresentationContext.login => ('Senha', 'Sua senha'),
      TextFormFieldPresentationContext.address => (
        'Logradouro',
        'Rua, avenida...',
      ),
      TextFormFieldPresentationContext.standalone => (
        'Campo',
        'Digite algo',
      ),
    };
  }

  Widget _buildStage(TrTheme ds, TextFormFieldPresentationContext context) {
    final (label, hint) = _labelsFor(context);
    return StorybookSurfaceCard(
      child: Form(
        key: _formKey,
        child: TrTextFormField(
          label: Text(label),
          hint: hint,
          enabled: _knob<bool>('enabled') ?? true,
          obscureText: _knob<bool>('obscureText') ?? false,
          clearable: _knob<bool>('clearable') ?? true,
          validator: (value) {
            if ((value == null || value.trim().isEmpty) &&
                context != TextFormFieldPresentationContext.standalone) {
              return 'Campo obrigatório';
            }
            return null;
          },
        ),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<TextFormFieldPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: TextFormFieldPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
