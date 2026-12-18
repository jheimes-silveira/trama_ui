import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _selectTileGroupBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrSelectTileGroup`.
final class SelectTileGroupStorybook
    extends ComponentStorybookTab<TrSelectTileGroup<String>> {
  /// Cria uma [SelectTileGroupStorybook].
  const SelectTileGroupStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrSelectTileGroup<String>>> get contexts =>
      [
        DocumentationStorybookContext<TrSelectTileGroup<String>>(
          id: 'checkout',
          label: 'Checkout',
          caption: 'Seleção de frete ou plano dentro de um fluxo de compra.',
          contextBuilder: (context, component) => StorybookSurfaceCard(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: component,
            ),
          ),
        ),
        DocumentationStorybookContext<TrSelectTileGroup<String>>(
          id: 'settings',
          label: 'Preferências',
          caption: 'Ativação de canais de notificação no painel do usuário.',
          contextBuilder: (context, component) => StorybookSurfaceCard(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: component,
            ),
          ),
        ),
        DocumentationStorybookContext<TrSelectTileGroup<String>>(
          id: 'mobile',
          label: 'Mobile',
          caption: 'Grupo em largura compacta simulando tela estreita.',
          contextBuilder: (context, component) => StorybookSurfaceCard(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 300),
              child: component,
            ),
          ),
        ),
      ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Seleção única',
      description: 'Modo rádio com um item marcado.',
    ),
    DocumentationStorybookScenario(
      name: 'Seleção múltipla',
      description: 'Vários itens marcados simultaneamente.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Grupo bloqueado para interação.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrSelectTileGroup<String>> spec,
  ) {
    return _SelectTileGroupStorybookView(spec: spec);
  }
}

class _SelectTileGroupStorybookView extends StatefulWidget {
  const _SelectTileGroupStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrSelectTileGroup<String>> spec;

  @override
  Storybook<_SelectTileGroupStorybookView> createState() =>
      _SelectTileGroupStorybookViewState();
}

class _SelectTileGroupStorybookViewState
    extends Storybook<_SelectTileGroupStorybookView>
    with TrStorybookThemeMixin<_SelectTileGroupStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<
    DocumentationStorybookContext<TrSelectTileGroup<String>>
  >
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
      name: 'multiSelect',
      type: 'bool',
      description: 'Permite selecionar múltiplas opções.',
      selectedValue: VariableOption(value: false),
      builders: _selectTileGroupBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o grupo inteiro.',
      selectedValue: VariableOption(value: true),
      builders: _selectTileGroupBuildersAll,
    ),
  ];

  @override
  String get title => 'TrSelectTileGroup';

  @override
  String get description =>
      'Lista agrupada de tiles selecionáveis com seleção única ou múltipla.';

  @override
  String get nameObjectInDisplay => 'TrSelectTileGroup';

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
        _setAttribute('multiSelect', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('multiSelect', true);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('multiSelect', false);
        _setAttribute('enabled', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('multiSelect', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrSelectTileGroup.',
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
    final multiSelect = _knob<bool>('multiSelect') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrSelectTileGroup<String>>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrSelectTileGroup<String>(
          key: ValueKey<bool>(multiSelect),
          label: Text(multiSelect ? 'Canais de alerta' : 'Plano ativo'),
          multiSelect: multiSelect,
          enabled: enabled,
          initialValue: multiSelect ? const {'a', 'b'} : const {'a'},
          children: const [
            TrSelectTile<String>(
              value: 'a',
              title: Text('E-mail'),
              subtitle: Text('Resumo diário'),
            ),
            TrSelectTile<String>(
              value: 'b',
              title: Text('Push'),
              subtitle: Text('Alertas em tempo real'),
            ),
            TrSelectTile<String>(
              value: 'c',
              title: Text('SMS'),
              subtitle: Text('Somente incidentes críticos'),
            ),
          ],
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
