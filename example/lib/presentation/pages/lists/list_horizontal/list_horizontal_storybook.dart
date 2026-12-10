import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _listHorizontalBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrListHorizontal] no preview.
enum ListHorizontalPresentationContext {
  categories(
    label: 'Categorias',
    caption: 'Atalhos compactos de categorias (small).',
  ),
  products(
    label: 'Produtos',
    caption: 'Produtos em destaque em cards (medium).',
  ),
  customers(
    label: 'Clientes',
    caption: 'Clientes recentes com mais detalhes (large).',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Lista sem título nem ação "Ver tudo".',
  );

  const ListHorizontalPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _ListHorizontalQuickPreset {
  const _ListHorizontalQuickPreset({
    required this.title,
    required this.size,
    required this.showHeader,
    required this.context,
  });

  final String title;
  final CardSize size;
  final bool showHeader;
  final ListHorizontalPresentationContext context;
}

const _quickPresets = <_ListHorizontalQuickPreset>[
  _ListHorizontalQuickPreset(
    title: 'Categorias (small)',
    size: CardSize.small,
    showHeader: true,
    context: ListHorizontalPresentationContext.categories,
  ),
  _ListHorizontalQuickPreset(
    title: 'Produtos (medium)',
    size: CardSize.medium,
    showHeader: true,
    context: ListHorizontalPresentationContext.products,
  ),
  _ListHorizontalQuickPreset(
    title: 'Clientes (large)',
    size: CardSize.large,
    showHeader: true,
    context: ListHorizontalPresentationContext.customers,
  ),
  _ListHorizontalQuickPreset(
    title: 'Sem cabeçalho',
    size: CardSize.small,
    showHeader: false,
    context: ListHorizontalPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildListHorizontalAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'showHeader',
      type: 'bool',
      description: 'Exibe título e botão "Ver tudo".',
      selectedValue: VariableOption(value: true),
      builders: _listHorizontalBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrListHorizontal].
class ListHorizontalStorybookPage extends StatefulWidget {
  /// Cria uma [ListHorizontalStorybookPage].
  const ListHorizontalStorybookPage({super.key});

  @override
  Storybook<ListHorizontalStorybookPage> createState() =>
      _ListHorizontalStorybookPageState();
}

class _ListHorizontalStorybookPageState
    extends Storybook<ListHorizontalStorybookPage>
    with TrStorybookThemeMixin<ListHorizontalStorybookPage> {
  ThemeData? _previewTheme;
  CardSize _size = CardSize.small;

  final ValueNotifier<ListHorizontalPresentationContext> _presentationContext =
      ValueNotifier<ListHorizontalPresentationContext>(
        ListHorizontalPresentationContext.categories,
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
  late final List<AttributeModel> attributes = _buildListHorizontalAttributes();

  @override
  String get title => 'TrListHorizontal';

  @override
  String get description =>
      'Lista horizontal com título opcional, ação "Ver tudo" e tamanhos '
      'small/medium/large/productTile. Alterne tamanho e cabeçalho.';

  @override
  String get nameObjectInDisplay => 'TrListHorizontal';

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

  void _applyQuickPreset(_ListHorizontalQuickPreset preset) {
    _setAttribute('showHeader', preset.showHeader);
    setState(() => _size = preset.size);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica tamanhos e cabeçalhos reais.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  List<Widget> _items(TrTheme ds) {
    const icons = <TrIconData>[
      TrIcons.user,
      TrIcons.briefcase,
      TrIcons.receipt,
      TrIcons.chartLine,
      TrIcons.calendar,
    ];
    return List<Widget>.generate(5, (index) {
      return Container(
        padding: EdgeInsets.all(ds.spacing.sm),
        decoration: BoxDecoration(
          color: ds.colors.primaryContainer,
          borderRadius: ds.borderRadius.sm,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TrIcon(
              icons[index % icons.length],
              size: 24,
              color: ds.colors.onPrimaryContainer,
            ),
            SizedBox(height: ds.spacing.xs),
            Text(
              'Item ${index + 1}',
              style: ds.typography.labelSmall.copyWith(
                color: ds.colors.onPrimaryContainer,
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildStage(TrTheme ds, ListHorizontalPresentationContext context) {
    final showHeader = _knob<bool>('showHeader') ?? true;
    return StorybookSurfaceCard(
      child: TrListHorizontal(
        title: showHeader ? 'Categorias' : null,
        onPressedShowAll: showHeader ? () {} : null,
        size: _size,
        items: _items(ds),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<ListHorizontalPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: ListHorizontalPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
