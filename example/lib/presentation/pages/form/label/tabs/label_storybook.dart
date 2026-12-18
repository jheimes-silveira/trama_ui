import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _labelBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrLabel`.
final class LabelStorybook extends ComponentStorybookTab<TrLabel> {
  /// Cria uma [LabelStorybook].
  const LabelStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrLabel>> get contexts => [
    DocumentationStorybookContext<TrLabel>(
      id: 'form-card',
      label: 'Cartão de Formulário',
      caption: 'Rótulo envolvendo um campo de entrada vertical.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 340, child: component)),
    ),
    DocumentationStorybookContext<TrLabel>(
      id: 'settings-row',
      label: 'Linha de Configuração',
      caption: 'Rótulo horizontal associado a um controle de alternância.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 360, child: component)),
    ),
    DocumentationStorybookContext<TrLabel>(
      id: 'validation-panel',
      label: 'Painel de Validação',
      caption: 'Rótulo exibindo feedback de erro em formulário.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 340, child: component)),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Vertical normal',
      description: 'Rótulo acima do campo com descrição.',
    ),
    DocumentationStorybookScenario(
      name: 'Horizontal normal',
      description: 'Controle ao lado do rótulo e descrição.',
    ),
    DocumentationStorybookScenario(
      name: 'Com erro',
      description: 'Estado TrLabelState.error com mensagem de erro.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Estado TrLabelState.disabled esmaecido.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrLabel> spec,
  ) {
    return _LabelStorybookView(spec: spec);
  }
}

class _LabelStorybookView extends StatefulWidget {
  const _LabelStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrLabel> spec;

  @override
  Storybook<_LabelStorybookView> createState() => _LabelStorybookViewState();
}

class _LabelStorybookViewState extends Storybook<_LabelStorybookView>
    with TrStorybookThemeMixin<_LabelStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrLabel>>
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
      name: 'axis',
      type: 'TrLabelAxis',
      description: 'Orientação vertical ou horizontal.',
      selectedValue: VariableOption(value: TrLabelAxis.vertical),
      builders: _labelBuildersAll,
    ),
    AttributeModel(
      name: 'state',
      type: 'TrLabelState',
      description: 'Estado visual (normal, error ou disabled).',
      selectedValue: VariableOption(value: TrLabelState.normal),
      builders: _labelBuildersAll,
    ),
  ];

  @override
  String get title => 'TrLabel';

  @override
  String get description =>
      'Primitiva de rótulo, descrição e erro para controles de formulário.';

  @override
  String get nameObjectInDisplay => 'TrLabel';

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
        _setAttribute('axis', TrLabelAxis.vertical);
        _setAttribute('state', TrLabelState.normal);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('axis', TrLabelAxis.horizontal);
        _setAttribute('state', TrLabelState.normal);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('axis', TrLabelAxis.vertical);
        _setAttribute('state', TrLabelState.error);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('axis', TrLabelAxis.vertical);
        _setAttribute('state', TrLabelState.disabled);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrLabel.',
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
    final axis = _knob<TrLabelAxis>('axis') ?? TrLabelAxis.vertical;
    final state = _knob<TrLabelState>('state') ?? TrLabelState.normal;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrLabel>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrLabel(
          axis: axis,
          state: state,
          label: const Text('E-mail corporativo'),
          description: const Text('Usado para notificações do workspace.'),
          error: state == TrLabelState.error
              ? const Text('Informe um e-mail válido.')
              : null,
          child: axis == TrLabelAxis.vertical
              ? TrTextField(
                  hint: 'nome@empresa.com',
                  enabled: state != TrLabelState.disabled,
                )
              : TrCheckbox(
                  value: true,
                  enabled: state != TrLabelState.disabled,
                  onChanged: (_) {},
                ),
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
