import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _tabsBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrTabs] no preview.
enum TabsPresentationContext {
  settings(
    label: 'Configurações',
    caption: 'Abas de preferências com um painel de conteúdo por seção.',
  ),
  productDetail(
    label: 'Produto',
    caption: 'Detalhes de produto divididos em descrição, ficha e avaliações.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada das abas sobre superfície neutra.',
  );

  const TabsPresentationContext({required this.label, required this.caption});

  final String label;
  final String caption;
}

class _TabsQuickPreset {
  const _TabsQuickPreset({
    required this.title,
    required this.initialIndex,
    required this.disableThird,
    required this.context,
  });

  final String title;
  final int initialIndex;
  final bool disableThird;
  final TabsPresentationContext context;
}

const _quickPresets = <_TabsQuickPreset>[
  _TabsQuickPreset(
    title: 'Primeira aba',
    initialIndex: 0,
    disableThird: false,
    context: TabsPresentationContext.settings,
  ),
  _TabsQuickPreset(
    title: 'Segunda aba',
    initialIndex: 1,
    disableThird: false,
    context: TabsPresentationContext.productDetail,
  ),
  _TabsQuickPreset(
    title: 'Com aba desabilitada',
    initialIndex: 0,
    disableThird: true,
    context: TabsPresentationContext.settings,
  ),
];

List<AttributeModel> _buildTabsAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'disableThird',
      type: 'bool',
      description: 'Desabilita a terceira aba.',
      selectedValue: VariableOption(value: false),
      builders: _tabsBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrTabs].
class TabsStorybookPage extends StatefulWidget {
  /// Cria uma [TabsStorybookPage].
  const TabsStorybookPage({super.key});

  @override
  Storybook<TabsStorybookPage> createState() => _TabsStorybookPageState();
}

class _TabsStorybookPageState extends Storybook<TabsStorybookPage>
    with TrStorybookThemeMixin<TabsStorybookPage> {
  ThemeData? _previewTheme;
  int _initialIndex = 0;

  final ValueNotifier<TabsPresentationContext> _presentationContext =
      ValueNotifier<TabsPresentationContext>(
        TabsPresentationContext.settings,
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
  late final List<AttributeModel> attributes = _buildTabsAttributes();

  @override
  String get title => 'TrTabs';

  @override
  String get description =>
      'Contêiner de abas com indicador animado, abas habilitadas/desabilitadas '
      'e navegação por teclado. Alterne contextos e estados.';

  @override
  String get nameObjectInDisplay => 'TrTabs';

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
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyQuickPreset(_TabsQuickPreset preset) {
    _setAttribute('disableThird', preset.disableThird);
    setState(() => _initialIndex = preset.initialIndex);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica aba inicial e estados de habilitação reais.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _panel(TrTheme ds, String title, String body) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceVariant,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: ds.typography.titleSmall),
          SizedBox(height: ds.spacing.xxs),
          Text(
            body,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStage(TrTheme ds, TabsPresentationContext context) {
    final disableThird = _knob<bool>('disableThird') ?? false;
    final labels = context == TabsPresentationContext.productDetail
        ? const <String>['Descrição', 'Ficha técnica', 'Avaliações']
        : const <String>['Geral', 'Aparência', 'Avançado'];

    return StorybookSurfaceCard(
      child: TrTabs(
        key: ValueKey<String>('${context.name}-$_initialIndex-$disableThird'),
        initialIndex: _initialIndex,
        children: <TrTabEntry>[
          for (var i = 0; i < labels.length; i++)
            TrTabEntry(
              label: Text(labels[i]),
              enabled: !(disableThird && i == 2),
              child: _panel(
                ds,
                labels[i],
                'Conteúdo da aba "${labels[i]}".',
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<TabsPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: TabsPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
