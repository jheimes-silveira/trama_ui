import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _switchBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrSwitch`.
final class SwitchStorybook extends ComponentStorybookTab<TrSwitch> {
  /// Cria uma [SwitchStorybook].
  const SwitchStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrSwitch>> get contexts => [
    DocumentationStorybookContext<TrSwitch>(
      id: 'settings',
      label: 'Configurações',
      caption: 'Preferência de sistema em painel de ajustes.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrSwitch>(
      id: 'security',
      label: 'Segurança',
      caption: 'Ativação de proteção de conta.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrSwitch>(
      id: 'notifications',
      label: 'Notificações',
      caption: 'Canal de comunicação em painel de alertas.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Ligado',
      description: 'Switch ativo com rótulo e descrição.',
    ),
    DocumentationStorybookScenario(
      name: 'Desligado',
      description: 'Switch inativo pronto para ativação.',
    ),
    DocumentationStorybookScenario(
      name: 'Com erro',
      description: 'Exibe mensagem de validação.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Controle bloqueado para edição.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrSwitch> spec,
  ) {
    return _SwitchStorybookView(spec: spec);
  }
}

class _SwitchStorybookView extends StatefulWidget {
  const _SwitchStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrSwitch> spec;

  @override
  Storybook<_SwitchStorybookView> createState() => _SwitchStorybookViewState();
}

class _SwitchStorybookViewState extends Storybook<_SwitchStorybookView>
    with TrStorybookThemeMixin<_SwitchStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrSwitch>>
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
      description: 'Define se o switch está ligado.',
      selectedValue: VariableOption(value: true),
      builders: _switchBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita a interação.',
      selectedValue: VariableOption(value: true),
      builders: _switchBuildersAll,
    ),
    AttributeModel(
      name: 'hasError',
      type: 'bool',
      description: 'Exibe mensagem de erro de validação.',
      selectedValue: VariableOption(value: false),
      builders: _switchBuildersAll,
    ),
  ];

  @override
  String get title => 'TrSwitch';

  @override
  String get description =>
      'Interruptor binário com rótulo, descrição, erro e suporte a teclado.';

  @override
  String get nameObjectInDisplay => 'TrSwitch';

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
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('value', false);
        _setAttribute('enabled', true);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('value', false);
        _setAttribute('enabled', true);
        _setAttribute('hasError', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('value', true);
        _setAttribute('enabled', false);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrSwitch.',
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
    final hasError = _knob<bool>('hasError') ?? false;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrSwitch>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrSwitch(
          value: value,
          enabled: enabled,
          label: const Text('Notificações push'),
          description: const Text(
            'Receba atualizações importantes em tempo real',
          ),
          error: hasError ? const Text('Ative para continuar') : null,
          onChanged: enabled
              ? (next) {
                  _setAttribute('value', next);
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
