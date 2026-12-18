import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _dateFieldBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrDateField`.
final class DateFieldStorybook extends ComponentStorybookTab<TrDateField> {
  /// Cria uma [DateFieldStorybook].
  const DateFieldStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrDateField>> get contexts => [
    DocumentationStorybookContext<TrDateField>(
      id: 'scheduling',
      label: 'Agendamento',
      caption: 'Campo de data em um formulário de reserva.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 340, child: component)),
    ),
    DocumentationStorybookContext<TrDateField>(
      id: 'report-filter',
      label: 'Filtro de Relatório',
      caption: 'Seleção de data inicial em barra de filtros.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 320, child: component)),
    ),
    DocumentationStorybookContext<TrDateField>(
      id: 'contract-summary',
      label: 'Resumo de Contrato',
      caption: 'Data exibida em cartão de detalhes cadastrais.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 340, child: component)),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão',
      description: 'Campo editável com data inicial e botão limpar.',
    ),
    DocumentationStorybookScenario(
      name: 'Somente leitura',
      description: 'Exibe data registrada sem edição.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Campo bloqueado para interação.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem botão limpar',
      description: 'Campo obrigatório sem ação de limpeza.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrDateField> spec,
  ) {
    return _DateFieldStorybookView(spec: spec);
  }
}

class _DateFieldStorybookView extends StatefulWidget {
  const _DateFieldStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrDateField> spec;

  @override
  Storybook<_DateFieldStorybookView> createState() =>
      _DateFieldStorybookViewState();
}

class _DateFieldStorybookViewState extends Storybook<_DateFieldStorybookView>
    with TrStorybookThemeMixin<_DateFieldStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrDateField>>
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
      description: 'Habilita ou desabilita o campo.',
      selectedValue: VariableOption(value: true),
      builders: _dateFieldBuildersAll,
    ),
    AttributeModel(
      name: 'readOnly',
      type: 'bool',
      description: 'Bloqueia edição mantendo visualização de leitura.',
      selectedValue: VariableOption(value: false),
      builders: _dateFieldBuildersAll,
    ),
    AttributeModel(
      name: 'clearable',
      type: 'bool',
      description: 'Exibe botão para limpar a data selecionada.',
      selectedValue: VariableOption(value: true),
      builders: _dateFieldBuildersAll,
    ),
  ];

  @override
  String get title => 'TrDateField';

  @override
  String get description =>
      'Campo de data com entrada localizada, TrCalendar em popover e validação.';

  @override
  String get nameObjectInDisplay => 'TrDateField';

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
        _setAttribute('readOnly', false);
        _setAttribute('clearable', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('enabled', true);
        _setAttribute('readOnly', true);
        _setAttribute('clearable', false);
        _presentationContext.value = widget.spec.contexts[2];
      case 2:
        _setAttribute('enabled', false);
        _setAttribute('readOnly', false);
        _setAttribute('clearable', false);
        _presentationContext.value = widget.spec.contexts.last;
      default:
        _setAttribute('enabled', true);
        _setAttribute('readOnly', false);
        _setAttribute('clearable', false);
        _presentationContext.value = widget.spec.contexts[1];
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrDateField.',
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
    final readOnly = _knob<bool>('readOnly') ?? false;
    final clearable = _knob<bool>('clearable') ?? true;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrDateField>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrDateField(
          label: const Text('Data de entrega'),
          description: const Text('Formato localizado (dd/MM/yyyy).'),
          initialDate: TrLocalDate(2026, 6, 15),
          enabled: enabled,
          readOnly: readOnly,
          clearable: clearable,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
