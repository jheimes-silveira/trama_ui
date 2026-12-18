import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _selectBuildersAll = <String>[''];

const _storybookOptions = <TrSelectOption<String>>[
  TrSelectOption(
    value: 'admin',
    label: 'Administrador',
    subtitle: 'Acesso total',
  ),
  TrSelectOption(value: 'editor', label: 'Editor', subtitle: 'Edita conteúdo'),
  TrSelectOption(
    value: 'viewer',
    label: 'Visualizador',
    subtitle: 'Somente leitura',
  ),
];

/// Aba Storybook da documentação de `TrSelect`.
final class SelectStorybook extends ComponentStorybookTab<TrSelect<String>> {
  /// Cria uma [SelectStorybook].
  const SelectStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrSelect<String>>> get contexts => [
    DocumentationStorybookContext<TrSelect<String>>(
      id: 'form',
      label: 'Formulário de Cadastro',
      caption: 'Campo de seleção única em formulário padrão.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrSelect<String>>(
      id: 'filter',
      label: 'Barra de Filtros',
      caption: 'Seletor pesquisável com botão de limpar.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrSelect<String>>(
      id: 'settings',
      label: 'Configurações',
      caption: 'Preferência de sistema em cartão de ajustes.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão',
      description: 'Dropdown simples habilitado.',
    ),
    DocumentationStorybookScenario(
      name: 'Pesquisável + Limpar',
      description: 'TrSelect.search com clearable.',
    ),
    DocumentationStorybookScenario(
      name: 'Com erro',
      description: 'Exibe mensagem de validação.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Campo bloqueado.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrSelect<String>> spec,
  ) {
    return _SelectStorybookView(spec: spec);
  }
}

class _SelectStorybookView extends StatefulWidget {
  const _SelectStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrSelect<String>> spec;

  @override
  Storybook<_SelectStorybookView> createState() => _SelectStorybookViewState();
}

class _SelectStorybookViewState extends Storybook<_SelectStorybookView>
    with TrStorybookThemeMixin<_SelectStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrSelect<String>>>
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
      name: 'searchable',
      type: 'bool',
      description: 'Habilita campo de busca no popover.',
      selectedValue: VariableOption(value: false),
      builders: _selectBuildersAll,
    ),
    AttributeModel(
      name: 'clearable',
      type: 'bool',
      description: 'Exibe botão para limpar a seleção.',
      selectedValue: VariableOption(value: false),
      builders: _selectBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o seletor.',
      selectedValue: VariableOption(value: true),
      builders: _selectBuildersAll,
    ),
    AttributeModel(
      name: 'hasError',
      type: 'bool',
      description: 'Exibe erro de validação.',
      selectedValue: VariableOption(value: false),
      builders: _selectBuildersAll,
    ),
  ];

  @override
  String get title => 'TrSelect';

  @override
  String get description =>
      'Dropdown de seleção única com popover ancorado, busca e seções.';

  @override
  String get nameObjectInDisplay => 'TrSelect';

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
        _setAttribute('searchable', false);
        _setAttribute('clearable', false);
        _setAttribute('enabled', true);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('searchable', true);
        _setAttribute('clearable', true);
        _setAttribute('enabled', true);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('searchable', false);
        _setAttribute('clearable', false);
        _setAttribute('enabled', true);
        _setAttribute('hasError', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('searchable', false);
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
      description: 'Cenários prontos para inspecionar o TrSelect.',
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
    final searchable = _knob<bool>('searchable') ?? false;
    final clearable = _knob<bool>('clearable') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;
    final hasError = _knob<bool>('hasError') ?? false;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrSelect<String>>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrSelect<String>(
          label: const Text('Nível de acesso'),
          placeholder: 'Selecione um perfil',
          initialValue: 'editor',
          searchable: searchable,
          clearable: clearable,
          enabled: enabled,
          error: hasError ? const Text('Selecione um nível de acesso') : null,
          options: _storybookOptions,
          onChanged: (_) {},
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
