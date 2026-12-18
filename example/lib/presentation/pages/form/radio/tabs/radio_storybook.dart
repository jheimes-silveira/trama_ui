import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _radioBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrRadio`.
final class RadioStorybook extends ComponentStorybookTab<TrRadio<String>> {
  /// Cria uma [RadioStorybook].
  const RadioStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrRadio<String>>> get contexts => [
    DocumentationStorybookContext<TrRadio<String>>(
      id: 'checkout',
      label: 'Checkout',
      caption: 'Escolha de método de pagamento em um cartão de formulário.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrRadio<String>>(
      id: 'settings',
      label: 'Preferências',
      caption: 'Configuração de frequência de notificações.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrRadio<String>>(
      id: 'survey',
      label: 'Pesquisa',
      caption: 'Pergunta de escolha única em formulário de feedback.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Selecionado',
      description: 'Opção ativa com rótulo e descrição.',
    ),
    DocumentationStorybookScenario(
      name: 'Não selecionado',
      description: 'Opção disponível aguardando seleção.',
    ),
    DocumentationStorybookScenario(
      name: 'Com erro',
      description: 'Exibe mensagem de validação inline.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Estado não interativo.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrRadio<String>> spec,
  ) {
    return _RadioStorybookView(spec: spec);
  }
}

class _RadioStorybookView extends StatefulWidget {
  const _RadioStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrRadio<String>> spec;

  @override
  Storybook<_RadioStorybookView> createState() => _RadioStorybookViewState();
}

class _RadioStorybookViewState extends Storybook<_RadioStorybookView>
    with TrStorybookThemeMixin<_RadioStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrRadio<String>>>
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
      name: 'selected',
      type: 'bool',
      description: 'Indica se a opção está selecionada.',
      selectedValue: VariableOption(value: true),
      builders: _radioBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita a interação.',
      selectedValue: VariableOption(value: true),
      builders: _radioBuildersAll,
    ),
    AttributeModel(
      name: 'hasError',
      type: 'bool',
      description: 'Exibe estado de erro de validação.',
      selectedValue: VariableOption(value: false),
      builders: _radioBuildersAll,
    ),
  ];

  @override
  String get title => 'TrRadio';

  @override
  String get description =>
      'Botão de rádio mutuamente exclusivo com rótulo, descrição e erro.';

  @override
  String get nameObjectInDisplay => 'TrRadio';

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
        _setAttribute('selected', true);
        _setAttribute('enabled', true);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('selected', false);
        _setAttribute('enabled', true);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('selected', false);
        _setAttribute('enabled', true);
        _setAttribute('hasError', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('selected', true);
        _setAttribute('enabled', false);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrRadio.',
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
    final selected = _knob<bool>('selected') ?? true;
    final enabled = _knob<bool>('enabled') ?? true;
    final hasError = _knob<bool>('hasError') ?? false;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrRadio<String>>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrRadio<String>(
          value: 'pix',
          groupValue: selected ? 'pix' : null,
          enabled: enabled,
          label: const Text('Pagamento via PIX'),
          description: const Text('Aprovação instantânea sem taxas'),
          error: hasError
              ? const Text('Selecione uma opção obrigatória')
              : null,
          onChanged: enabled
              ? (_) {
                  _setAttribute('selected', !selected);
                  onUpdateAttributes(attributes);
                  setState(() {});
                }
              : null,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
