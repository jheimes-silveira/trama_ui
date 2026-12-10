import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _tileGroupBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrTileGroup] no preview interativo.
enum TileGroupPresentationContext {
  settingsGroup(
    label: 'Configurações',
    caption: 'Grupo de preferências empilhadas com divisores entre as linhas.',
  ),
  accountGroup(
    label: 'Conta',
    caption: 'Bloco de opções da conta com rótulo de seção e descrição.',
  ),
  planOptions(
    label: 'Planos',
    caption: 'Lista de planos com erro de validação exibido abaixo do grupo.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do grupo sobre uma superfície neutra.',
  );

  const TileGroupPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _TileGroupQuickPreset {
  const _TileGroupQuickPreset({
    required this.title,
    required this.showDividers,
    required this.showLabel,
    required this.showDescription,
    required this.showError,
    required this.scrollable,
    required this.context,
  });

  final String title;
  final bool showDividers;
  final bool showLabel;
  final bool showDescription;
  final bool showError;
  final bool scrollable;
  final TileGroupPresentationContext context;
}

const _quickPresets = <_TileGroupQuickPreset>[
  _TileGroupQuickPreset(
    title: 'Preferências',
    showDividers: true,
    showLabel: false,
    showDescription: false,
    showError: false,
    scrollable: false,
    context: TileGroupPresentationContext.settingsGroup,
  ),
  _TileGroupQuickPreset(
    title: 'Com rótulo',
    showDividers: true,
    showLabel: true,
    showDescription: true,
    showError: false,
    scrollable: false,
    context: TileGroupPresentationContext.accountGroup,
  ),
  _TileGroupQuickPreset(
    title: 'Erro de validação',
    showDividers: true,
    showLabel: true,
    showDescription: false,
    showError: true,
    scrollable: false,
    context: TileGroupPresentationContext.planOptions,
  ),
  _TileGroupQuickPreset(
    title: 'Sem divisores',
    showDividers: false,
    showLabel: false,
    showDescription: false,
    showError: false,
    scrollable: false,
    context: TileGroupPresentationContext.standalone,
  ),
  _TileGroupQuickPreset(
    title: 'Com rolagem',
    showDividers: true,
    showLabel: true,
    showDescription: false,
    showError: false,
    scrollable: true,
    context: TileGroupPresentationContext.planOptions,
  ),
];

List<AttributeModel> _buildTileGroupAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'showDividers',
      type: 'bool',
      description: 'Insere TrDividers entre tiles adjacentes.',
      selectedValue: VariableOption(value: true),
      builders: _tileGroupBuildersAll,
    ),
    AttributeModel(
      name: 'showLabel',
      type: 'bool',
      description: 'Exibe o rótulo da seção acima do grupo.',
      selectedValue: VariableOption(value: false),
      builders: _tileGroupBuildersAll,
    ),
    AttributeModel(
      name: 'showDescription',
      type: 'bool',
      description: 'Exibe o texto auxiliar abaixo do grupo.',
      selectedValue: VariableOption(value: false),
      builders: _tileGroupBuildersAll,
    ),
    AttributeModel(
      name: 'showError',
      type: 'bool',
      description: 'Exibe a mensagem de erro abaixo do grupo.',
      selectedValue: VariableOption(value: false),
      builders: _tileGroupBuildersAll,
    ),
    AttributeModel(
      name: 'scrollable',
      type: 'bool',
      description: 'Limita a altura e habilita rolagem preguiçosa.',
      selectedValue: VariableOption(value: false),
      builders: _tileGroupBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrTileGroup].
class TileGroupStorybookPage extends StatefulWidget {
  /// Cria uma [TileGroupStorybookPage].
  const TileGroupStorybookPage({super.key});

  @override
  Storybook<TileGroupStorybookPage> createState() =>
      _TileGroupStorybookPageState();
}

class _TileGroupStorybookPageState extends Storybook<TileGroupStorybookPage>
    with TrStorybookThemeMixin<TileGroupStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<TileGroupPresentationContext> _presentationContext =
      ValueNotifier<TileGroupPresentationContext>(
        TileGroupPresentationContext.settingsGroup,
      );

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
  late final List<AttributeModel> attributes = _buildTileGroupAttributes();

  @override
  String get title => 'TrTileGroup';

  @override
  String get description =>
      'Agrupa tiles em uma superfície com borda, inserindo divisores entre as '
      'linhas e exibindo rótulo, descrição ou erro de validação.';

  @override
  String get nameObjectInDisplay => 'TrTileGroup';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = null;
    });
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    if (value == null) {
      attr.selectedValue = VariableOption(value: null);
    } else if (value is Enum) {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: '$value',
        textInSelectedOptions: value.name,
      );
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_TileGroupQuickPreset preset) {
    _setAttribute('showDividers', preset.showDividers);
    _setAttribute('showLabel', preset.showLabel);
    _setAttribute('showDescription', preset.showDescription);
    _setAttribute('showError', preset.showError);
    _setAttribute('scrollable', preset.scrollable);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica rótulos, divisores, rolagem e erro de validação.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildActiveGroup(TrTheme ds) {
    final showDividers = _knob<bool>('showDividers') ?? true;
    final showLabel = _knob<bool>('showLabel') ?? false;
    final showDescription = _knob<bool>('showDescription') ?? false;
    final showError = _knob<bool>('showError') ?? false;
    final scrollable = _knob<bool>('scrollable') ?? false;

    final tiles = <Widget>[
      TrTile(
        title: const Text('Notificações'),
        subtitle: const Text('Alertas de pedidos e mensagens'),
        prefix: const TrIcon(TrIcons.notifications),
        suffix: const TrIcon(TrIcons.chevronRight),
        onPress: () {},
      ),
      TrTile(
        title: const Text('Verificação em duas etapas'),
        subtitle: const Text('Camada extra de segurança no login'),
        prefix: const TrIcon(TrIcons.key),
        suffix: const TrIcon(TrIcons.chevronRight),
        onPress: () {},
      ),
      TrTile(
        title: const Text('Idioma'),
        subtitle: const Text('Português (Brasil)'),
        prefix: const TrIcon(TrIcons.navigation),
        suffix: const TrIcon(TrIcons.chevronRight),
        onPress: () {},
      ),
    ];

    return TrTileGroup(
      showDividers: showDividers,
      maxHeight: scrollable ? 160 : null,
      label: showLabel ? const Text('Preferências da conta') : null,
      description: showDescription
          ? const Text('Ajustes aplicados a todos os dispositivos.')
          : null,
      error: showError
          ? const Text('Selecione ao menos uma preferência.')
          : null,
      semanticsLabel: 'Grupo de preferências',
      children: tiles,
    );
  }

  Widget _buildStage(TrTheme ds, TileGroupPresentationContext context) {
    return StorybookSurfaceCard(child: _buildActiveGroup(ds));
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<TileGroupPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: TileGroupPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
