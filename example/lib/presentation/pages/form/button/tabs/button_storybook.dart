import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _buttonBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrButton`.
final class ButtonStorybook extends ComponentStorybookTab<TrButton> {
  /// Cria uma [ButtonStorybook].
  const ButtonStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrButton>> get contexts => [
    DocumentationStorybookContext<TrButton>(
      id: 'form-footer',
      label: 'Rodapé de Formulário',
      caption: 'Ação principal posicionada ao lado do botão cancelar.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              TrButton(
                label: 'Cancelar',
                variant: TrButtonVariant.outline,
                onPressed: () {},
              ),
              SizedBox(width: ds.spacing.sm),
              component,
            ],
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrButton>(
      id: 'toolbar',
      label: 'Barra de Ferramentas',
      caption: 'Botão de ação no cabeçalho de uma tela de gestão.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrButton>(
      id: 'dialog',
      label: 'Diálogo de Confirmação',
      caption: 'Ação destacada no rodapé de um modal.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Primary',
      description: 'Ação principal padrão.',
    ),
    DocumentationStorybookScenario(
      name: 'Secondary',
      description: 'Ação complementar de ênfase média.',
    ),
    DocumentationStorybookScenario(
      name: 'Destructive',
      description: 'Ação crítica de exclusão.',
    ),
    DocumentationStorybookScenario(
      name: 'Carregando',
      description: 'Estado isLoading com indicador circular.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Estado bloqueado sem interatividade.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrButton> spec,
  ) {
    return _ButtonStorybookView(spec: spec);
  }
}

class _ButtonStorybookView extends StatefulWidget {
  const _ButtonStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrButton> spec;

  @override
  Storybook<_ButtonStorybookView> createState() => _ButtonStorybookViewState();
}

class _ButtonStorybookViewState extends Storybook<_ButtonStorybookView>
    with TrStorybookThemeMixin<_ButtonStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrButton>>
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
      name: 'label',
      type: 'String',
      description: 'Texto exibido no botão.',
      selectedValue: VariableOption(value: 'Salvar alterações'),
      builders: _buttonBuildersAll,
    ),
    AttributeModel(
      name: 'variant',
      type: 'TrButtonVariant',
      description: 'Variante visual semântica do botão.',
      selectedValue: VariableOption(value: TrButtonVariant.primary),
      builders: _buttonBuildersAll,
    ),
    AttributeModel(
      name: 'isLoading',
      type: 'bool',
      description: 'Exibe indicador de carregamento e bloqueia cliques.',
      selectedValue: VariableOption(value: false),
      builders: _buttonBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o botão.',
      selectedValue: VariableOption(value: true),
      builders: _buttonBuildersAll,
    ),
  ];

  @override
  String get title => 'TrButton';

  @override
  String get description =>
      'Botão interativo com variantes semânticas, ícones e estado de carregamento.';

  @override
  String get nameObjectInDisplay => 'TrButton';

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
        _setAttribute('label', 'Salvar alterações');
        _setAttribute('variant', TrButtonVariant.primary);
        _setAttribute('isLoading', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('label', 'Exportar CSV');
        _setAttribute('variant', TrButtonVariant.secondary);
        _setAttribute('isLoading', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('label', 'Excluir projeto');
        _setAttribute('variant', TrButtonVariant.destructive);
        _setAttribute('isLoading', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[2];
      case 3:
        _setAttribute('label', 'Salvando...');
        _setAttribute('variant', TrButtonVariant.primary);
        _setAttribute('isLoading', true);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[0];
      default:
        _setAttribute('label', 'Indisponível');
        _setAttribute('variant', TrButtonVariant.primary);
        _setAttribute('isLoading', false);
        _setAttribute('enabled', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrButton.',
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
    final label = _knob<String>('label') ?? 'Salvar alterações';
    final variant =
        _knob<TrButtonVariant>('variant') ?? TrButtonVariant.primary;
    final isLoading = _knob<bool>('isLoading') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrButton>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrButton(
          label: label,
          variant: variant,
          isLoading: isLoading,
          enabled: enabled,
          onPressed: () {},
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
