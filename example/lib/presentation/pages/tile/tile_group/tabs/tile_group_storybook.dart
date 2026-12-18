import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _tileGroupBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrTileGroup`.
final class TileGroupStorybook extends ComponentStorybookTab<TrTileGroup> {
  /// Cria uma [TileGroupStorybook].
  const TileGroupStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrTileGroup>> get contexts => [
    DocumentationStorybookContext<TrTileGroup>(
      id: 'settings',
      label: 'Configurações',
      caption: 'Seção agrupada dentro de uma tela de preferências.',
      contextBuilder: (context, component) => StorybookSurfaceCard(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: component,
        ),
      ),
    ),
    DocumentationStorybookContext<TrTileGroup>(
      id: 'modal',
      label: 'Painel Compacto',
      caption: 'Grupo inserido em largura reduzida.',
      contextBuilder: (context, component) => StorybookSurfaceCard(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: component,
        ),
      ),
    ),
    DocumentationStorybookContext<TrTileGroup>(
      id: 'form',
      label: 'Formulário',
      caption: 'Grupo com feedback de validação em fluxo de cadastro.',
      contextBuilder: (context, component) => StorybookSurfaceCard(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: component,
        ),
      ),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Padrão',
      description: 'Grupo com divisores e descrição.',
    ),
    DocumentationStorybookScenario(
      name: 'Sem divisores',
      description: 'Lista contínua sem separadores.',
    ),
    DocumentationStorybookScenario(
      name: 'Com erro',
      description: 'Borda e mensagem de erro ativas.',
    ),
    DocumentationStorybookScenario(
      name: 'Isolado',
      description: 'Inspeção direta do componente.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrTileGroup> spec,
  ) {
    return _TileGroupStorybookView(spec: spec);
  }
}

class _TileGroupStorybookView extends StatefulWidget {
  const _TileGroupStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrTileGroup> spec;

  @override
  Storybook<_TileGroupStorybookView> createState() =>
      _TileGroupStorybookViewState();
}

class _TileGroupStorybookViewState extends Storybook<_TileGroupStorybookView>
    with TrStorybookThemeMixin<_TileGroupStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrTileGroup>>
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
      name: 'showDividers',
      type: 'bool',
      description: 'Exibe TrDivider entre tiles adjacentes.',
      selectedValue: VariableOption(value: true),
      builders: _tileGroupBuildersAll,
    ),
    AttributeModel(
      name: 'hasError',
      type: 'bool',
      description: 'Ativa estado de erro no grupo.',
      selectedValue: VariableOption(value: false),
      builders: _tileGroupBuildersAll,
    ),
  ];

  @override
  String get title => 'TrTileGroup';

  @override
  String get description =>
      'Contêiner de superfície com borda e divisores automáticos para TrTile.';

  @override
  String get nameObjectInDisplay => 'TrTileGroup';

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
        _setAttribute('showDividers', true);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('showDividers', false);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('showDividers', true);
        _setAttribute('hasError', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('showDividers', true);
        _setAttribute('hasError', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrTileGroup.',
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
    final showDividers = _knob<bool>('showDividers') ?? true;
    final hasError = _knob<bool>('hasError') ?? false;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrTileGroup>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrTileGroup(
          label: const Text('Preferências'),
          description: const Text('Sincronizado automaticamente na nuvem.'),
          error: hasError
              ? const Text('Revise as permissões pendentes.')
              : null,
          showDividers: showDividers,
          children: [
            TrTile(
              prefix: const TrIcon(TrIcons.user),
              title: const Text('Perfil'),
              suffix: const TrIcon(TrIcons.chevronRight),
              onPress: () {},
            ),
            TrTile(
              prefix: const TrIcon(TrIcons.account),
              title: const Text('Segurança'),
              suffix: const TrIcon(TrIcons.chevronRight),
              onPress: () {},
            ),
          ],
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
