import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _selectGroupBuildersAll = <String>[''];

const _storybookGroupItems = <TrSelectGroupItem<String>>[
  TrSelectGroupItem(value: 'email', label: Text('E-mail')),
  TrSelectGroupItem(value: 'push', label: Text('Push mobile')),
  TrSelectGroupItem(value: 'sms', label: Text('SMS')),
];

/// Aba Storybook da documentação de `TrSelectGroup`.
final class SelectGroupStorybook
    extends ComponentStorybookTab<TrSelectGroup<String>> {
  /// Cria uma [SelectGroupStorybook].
  const SelectGroupStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrSelectGroup<String>>> get contexts => [
    DocumentationStorybookContext<TrSelectGroup<String>>(
      id: 'notifications',
      label: 'Notificações',
      caption: 'Escolha de canais em painel de preferências.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrSelectGroup<String>>(
      id: 'checkout',
      label: 'Checkout',
      caption: 'Seleção única de modalidade de envio.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrSelectGroup<String>>(
      id: 'permissions',
      label: 'Permissões',
      caption: 'Configuração de escopos em formulário de acesso.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Checkbox',
      description: 'Seleção múltipla habilitada.',
    ),
    DocumentationStorybookScenario(
      name: 'Rádio',
      description: 'Seleção única mutuamente exclusiva.',
    ),
    DocumentationStorybookScenario(
      name: 'Com erro',
      description: 'Exibe mensagem de validação.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Grupo bloqueado para edição.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrSelectGroup<String>> spec,
  ) {
    return _SelectGroupStorybookView(spec: spec);
  }
}

class _SelectGroupStorybookView extends StatefulWidget {
  const _SelectGroupStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrSelectGroup<String>> spec;

  @override
  Storybook<_SelectGroupStorybookView> createState() =>
      _SelectGroupStorybookViewState();
}

class _SelectGroupStorybookViewState
    extends Storybook<_SelectGroupStorybookView>
    with TrStorybookThemeMixin<_SelectGroupStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrSelectGroup<String>>>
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
      name: 'isRadio',
      type: 'bool',
      description: 'Alterna entre modo checkbox (false) e radio (true).',
      selectedValue: VariableOption(value: false),
      builders: _selectGroupBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita todo o grupo.',
      selectedValue: VariableOption(value: true),
      builders: _selectGroupBuildersAll,
    ),
    AttributeModel(
      name: 'hasError',
      type: 'bool',
      description: 'Exibe mensagem de erro de validação.',
      selectedValue: VariableOption(value: false),
      builders: _selectGroupBuildersAll,
    ),
  ];

  @override
  String get title => 'TrSelectGroup';

  @override
  String get description =>
      'Grupo de seleção em modo rádio ou checkbox integrado ao Form.';

  @override
  String get nameObjectInDisplay => 'TrSelectGroup';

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
        _setAttribute('isRadio', false);
        _setAttribute('enabled', true);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('isRadio', true);
        _setAttribute('enabled', true);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('isRadio', false);
        _setAttribute('enabled', true);
        _setAttribute('hasError', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('isRadio', false);
        _setAttribute('enabled', false);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrSelectGroup.',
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
    final isRadio = _knob<bool>('isRadio') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;
    final hasError = _knob<bool>('hasError') ?? false;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrSelectGroup<String>>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrSelectGroup<String>(
          key: ValueKey<bool>(isRadio),
          mode: isRadio ? TrSelectGroupMode.radio : TrSelectGroupMode.checkbox,
          label: const Text('Canais de notificação'),
          initialValue: const {'email'},
          enabled: enabled,
          error: hasError ? const Text('Selecione ao menos um canal') : null,
          items: _storybookGroupItems,
          onChanged: (_) {},
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
