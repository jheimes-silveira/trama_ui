import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _selectMenuTileBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrSelectMenuTile] no preview.
enum SelectMenuTilePresentationContext {
  languageSelector(
    label: 'Idioma',
    caption: 'Escolha do idioma da interface em configurações da conta.',
  ),
  currencySelector(
    label: 'Moeda',
    caption: 'Seleção da moeda exibida em preços e cobranças.',
  ),
  filterInList(
    label: 'Filtro de lista',
    caption: 'Menu de seleção embutido em uma barra de filtros de catálogo.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do tile de seleção sobre uma superfície neutra.',
  );

  const SelectMenuTilePresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _SelectMenuTileQuickPreset {
  const _SelectMenuTileQuickPreset({
    required this.title,
    required this.tileTitle,
    required this.subtitle,
    required this.showPrefix,
    required this.enabled,
    required this.context,
  });

  final String title;
  final String tileTitle;
  final String? subtitle;
  final bool showPrefix;
  final bool enabled;
  final SelectMenuTilePresentationContext context;
}

const _quickPresets = <_SelectMenuTileQuickPreset>[
  _SelectMenuTileQuickPreset(
    title: 'Idioma',
    tileTitle: 'Idioma',
    subtitle: 'Português (Brasil)',
    showPrefix: true,
    enabled: true,
    context: SelectMenuTilePresentationContext.languageSelector,
  ),
  _SelectMenuTileQuickPreset(
    title: 'Moeda',
    tileTitle: 'Moeda',
    subtitle: 'Real brasileiro (R\$)',
    showPrefix: true,
    enabled: true,
    context: SelectMenuTilePresentationContext.currencySelector,
  ),
  _SelectMenuTileQuickPreset(
    title: 'Filtro',
    tileTitle: 'Ordenar por',
    subtitle: 'Mais relevantes',
    showPrefix: false,
    enabled: true,
    context: SelectMenuTilePresentationContext.filterInList,
  ),
  _SelectMenuTileQuickPreset(
    title: 'Desabilitado',
    tileTitle: 'Região',
    subtitle: 'Disponível no plano Enterprise',
    showPrefix: true,
    enabled: false,
    context: SelectMenuTilePresentationContext.languageSelector,
  ),
  _SelectMenuTileQuickPreset(
    title: 'Sem subtítulo',
    tileTitle: 'Categoria',
    subtitle: null,
    showPrefix: false,
    enabled: true,
    context: SelectMenuTilePresentationContext.standalone,
  ),
];

List<AttributeModel> _buildSelectMenuTileAttributes() {
  return <AttributeModel>[
    AttributeModel.string(
      name: 'title',
      description: 'Rótulo primário do tile gatilho.',
      selectedValue: 'Idioma',
      builders: _selectMenuTileBuildersAll,
    ),
    AttributeModel.string(
      name: 'subtitle',
      description: 'Linha secundária opcional (vazio = sem subtítulo).',
      selectedValue: 'Português (Brasil)',
      canBeNull: true,
      builders: _selectMenuTileBuildersAll,
    ),
    AttributeModel(
      name: 'showPrefix',
      type: 'bool',
      description: 'Exibe o ícone inicial do tile gatilho.',
      selectedValue: VariableOption(value: true),
      builders: _selectMenuTileBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Se o tile aceita interação.',
      selectedValue: VariableOption(value: true),
      builders: _selectMenuTileBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description: 'Rótulo acessível explícito (vazio/nulo = usa o texto).',
      selectedValue: null,
      canBeNull: true,
      builders: _selectMenuTileBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrSelectMenuTile].
class SelectMenuTileStorybookPage extends StatefulWidget {
  /// Cria uma [SelectMenuTileStorybookPage].
  const SelectMenuTileStorybookPage({super.key});

  @override
  Storybook<SelectMenuTileStorybookPage> createState() =>
      _SelectMenuTileStorybookPageState();
}

class _SelectMenuTileStorybookPageState
    extends Storybook<SelectMenuTileStorybookPage>
    with TrStorybookThemeMixin<SelectMenuTileStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<SelectMenuTilePresentationContext> _presentationContext =
      ValueNotifier<SelectMenuTilePresentationContext>(
        SelectMenuTilePresentationContext.languageSelector,
      );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: TrTheme.light(),
          dark: TrTheme.dark(),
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
  late final List<AttributeModel> attributes = _buildSelectMenuTileAttributes();

  @override
  String get title => 'TrSelectMenuTile';

  @override
  String get description =>
      'Tile que abre um TrPopoverMenu ancorado de opções selecionáveis e '
      'reflete o valor escolhido no slot details do TrTile gatilho.';

  @override
  String get nameObjectInDisplay => 'TrSelectMenuTile';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = multipleThemeSettings.selectedThemes.currentTheme();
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

  void _applyQuickPreset(_SelectMenuTileQuickPreset preset) {
    _setAttribute('title', preset.tileTitle);
    _setAttribute('subtitle', preset.subtitle);
    _setAttribute('showPrefix', preset.showPrefix);
    _setAttribute('enabled', preset.enabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica rótulos, ícones, subtítulos e estados do tile gatilho.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildActiveTile() {
    final rawTitle = _knob<String>('title');
    final title = (rawTitle != null && rawTitle.isNotEmpty) ? rawTitle : '—';
    final rawSubtitle = _knob<String>('subtitle');
    final subtitle = (rawSubtitle != null && rawSubtitle.isNotEmpty)
        ? rawSubtitle
        : null;
    final showPrefix = _knob<bool>('showPrefix') ?? false;
    final enabled = _knob<bool>('enabled') ?? true;
    final rawSemantics = _knob<String>('semanticsLabel');
    final semantics = (rawSemantics != null && rawSemantics.isNotEmpty)
        ? rawSemantics
        : null;

    return TrSelectMenuTile<String>(
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle) : null,
      prefix: showPrefix ? const TrIcon(TrIcons.navigation) : null,
      initialValue: 'pt-BR',
      enabled: enabled,
      semanticsLabel: semantics,
      options: const <TrSelectMenuTileOption<String>>[
        TrSelectMenuTileOption<String>(
          value: 'pt-BR',
          title: Text('Português (Brasil)'),
          subtitle: Text('Idioma padrão da conta'),
        ),
        TrSelectMenuTileOption<String>(
          value: 'en-US',
          title: Text('English (US)'),
        ),
        TrSelectMenuTileOption<String>(
          value: 'es-ES',
          title: Text('Español'),
        ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, SelectMenuTilePresentationContext context) {
    return StorybookSurfaceCard(child: _buildActiveTile());
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<SelectMenuTilePresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: SelectMenuTilePresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
