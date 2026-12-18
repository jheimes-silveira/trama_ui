import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _listHorizontalBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrListHorizontal`.
final class ListHorizontalStorybook
    extends ComponentStorybookTab<TrListHorizontal> {
  /// Cria uma [ListHorizontalStorybook].
  const ListHorizontalStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrListHorizontal>> get contexts => [
    DocumentationStorybookContext<TrListHorizontal>(
      id: 'home_section',
      label: 'Seção da Home',
      caption: 'Faixa horizontal integrada ao feed principal.',
      contextBuilder: (context, component) {
        return StorybookSurfaceCard(child: component);
      },
    ),
    DocumentationStorybookContext<TrListHorizontal>(
      id: 'catalog_shelf',
      label: 'Prateleira de Catálogo',
      caption: 'Exibição de produtos com ação Ver tudo.',
      contextBuilder: (context, component) {
        return StorybookSurfaceCard(child: component);
      },
    ),
    DocumentationStorybookContext<TrListHorizontal>(
      id: 'editorial_banners',
      label: 'Banners Editoriais',
      caption: 'Coleções destacadas em formato banner.',
      contextBuilder: (context, component) {
        return StorybookSurfaceCard(child: component);
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Small com Ver tudo',
      description: 'Cards compactos 220x96 com cabeçalho completo.',
    ),
    DocumentationStorybookScenario(
      name: 'Medium banners',
      description: 'Banners de 160px envolvidos em TrCard.',
    ),
    DocumentationStorybookScenario(
      name: 'Large editorial',
      description: 'Banners amplos de 200px.',
    ),
    DocumentationStorybookScenario(
      name: 'ProductTile',
      description: 'Tiles verticais de 172x340px.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrListHorizontal> spec,
  ) {
    return _ListHorizontalStorybookView(spec: spec);
  }
}

class _ListHorizontalStorybookView extends StatefulWidget {
  const _ListHorizontalStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrListHorizontal> spec;

  @override
  Storybook<_ListHorizontalStorybookView> createState() =>
      _ListHorizontalStorybookViewState();
}

class _ListHorizontalStorybookViewState
    extends Storybook<_ListHorizontalStorybookView>
    with TrStorybookThemeMixin<_ListHorizontalStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrListHorizontal>>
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
      type: 'String?',
      description: 'Título da seção no cabeçalho.',
      selectedValue: VariableOption(value: 'Destaques da Semana'),
      builders: _listHorizontalBuildersAll,
    ),
    AttributeModel(
      name: 'showAll',
      type: 'bool',
      description: 'Exibe o botão "Ver tudo" no cabeçalho.',
      selectedValue: VariableOption(value: true),
      builders: _listHorizontalBuildersAll,
    ),
    AttributeModel(
      name: 'size',
      type: 'CardSize',
      description:
          'Preset de tamanho dos itens (small, medium, large, productTile).',
      selectedValue: VariableOption(value: CardSize.small),
      builders: _listHorizontalBuildersAll,
    ),
  ];

  @override
  String get title => 'TrListHorizontal';

  @override
  String get description =>
      'Lista horizontal com cabeçalho opcional e presets de tamanho CardSize.';

  @override
  String get nameObjectInDisplay => 'TrListHorizontal';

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
        _setAttribute('title', 'Destaques da Semana');
        _setAttribute('showAll', true);
        _setAttribute('size', CardSize.small);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('title', 'Campanhas');
        _setAttribute('showAll', false);
        _setAttribute('size', CardSize.medium);
        _presentationContext.value = widget.spec.contexts[2];
      case 2:
        _setAttribute('title', 'Editorial');
        _setAttribute('showAll', false);
        _setAttribute('size', CardSize.large);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('title', 'Mais Vendidos');
        _setAttribute('showAll', true);
        _setAttribute('size', CardSize.productTile);
        _presentationContext.value = widget.spec.contexts[1];
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrListHorizontal.',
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
    final titleText = _knob<String>('title') ?? '';
    final showAll = _knob<bool>('showAll') ?? true;
    final size = _knob<CardSize>('size') ?? CardSize.small;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrListHorizontal>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final ds = TrTheme.of(context);
        final items = <Widget>[
          for (var i = 1; i <= 3; i++)
            Container(
              color: i.isOdd
                  ? ds.colors.primaryContainer
                  : ds.colors.secondaryContainer,
              padding: EdgeInsets.all(ds.spacing.md),
              alignment: Alignment.centerLeft,
              child: Text(
                'Item $i',
                style: ds.typography.titleSmall.copyWith(
                  color: i.isOdd
                      ? ds.colors.onPrimaryContainer
                      : ds.colors.onSecondaryContainer,
                ),
              ),
            ),
        ];
        final component = TrListHorizontal(
          title: titleText.isEmpty ? null : titleText,
          onPressedShowAll: showAll ? () {} : null,
          size: size,
          items: items,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
