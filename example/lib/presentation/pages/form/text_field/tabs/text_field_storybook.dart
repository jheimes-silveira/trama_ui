import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _textFieldBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrTextField`.
final class TextFieldStorybook extends ComponentStorybookTab<TrTextField> {
  /// Cria uma [TextFieldStorybook].
  const TextFieldStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrTextField>> get contexts => [
    DocumentationStorybookContext<TrTextField>(
      id: 'login',
      label: 'Tela de Login',
      caption: 'Campo de entrada em cartão de autenticação.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrTextField>(
      id: 'profile',
      label: 'Edição de Perfil',
      caption: 'Campo de dados pessoais em formulário.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrTextField>(
      id: 'checkout',
      label: 'Dados de Faturamento',
      caption: 'Campo de documento ou contato no checkout.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão',
      description: 'Campo editável com botão de limpar.',
    ),
    DocumentationStorybookScenario(
      name: 'Senha',
      description: 'Texto oculto com alternador de visibilidade.',
    ),
    DocumentationStorybookScenario(
      name: 'Com erro',
      description: 'Borda vermelha e mensagem de validação.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Campo bloqueado para edição.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrTextField> spec,
  ) {
    return _TextFieldStorybookView(spec: spec);
  }
}

class _TextFieldStorybookView extends StatefulWidget {
  const _TextFieldStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrTextField> spec;

  @override
  Storybook<_TextFieldStorybookView> createState() =>
      _TextFieldStorybookViewState();
}

class _TextFieldStorybookViewState extends Storybook<_TextFieldStorybookView>
    with TrStorybookThemeMixin<_TextFieldStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrTextField>>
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
      name: 'obscureText',
      type: 'bool',
      description: 'Oculta o texto como campo de senha.',
      selectedValue: VariableOption(value: false),
      builders: _textFieldBuildersAll,
    ),
    AttributeModel(
      name: 'clearable',
      type: 'bool',
      description: 'Exibe botão de limpar texto.',
      selectedValue: VariableOption(value: true),
      builders: _textFieldBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o campo.',
      selectedValue: VariableOption(value: true),
      builders: _textFieldBuildersAll,
    ),
    AttributeModel(
      name: 'hasError',
      type: 'bool',
      description: 'Exibe mensagem de erro.',
      selectedValue: VariableOption(value: false),
      builders: _textFieldBuildersAll,
    ),
  ];

  @override
  String get title => 'TrTextField';

  @override
  String get description =>
      'Campo de entrada de texto com rótulo, limpeza e máscaras brasileiras.';

  @override
  String get nameObjectInDisplay => 'TrTextField';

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
        _setAttribute('obscureText', false);
        _setAttribute('clearable', true);
        _setAttribute('enabled', true);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('obscureText', true);
        _setAttribute('clearable', false);
        _setAttribute('enabled', true);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('obscureText', false);
        _setAttribute('clearable', true);
        _setAttribute('enabled', true);
        _setAttribute('hasError', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('obscureText', false);
        _setAttribute('clearable', false);
        _setAttribute('enabled', false);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrTextField.',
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
    final obscureText = _knob<bool>('obscureText') ?? false;
    final clearable = _knob<bool>('clearable') ?? true;
    final enabled = _knob<bool>('enabled') ?? true;
    final hasError = _knob<bool>('hasError') ?? false;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrTextField>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrTextField(
          label: Text(obscureText ? 'Senha' : 'E-mail corporativo'),
          hint: obscureText ? 'Digite sua senha' : 'nome@empresa.com.br',
          obscureText: obscureText,
          showPasswordVisibilityToggle: obscureText,
          clearable: clearable,
          enabled: enabled,
          error: hasError ? const Text('Campo obrigatório') : null,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
