import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _multiSelectBuildersAll = <String>[''];

const _storybookTags = <TrSelectOption<String>>[
  TrSelectOption<String>(value: 'backend', label: 'Backend'),
  TrSelectOption<String>(value: 'frontend', label: 'Frontend'),
  TrSelectOption<String>(value: 'mobile', label: 'Mobile'),
  TrSelectOption<String>(value: 'design', label: 'Design System'),
  TrSelectOption<String>(value: 'devops', label: 'DevOps'),
];

/// Aba Storybook da documentação de `TrMultiSelect`.
final class MultiSelectStorybook
    extends ComponentStorybookTab<TrMultiSelect<String>> {
  /// Cria uma [MultiSelectStorybook].
  const MultiSelectStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrMultiSelect<String>>> get contexts => [
    DocumentationStorybookContext<TrMultiSelect<String>>(
      id: 'ticket-form',
      label: 'Formulário de Chamado',
      caption: 'Seleção de etiquetas técnicas em um formulário.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 360, child: component)),
    ),
    DocumentationStorybookContext<TrMultiSelect<String>>(
      id: 'filter-toolbar',
      label: 'Barra de Filtros',
      caption: 'Filtro múltiplo em cabeçalho de tabela.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 320, child: component)),
    ),
    DocumentationStorybookContext<TrMultiSelect<String>>(
      id: 'permissions-card',
      label: 'Painel de Permissões',
      caption: 'Configuração de papéis de acesso.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 360, child: component)),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão com chips',
      description: 'Dois itens pré-selecionados com botão limpar.',
    ),
    DocumentationStorybookScenario(
      name: 'Pesquisável',
      description: 'Campo de busca ativo dentro do popover.',
    ),
    DocumentationStorybookScenario(
      name: 'Com erro',
      description: 'Estado de validação com mensagem de erro.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Seleção bloqueada para edição.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrMultiSelect<String>> spec,
  ) {
    return _MultiSelectStorybookView(spec: spec);
  }
}

class _MultiSelectStorybookView extends StatefulWidget {
  const _MultiSelectStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrMultiSelect<String>> spec;

  @override
  Storybook<_MultiSelectStorybookView> createState() =>
      _MultiSelectStorybookViewState();
}

class _MultiSelectStorybookViewState
    extends Storybook<_MultiSelectStorybookView>
    with TrStorybookThemeMixin<_MultiSelectStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrMultiSelect<String>>>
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
      description: 'Exibe campo de busca no topo do popover.',
      selectedValue: VariableOption(value: true),
      builders: _multiSelectBuildersAll,
    ),
    AttributeModel(
      name: 'clearable',
      type: 'bool',
      description: 'Exibe botão para limpar toda a seleção.',
      selectedValue: VariableOption(value: true),
      builders: _multiSelectBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita a interação.',
      selectedValue: VariableOption(value: true),
      builders: _multiSelectBuildersAll,
    ),
    AttributeModel(
      name: 'showError',
      type: 'bool',
      description: 'Exibe mensagem de erro de validação.',
      selectedValue: VariableOption(value: false),
      builders: _multiSelectBuildersAll,
    ),
  ];

  @override
  String get title => 'TrMultiSelect';

  @override
  String get description =>
      'Dropdown de seleção múltipla com chips removíveis, busca e limites min/max.';

  @override
  String get nameObjectInDisplay => 'TrMultiSelect';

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
        _setAttribute('clearable', true);
        _setAttribute('enabled', true);
        _setAttribute('showError', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('searchable', true);
        _setAttribute('clearable', true);
        _setAttribute('enabled', true);
        _setAttribute('showError', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('searchable', false);
        _setAttribute('clearable', false);
        _setAttribute('enabled', true);
        _setAttribute('showError', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('searchable', false);
        _setAttribute('clearable', false);
        _setAttribute('enabled', false);
        _setAttribute('showError', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrMultiSelect.',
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
    final searchable = _knob<bool>('searchable') ?? true;
    final clearable = _knob<bool>('clearable') ?? true;
    final enabled = _knob<bool>('enabled') ?? true;
    final showError = _knob<bool>('showError') ?? false;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrMultiSelect<String>>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrMultiSelect<String>(
          options: _storybookTags,
          initialValue: const {'mobile', 'design'},
          label: const Text('Especialidades'),
          searchable: searchable,
          clearable: clearable,
          enabled: enabled,
          error: showError
              ? const Text('Selecione ao menos uma especialidade.')
              : null,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
