import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _autocompleteBuildersAll = <String>[''];

const _storybookCities = <String>[
  'Belo Horizonte',
  'Brasília',
  'Curitiba',
  'Florianópolis',
  'Porto Alegre',
  'Recife',
  'Rio de Janeiro',
  'Salvador',
  'São Paulo',
];

/// Aba Storybook da documentação de `TrAutocomplete`.
final class AutocompleteStorybook
    extends ComponentStorybookTab<TrAutocomplete> {
  /// Cria uma [AutocompleteStorybook].
  const AutocompleteStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrAutocomplete>> get contexts => [
    DocumentationStorybookContext<TrAutocomplete>(
      id: 'checkout',
      label: 'Endereço de Entrega',
      caption: 'Campo de cidade inserido em um cartão de cadastro.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 340, child: component)),
    ),
    DocumentationStorybookContext<TrAutocomplete>(
      id: 'filter-bar',
      label: 'Barra de Filtros',
      caption: 'Filtro rápido no topo de uma listagem de pedidos.',
      contextBuilder: (context, component) => StorybookSurfaceCard(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [SizedBox(width: 300, child: component)],
        ),
      ),
    ),
    DocumentationStorybookContext<TrAutocomplete>(
      id: 'form-section',
      label: 'Formulário Completo',
      caption: 'Campo acompanhado de rótulo e mensagem auxiliar.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 360, child: component)),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão',
      description: 'Busca por prefixo com botão limpar.',
    ),
    DocumentationStorybookScenario(
      name: 'Abre no foco',
      description: 'Mostra sugestões imediatamente ao focar.',
    ),
    DocumentationStorybookScenario(
      name: 'Com erro',
      description: 'Estado de validação com mensagem de erro.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Campo bloqueado para edição.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrAutocomplete> spec,
  ) {
    return _AutocompleteStorybookView(spec: spec);
  }
}

class _AutocompleteStorybookView extends StatefulWidget {
  const _AutocompleteStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrAutocomplete> spec;

  @override
  Storybook<_AutocompleteStorybookView> createState() =>
      _AutocompleteStorybookViewState();
}

class _AutocompleteStorybookViewState
    extends Storybook<_AutocompleteStorybookView>
    with TrStorybookThemeMixin<_AutocompleteStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrAutocomplete>>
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
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita a interação do campo.',
      selectedValue: VariableOption(value: true),
      builders: _autocompleteBuildersAll,
    ),
    AttributeModel(
      name: 'clearable',
      type: 'bool',
      description: 'Exibe botão para limpar o texto digitado.',
      selectedValue: VariableOption(value: true),
      builders: _autocompleteBuildersAll,
    ),
    AttributeModel(
      name: 'openOnFocus',
      type: 'bool',
      description: 'Abre o popover de sugestões ao focar o campo.',
      selectedValue: VariableOption(value: false),
      builders: _autocompleteBuildersAll,
    ),
    AttributeModel(
      name: 'showError',
      type: 'bool',
      description: 'Exibe mensagem de erro de validação.',
      selectedValue: VariableOption(value: false),
      builders: _autocompleteBuildersAll,
    ),
  ];

  @override
  String get title => 'TrAutocomplete';

  @override
  String get description =>
      'Campo de texto com sugestões filtradas em tempo real em TrPopover.';

  @override
  String get nameObjectInDisplay => 'TrAutocomplete';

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
        _setAttribute('enabled', true);
        _setAttribute('clearable', true);
        _setAttribute('openOnFocus', false);
        _setAttribute('showError', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('enabled', true);
        _setAttribute('clearable', true);
        _setAttribute('openOnFocus', true);
        _setAttribute('showError', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('enabled', true);
        _setAttribute('clearable', true);
        _setAttribute('openOnFocus', false);
        _setAttribute('showError', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('enabled', false);
        _setAttribute('clearable', false);
        _setAttribute('openOnFocus', false);
        _setAttribute('showError', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrAutocomplete.',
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
    final enabled = _knob<bool>('enabled') ?? true;
    final clearable = _knob<bool>('clearable') ?? true;
    final openOnFocus = _knob<bool>('openOnFocus') ?? false;
    final showError = _knob<bool>('showError') ?? false;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrAutocomplete>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrAutocomplete(
          options: _storybookCities,
          label: const Text('Cidade'),
          hint: 'Digite o nome da cidade',
          enabled: enabled,
          clearable: clearable,
          openOnFocus: openOnFocus,
          error: showError
              ? const Text('Selecione uma cidade válida da lista.')
              : null,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
