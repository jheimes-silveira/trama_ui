import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _paginationBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrPagination] no preview.
enum PaginationPresentationContext {
  tableList(
    label: 'Listagem',
    caption: 'Muitas páginas com elipses para tabelas e relatórios.',
  ),
  gallery(
    label: 'Galeria',
    caption: 'Poucas páginas para navegação de catálogo.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada da paginação sobre superfície neutra.',
  );

  const PaginationPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _PaginationQuickPreset {
  const _PaginationQuickPreset({
    required this.title,
    required this.totalPages,
    required this.initialPage,
    required this.showEdges,
    required this.context,
  });

  final String title;
  final int totalPages;
  final int initialPage;
  final bool showEdges;
  final PaginationPresentationContext context;
}

const _quickPresets = <_PaginationQuickPreset>[
  _PaginationQuickPreset(
    title: '12 páginas',
    totalPages: 12,
    initialPage: 1,
    showEdges: true,
    context: PaginationPresentationContext.tableList,
  ),
  _PaginationQuickPreset(
    title: 'Página do meio',
    totalPages: 12,
    initialPage: 6,
    showEdges: true,
    context: PaginationPresentationContext.tableList,
  ),
  _PaginationQuickPreset(
    title: 'Galeria (5)',
    totalPages: 5,
    initialPage: 2,
    showEdges: true,
    context: PaginationPresentationContext.gallery,
  ),
  _PaginationQuickPreset(
    title: 'Sem setas',
    totalPages: 8,
    initialPage: 4,
    showEdges: false,
    context: PaginationPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildPaginationAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'showEdges',
      type: 'bool',
      description: 'Exibe os controles de página anterior/próxima.',
      selectedValue: VariableOption(value: true),
      builders: _paginationBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrPagination].
class PaginationStorybookPage extends StatefulWidget {
  /// Cria uma [PaginationStorybookPage].
  const PaginationStorybookPage({super.key});

  @override
  Storybook<PaginationStorybookPage> createState() =>
      _PaginationStorybookPageState();
}

class _PaginationStorybookPageState extends Storybook<PaginationStorybookPage>
    with TrStorybookThemeMixin<PaginationStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<PaginationPresentationContext> _presentationContext =
      ValueNotifier<PaginationPresentationContext>(
        PaginationPresentationContext.tableList,
      );

  int _totalPages = 12;
  int _initialPage = 1;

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
  late final List<AttributeModel> attributes = _buildPaginationAttributes();

  @override
  String get title => 'TrPagination';

  @override
  String get description =>
      'Barra de paginação baseada em TrPaginationController, com limites '
      'estritos 1..totalPages e elipses. Alterne contextos e controles.';

  @override
  String get nameObjectInDisplay => 'TrPagination';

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

  void _applyQuickPreset(_PaginationQuickPreset preset) {
    _setAttribute('showEdges', preset.showEdges);
    setState(() {
      _totalPages = preset.totalPages;
      _initialPage = preset.initialPage;
    });
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica volumes de página e estados de navegação reais.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, PaginationPresentationContext context) {
    return StorybookSurfaceCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Mostrando $_initialPage de $_totalPages páginas',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.md),
          Center(
            child: TrPagination(
              key: ValueKey<String>('$_totalPages-$_initialPage'),
              totalPages: _totalPages,
              initialPage: _initialPage,
              showEdges: _knob<bool>('showEdges') ?? true,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<PaginationPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: PaginationPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
