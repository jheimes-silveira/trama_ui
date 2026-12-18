import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _textFormFieldBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrTextFormField`.
final class TextFormFieldStorybook
    extends ComponentStorybookTab<TrTextFormField> {
  /// Cria uma [TextFormFieldStorybook].
  const TextFormFieldStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrTextFormField>> get contexts => [
    DocumentationStorybookContext<TrTextFormField>(
      id: 'signup',
      label: 'Cadastro',
      caption: 'Campo validado em formulário de criação de conta.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: Form(child: component)),
    ),
    DocumentationStorybookContext<TrTextFormField>(
      id: 'billing',
      label: 'Faturamento',
      caption: 'Campo de dados fiscais com validação obrigatória.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: Form(child: component)),
    ),
    DocumentationStorybookContext<TrTextFormField>(
      id: 'profile',
      label: 'Perfil',
      caption: 'Atualização de dados do usuário.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: Form(child: component)),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão',
      description: 'Campo editável com validação sob interação.',
    ),
    DocumentationStorybookScenario(
      name: 'Com erro ativo',
      description: 'AutovalidateMode.always exibindo erro.',
    ),
    DocumentationStorybookScenario(
      name: 'Senha',
      description: 'Texto oculto com alternador.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Campo bloqueado.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrTextFormField> spec,
  ) {
    return _TextFormFieldStorybookView(spec: spec);
  }
}

class _TextFormFieldStorybookView extends StatefulWidget {
  const _TextFormFieldStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrTextFormField> spec;

  @override
  Storybook<_TextFormFieldStorybookView> createState() =>
      _TextFormFieldStorybookViewState();
}

class _TextFormFieldStorybookViewState
    extends Storybook<_TextFormFieldStorybookView>
    with TrStorybookThemeMixin<_TextFormFieldStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrTextFormField>>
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
      name: 'forceError',
      type: 'bool',
      description: 'Ativa AutovalidateMode.always para exibir erro.',
      selectedValue: VariableOption(value: false),
      builders: _textFormFieldBuildersAll,
    ),
    AttributeModel(
      name: 'obscureText',
      type: 'bool',
      description: 'Oculta caracteres como campo de senha.',
      selectedValue: VariableOption(value: false),
      builders: _textFormFieldBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita edição.',
      selectedValue: VariableOption(value: true),
      builders: _textFormFieldBuildersAll,
    ),
  ];

  @override
  String get title => 'TrTextFormField';

  @override
  String get description =>
      'Campo de texto integrado ao Form com validator, onSaved e reset.';

  @override
  String get nameObjectInDisplay => 'TrTextFormField';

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
        _setAttribute('forceError', false);
        _setAttribute('obscureText', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('forceError', true);
        _setAttribute('obscureText', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('forceError', false);
        _setAttribute('obscureText', true);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('forceError', false);
        _setAttribute('obscureText', false);
        _setAttribute('enabled', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrTextFormField.',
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
    final forceError = _knob<bool>('forceError') ?? false;
    final obscureText = _knob<bool>('obscureText') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrTextFormField>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrTextFormField(
          key: ValueKey<String>('$forceError-$obscureText-$enabled'),
          label: Text(obscureText ? 'Senha' : 'E-mail'),
          hint: obscureText ? 'Mínimo 8 caracteres' : 'nome@empresa.com.br',
          obscureText: obscureText,
          showPasswordVisibilityToggle: obscureText,
          enabled: enabled,
          clearable: !obscureText,
          autovalidateMode: forceError
              ? AutovalidateMode.always
              : AutovalidateMode.onUserInteraction,
          validator: (v) =>
              (v == null || v.trim().isEmpty) ? 'Campo obrigatório' : null,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
