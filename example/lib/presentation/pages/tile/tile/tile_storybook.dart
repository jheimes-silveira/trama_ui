import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _tileBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrTile] no preview interativo.
enum TilePresentationContext {
  settingsList(
    label: 'Configurações',
    caption: 'Linha de preferência com ícone inicial e navegação à direita.',
  ),
  orderList(
    label: 'Lista de pedidos',
    caption: 'Item de lista com metadados à direita (details) e chevron.',
  ),
  selectable(
    label: 'Selecionável',
    caption: 'Tile marcado como selecionado em um fluxo de escolha única.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do tile sobre uma superfície neutra.',
  );

  const TilePresentationContext({required this.label, required this.caption});

  final String label;
  final String caption;
}

class _TileQuickPreset {
  const _TileQuickPreset({
    required this.title,
    required this.tileTitle,
    required this.subtitle,
    required this.showPrefix,
    required this.showDetails,
    required this.showSuffix,
    required this.enabled,
    required this.selected,
    required this.context,
  });

  final String title;
  final String tileTitle;
  final String? subtitle;
  final bool showPrefix;
  final bool showDetails;
  final bool showSuffix;
  final bool enabled;
  final bool selected;
  final TilePresentationContext context;
}

const _quickPresets = <_TileQuickPreset>[
  _TileQuickPreset(
    title: 'Preferência',
    tileTitle: 'Notificações',
    subtitle: 'Alertas de pedidos e mensagens',
    showPrefix: true,
    showDetails: false,
    showSuffix: true,
    enabled: true,
    selected: false,
    context: TilePresentationContext.settingsList,
  ),
  _TileQuickPreset(
    title: 'Pedido com detalhe',
    tileTitle: 'Pedido #4821',
    subtitle: 'Cartão final 4821',
    showPrefix: true,
    showDetails: true,
    showSuffix: true,
    enabled: true,
    selected: false,
    context: TilePresentationContext.orderList,
  ),
  _TileQuickPreset(
    title: 'Selecionado',
    tileTitle: 'Plano Equipe',
    subtitle: 'R\$ 189,00 / mês',
    showPrefix: true,
    showDetails: false,
    showSuffix: true,
    enabled: true,
    selected: true,
    context: TilePresentationContext.selectable,
  ),
  _TileQuickPreset(
    title: 'Desabilitado',
    tileTitle: 'Verificação em duas etapas',
    subtitle: 'Disponível no plano Enterprise',
    showPrefix: true,
    showDetails: false,
    showSuffix: true,
    enabled: false,
    selected: false,
    context: TilePresentationContext.settingsList,
  ),
  _TileQuickPreset(
    title: 'Sem ícone',
    tileTitle: 'Sobre o aplicativo',
    subtitle: null,
    showPrefix: false,
    showDetails: true,
    showSuffix: true,
    enabled: true,
    selected: false,
    context: TilePresentationContext.standalone,
  ),
];

