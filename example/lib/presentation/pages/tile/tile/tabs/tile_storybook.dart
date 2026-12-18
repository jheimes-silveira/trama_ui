import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _tileBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrTile`.
final class TileStorybook extends ComponentStorybookTab<TrTile> {
  /// Cria uma [TileStorybook].
  const TileStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrTile>> get contexts => [
    DocumentationStorybookContext<TrTile>(
      id: 'settings',
      label: 'Configurações',
      caption: 'Linha de navegação dentro de um painel de preferências.',
      contextBuilder: (context, component) => StorybookSurfaceCard(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: component,
        ),
      ),
    ),
    DocumentationStorybookContext<TrTile>(
      id: 'account',
      label: 'Conta',
      caption: 'Resumo de credenciais e segurança do usuário.',
      contextBuilder: (context, component) => StorybookSurfaceCard(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: component,
        ),
      ),
    ),
    DocumentationStorybookContext<TrTile>(
      id: 'compact',
      label: 'Lista Estreita',
      caption: 'Tile em largura reduzida simulando tela mobile.',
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
      description: 'Tile interativo completo.',
    ),
    DocumentationStorybookScenario(
      name: 'Selecionado',
      description: 'Estado ativo com destaque visual.',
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
    DocumentationStorybookSpec<TrTile> spec,
  ) {
    return _TileStorybookView(spec: spec);
  }
}

class _TileStorybookView extends StatefulWidget {
  const _TileStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrTile> spec;

  @override
  Storybook<_TileStorybookView> createState() => _TileStorybookViewState();
}

class _TileStorybookViewState extends Storybook<_TileStorybookView>
    with TrStorybookThemeMixin<_TileStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrTile>>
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
      description: 'Texto principal do tile.',
      selectedValue: VariableOption(value: 'Notificações'),
      builders: _tileBuildersAll,
    ),
    AttributeModel(
      name: 'subtitle',
      type: 'String',
      description: 'Texto secundário exibido abaixo do título.',
      selectedValue: VariableOption(value: 'Alertas por e-mail e push'),
      builders: _tileBuildersAll,
    ),
    AttributeModel(
      name: 'selected',
      type: 'bool',
      description: 'Marca o tile como selecionado.',
      selectedValue: VariableOption(value: false),
      builders: _tileBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita a interação.',
      selectedValue: VariableOption(value: true),
      builders: _tileBuildersAll,
    ),
  ];

  @override
  String get title => 'TrTile';

  @override
  String get description =>
      'Linha interativa de lista com prefix, title, subtitle, details e suffix.';

  @override
  String get nameObjectInDisplay => 'TrTile';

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
        _setAttribute('selected', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('selected', true);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('selected', false);
        _setAttribute('enabled', false);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('selected', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrTile.',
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
    final titleText = _knob<String>('title') ?? 'Notificações';
    final subtitleText = _knob<String>('subtitle') ?? '';
    final selected = _knob<bool>('selected') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrTile>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrTile(
          prefix: const TrIcon(TrIcons.bell),
          title: Text(titleText),
          subtitle: subtitleText.isNotEmpty ? Text(subtitleText) : null,
          details: const Text('Ativo'),
          suffix: const TrIcon(TrIcons.chevronRight),
          selected: selected,
          enabled: enabled,
          onPress: () {},
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
