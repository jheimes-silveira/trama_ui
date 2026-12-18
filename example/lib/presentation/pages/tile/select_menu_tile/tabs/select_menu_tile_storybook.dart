import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _selectMenuTileBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrSelectMenuTile`.
final class SelectMenuTileStorybook
    extends ComponentStorybookTab<TrSelectMenuTile<String>> {
  /// Cria uma [SelectMenuTileStorybook].
  const SelectMenuTileStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrSelectMenuTile<String>>> get contexts =>
      [
        DocumentationStorybookContext<TrSelectMenuTile<String>>(
          id: 'settings',
          label: 'Configurações',
          caption: 'Preferência de idioma ou tema em linha única.',
          contextBuilder: (context, component) => StorybookSurfaceCard(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: component,
            ),
          ),
        ),
        DocumentationStorybookContext<TrSelectMenuTile<String>>(
          id: 'account',
          label: 'Privacidade',
          caption: 'Controle de visibilidade dentro do perfil.',
          contextBuilder: (context, component) => StorybookSurfaceCard(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: component,
            ),
          ),
        ),
        DocumentationStorybookContext<TrSelectMenuTile<String>>(
          id: 'mobile',
          label: 'Mobile',
          caption: 'Tile em largura compacta simulando tela estreita.',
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
      name: 'Padrão',
      description: 'Menu habilitado com valor inicial.',
    ),
    DocumentationStorybookScenario(
      name: 'Com subtítulo',
      description: 'Linha com descrição complementar.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Interação bloqueada.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrSelectMenuTile<String>> spec,
  ) {
    return _SelectMenuTileStorybookView(spec: spec);
  }
}

class _SelectMenuTileStorybookView extends StatefulWidget {
  const _SelectMenuTileStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrSelectMenuTile<String>> spec;

  @override
  Storybook<_SelectMenuTileStorybookView> createState() =>
      _SelectMenuTileStorybookViewState();
}

class _SelectMenuTileStorybookViewState
    extends Storybook<_SelectMenuTileStorybookView>
    with TrStorybookThemeMixin<_SelectMenuTileStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<
    DocumentationStorybookContext<TrSelectMenuTile<String>>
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
      name: 'title',
      type: 'String',
      description: 'Título do tile gatilho.',
      selectedValue: VariableOption(value: 'Idioma'),
      builders: _selectMenuTileBuildersAll,
    ),
    AttributeModel(
      name: 'showSubtitle',
      type: 'bool',
      description: 'Exibe subtítulo explicativo no tile.',
      selectedValue: VariableOption(value: false),
      builders: _selectMenuTileBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita a abertura do menu.',
      selectedValue: VariableOption(value: true),
      builders: _selectMenuTileBuildersAll,
    ),
  ];

  @override
  String get title => 'TrSelectMenuTile';

  @override
  String get description =>
      'Tile interativo que abre um TrPopoverMenu ancorado com opções selecionáveis.';

  @override
  String get nameObjectInDisplay => 'TrSelectMenuTile';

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
        _setAttribute('showSubtitle', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('showSubtitle', true);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('showSubtitle', false);
        _setAttribute('enabled', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('showSubtitle', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrSelectMenuTile.',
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
    final titleText = _knob<String>('title') ?? 'Idioma';
    final showSubtitle = _knob<bool>('showSubtitle') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrSelectMenuTile<String>>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrSelectMenuTile<String>(
          prefix: const TrIcon(TrIcons.tune),
          title: Text(titleText),
          subtitle: showSubtitle
              ? const Text('Aplicado em toda a interface')
              : null,
          initialValue: 'pt-BR',
          enabled: enabled,
          options: const [
            TrSelectMenuTileOption(
              value: 'pt-BR',
              title: Text('Português (BR)'),
            ),
            TrSelectMenuTileOption(value: 'en-US', title: Text('English (US)')),
            TrSelectMenuTileOption(value: 'es-ES', title: Text('Español')),
          ],
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