List<AttributeModel> _buildTileAttributes() {
  return <AttributeModel>[
    AttributeModel.string(
      name: 'title',
      description: 'Rótulo primário do tile.',
      selectedValue: 'Notificações',
      builders: _tileBuildersAll,
    ),
    AttributeModel.string(
      name: 'subtitle',
      description: 'Linha secundária opcional (vazio = sem subtítulo).',
      selectedValue: 'Alertas de pedidos e mensagens',
      canBeNull: true,
      builders: _tileBuildersAll,
    ),
    AttributeModel(
      name: 'showPrefix',
      type: 'bool',
      description: 'Exibe o ícone inicial do tile.',
      selectedValue: VariableOption(value: true),
      builders: _tileBuildersAll,
    ),
    AttributeModel(
      name: 'showDetails',
      type: 'bool',
      description: 'Exibe metadados à direita antes do suffix.',
      selectedValue: VariableOption(value: false),
      builders: _tileBuildersAll,
    ),
    AttributeModel(
      name: 'showSuffix',
      type: 'bool',
      description: 'Exibe o ícone final (chevron).',
      selectedValue: VariableOption(value: true),
      builders: _tileBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Se o tile aceita interação.',
      selectedValue: VariableOption(value: true),
      builders: _tileBuildersAll,
    ),
    AttributeModel(
      name: 'selected',
      type: 'bool',
      description: 'Se o tile está marcado como selecionado.',
      selectedValue: VariableOption(value: false),
      builders: _tileBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description: 'Rótulo acessível explícito (vazio/nulo = usa o texto).',
      selectedValue: null,
      canBeNull: true,
      builders: _tileBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrTile].
class TileStorybookPage extends StatefulWidget {
  /// Cria uma [TileStorybookPage].
  const TileStorybookPage({super.key});

  @override
  Storybook<TileStorybookPage> createState() => _TileStorybookPageState();
}

class _TileStorybookPageState extends Storybook<TileStorybookPage>
    with TrStorybookThemeMixin<TileStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<TilePresentationContext> _presentationContext =
      ValueNotifier<TilePresentationContext>(
        TilePresentationContext.settingsList,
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
  late final List<AttributeModel> attributes = _buildTileAttributes();

  @override
  String get title => 'TrTile';

  @override
  String get description =>
      'Linha interativa com prefix, title, subtitle, details e suffix, '
      'construída sobre TrTappable com suporte a teclado, foco e tema claro/escuro.';

  @override
  String get nameObjectInDisplay => 'TrTile';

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

  void _applyQuickPreset(_TileQuickPreset preset) {
    _setAttribute('title', preset.tileTitle);
    _setAttribute('subtitle', preset.subtitle);
    _setAttribute('showPrefix', preset.showPrefix);
    _setAttribute('showDetails', preset.showDetails);
    _setAttribute('showSuffix', preset.showSuffix);
    _setAttribute('enabled', preset.enabled);
    _setAttribute('selected', preset.selected);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description:
          'Aplica combinações reais de rótulos, ícones, metadados e estados.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  TrTile _buildActiveTile() {
    final rawTitle = _knob<String>('title');
    final title = (rawTitle != null && rawTitle.isNotEmpty) ? rawTitle : '—';
    final rawSubtitle = _knob<String>('subtitle');
    final subtitle = (rawSubtitle != null && rawSubtitle.isNotEmpty)
        ? rawSubtitle
        : null;
    final showPrefix = _knob<bool>('showPrefix') ?? false;
    final showDetails = _knob<bool>('showDetails') ?? false;
    final showSuffix = _knob<bool>('showSuffix') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;
    final selected = _knob<bool>('selected') ?? false;
    final rawSemantics = _knob<String>('semanticsLabel');
    final semantics = (rawSemantics != null && rawSemantics.isNotEmpty)
        ? rawSemantics
        : null;

    return TrTile(
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      prefix: showPrefix ? const TrIcon(TrIcons.notifications) : null,
      details: showDetails ? const Text('12 itens') : null,
      suffix: showSuffix ? const TrIcon(TrIcons.chevronRight) : null,
      enabled: enabled,
      selected: selected,
      semanticsLabel: semantics,
      onPress: enabled ? () {} : null,
    );
  }

  Widget _buildStage(TrTheme ds, TilePresentationContext context) {
    final tile = _buildActiveTile();

    if (context == TilePresentationContext.orderList) {
      return StorybookSurfaceCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            tile,
            TrDivider(),
            TrTile(
              title: const Text('Pedido #4790'),
              subtitle: const Text('Cartão final 4790'),
              prefix: const TrIcon(TrIcons.checkCircle),
              details: const Text('Pago'),
              suffix: const TrIcon(TrIcons.chevronRight),
              onPress: () {},
            ),
          ],
        ),
      );
    }

    return StorybookSurfaceCard(child: tile);
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<TilePresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: TilePresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
