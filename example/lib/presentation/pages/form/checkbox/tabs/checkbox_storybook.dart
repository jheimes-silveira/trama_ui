import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _checkboxBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrCheckbox`.
final class CheckboxStorybook extends ComponentStorybookTab<TrCheckbox> {
  /// Cria uma [CheckboxStorybook].
  const CheckboxStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrCheckbox>> get contexts => [
    DocumentationStorybookContext<TrCheckbox>(
      id: 'signup-terms',
      label: 'Aceite de Termos',
      caption: 'Checkbox de concordância no rodapé de um cadastro.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 340, child: component)),
    ),
    DocumentationStorybookContext<TrCheckbox>(
      id: 'settings-list',
      label: 'Lista de Preferências',
      caption: 'Opção de notificação em painel de configurações.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(width: 360, child: component)),
    ),
    DocumentationStorybookContext<TrCheckbox>(
      id: 'table-selection',
      label: 'Seleção em Tabela',
      caption: 'Controle alinhado em uma linha de listagem.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Marcado',
      description: 'Checkbox selecionado com rótulo e descrição.',
    ),
    DocumentationStorybookScenario(
      name: 'Desmarcado',
      description: 'Estado inicial aguardando interação.',
    ),
    DocumentationStorybookScenario(
      name: 'Com erro',
      description: 'Validação pendente exibindo mensagem de erro.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Controle bloqueado para edição.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrCheckbox> spec,
  ) {
    return _CheckboxStorybookView(spec: spec);
  }
}

class _CheckboxStorybookView extends StatefulWidget {
  const _CheckboxStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrCheckbox> spec;

  @override
  Storybook<_CheckboxStorybookView> createState() =>
      _CheckboxStorybookViewState();
}

class _CheckboxStorybookViewState extends Storybook<_CheckboxStorybookView>
    with TrStorybookThemeMixin<_CheckboxStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrCheckbox>>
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
      name: 'value',
      type: 'bool',
      description: 'Estado marcado ou desmarcado.',
      selectedValue: VariableOption(value: true),
      builders: _checkboxBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita a interação.',
      selectedValue: VariableOption(value: true),
      builders: _checkboxBuildersAll,
    ),
    AttributeModel(
      name: 'showError',
      type: 'bool',
      description: 'Exibe mensagem de erro de validação.',
      selectedValue: VariableOption(value: false),
      builders: _checkboxBuildersAll,
    ),
  ];

  @override
  String get title => 'TrCheckbox';

  @override
  String get description =>
      'Caixa de seleção booleana com TrLabel integrado e suporte a acessibilidade.';

  @override
  String get nameObjectInDisplay => 'TrCheckbox';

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
        _setAttribute('value', true);
        _setAttribute('enabled', true);
        _setAttribute('showError', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('value', false);
        _setAttribute('enabled', true);
        _setAttribute('showError', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('value', false);
        _setAttribute('enabled', true);
        _setAttribute('showError', true);
        _presentationContext.value = widget.spec.contexts[0];
      default:
        _setAttribute('value', true);
        _setAttribute('enabled', false);
        _setAttribute('showError', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrCheckbox.',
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
    final value = _knob<bool>('value') ?? true;
    final enabled = _knob<bool>('enabled') ?? true;
    final showError = _knob<bool>('showError') ?? false;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrCheckbox>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrCheckbox(
          value: value,
          enabled: enabled,
          label: const Text('Aceito os Termos de Uso'),
          description: const Text('Atualizado em janeiro de 2026.'),
          error: showError
              ? const Text('Aceite os termos para continuar.')
              : null,
          onChanged: (next) {
            _setAttribute('value', next);
            onUpdateAttributes(attributes);
            setState(() {});
          },
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
