import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _searchFieldBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrSearchField] no preview interativo.
enum SearchFieldPresentationContext {
  catalog(
    label: 'Catálogo',
    caption: 'Busca de produtos em uma vitrine de e-commerce.',
  ),
  customers(
    label: 'Clientes',
    caption: 'Busca de clientes em uma listagem de CRM.',
  ),
  dashboard(
    label: 'Dashboard',
    caption: 'Filtro rápido de itens em um painel de métricas.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do campo sobre superfície neutra.',
  );

  const SearchFieldPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _SearchFieldQuickPreset {
  const _SearchFieldQuickPreset({
    required this.title,
    required this.autofocus,
    required this.context,
  });

  final String title;
  final bool autofocus;
  final SearchFieldPresentationContext context;
}

const _quickPresets = <_SearchFieldQuickPreset>[
  _SearchFieldQuickPreset(
    title: 'Catálogo',
    autofocus: false,
    context: SearchFieldPresentationContext.catalog,
  ),
  _SearchFieldQuickPreset(
    title: 'Autofocus',
    autofocus: true,
    context: SearchFieldPresentationContext.dashboard,
  ),
];

List<AttributeModel> _buildSearchFieldAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'autofocus',
      type: 'bool',
      description: 'Recebe foco automaticamente ao montar.',
      selectedValue: VariableOption(value: false),
      builders: _searchFieldBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrSearchField].
class SearchFieldStorybookPage extends StatefulWidget {
  /// Cria uma [SearchFieldStorybookPage].
  const SearchFieldStorybookPage({super.key});

  @override
  Storybook<SearchFieldStorybookPage> createState() =>
      _SearchFieldStorybookPageState();
}

class _SearchFieldStorybookPageState extends Storybook<SearchFieldStorybookPage>
    with TrStorybookThemeMixin<SearchFieldStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<SearchFieldPresentationContext> _presentationContext =
      ValueNotifier<SearchFieldPresentationContext>(
        SearchFieldPresentationContext.catalog,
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
  late final List<AttributeModel> attributes = _buildSearchFieldAttributes();

  @override
  String get title => 'TrSearchField';

  @override
  String get description =>
      'Campo de busca arredondado com ícone, autofocus e suporte a submit. '
      'Alterne contextos reais e inspecione knobs.';

  @override
  String get nameObjectInDisplay => 'TrSearchField';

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
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyQuickPreset(_SearchFieldQuickPreset preset) {
    _setAttribute('autofocus', preset.autofocus);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica autofocus e contexto de dados.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  String _hintFor(SearchFieldPresentationContext context) {
    return switch (context) {
      SearchFieldPresentationContext.catalog => 'Buscar produtos...',
      SearchFieldPresentationContext.customers => 'Buscar clientes...',
      SearchFieldPresentationContext.dashboard => 'Filtrar métricas...',
      SearchFieldPresentationContext.standalone => 'Buscar...',
    };
  }

  Widget _buildStage(TrTheme ds, SearchFieldPresentationContext context) {
    return StorybookSurfaceCard(
      child: TrSearchField(
        hintText: _hintFor(context),
        autofocus: _knob<bool>('autofocus') ?? false,
        onChanged: (_) {},
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<SearchFieldPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: SearchFieldPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
