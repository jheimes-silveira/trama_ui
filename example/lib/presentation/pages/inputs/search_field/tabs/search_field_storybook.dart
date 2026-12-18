import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _searchFieldBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrSearchField`.
final class SearchFieldStorybook extends ComponentStorybookTab<TrSearchField> {
  /// Cria uma [SearchFieldStorybook].
  const SearchFieldStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrSearchField>> get contexts => [
    DocumentationStorybookContext<TrSearchField>(
      id: 'catalog',
      label: 'Catálogo',
      caption: 'Busca principal no topo de uma vitrine de produtos.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Vitrine de Produtos',
                style: ds.typography.titleSmall.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              component,
            ],
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrSearchField>(
      id: 'orders',
      label: 'Pedidos',
      caption: 'Filtro rápido no cabeçalho de uma lista de pedidos.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Central de Pedidos',
                style: ds.typography.titleSmall.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              component,
            ],
          ),
        );
      },
    ),
    DocumentationStorybookContext<TrSearchField>(
      id: 'help',
      label: 'Central de Ajuda',
      caption: 'Pesquisa de artigos e dúvidas frequentes.',
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return StorybookSurfaceCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Como podemos ajudar?',
                style: ds.typography.titleSmall.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              component,
            ],
          ),
        );
      },
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: 'Produtos',
      description: 'Busca padrão de produtos no catálogo.',
    ),
    DocumentationStorybookScenario(
      name: 'Pedidos',
      description: 'Filtro por número de pedido ou cliente.',
    ),
    DocumentationStorybookScenario(
      name: 'Gatilho (readOnly)',
      description: 'Campo somente leitura para abrir tela de pesquisa.',
    ),
    DocumentationStorybookScenario(
      name: 'Ajuda',
      description: 'Busca de artigos na central de suporte.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrSearchField> spec,
  ) {
    return _SearchFieldStorybookView(spec: spec);
  }
}

class _SearchFieldStorybookView extends StatefulWidget {
  const _SearchFieldStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrSearchField> spec;

  @override
  Storybook<_SearchFieldStorybookView> createState() =>
      _SearchFieldStorybookViewState();
}

class _SearchFieldStorybookViewState
    extends Storybook<_SearchFieldStorybookView>
    with TrStorybookThemeMixin<_SearchFieldStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrSearchField>>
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
      name: 'hintText',
      type: 'String',
      description: 'Texto de dica exibido no campo vazio.',
      selectedValue: VariableOption(value: 'Buscar produtos...'),
      builders: _searchFieldBuildersAll,
    ),
    AttributeModel(
      name: 'readOnly',
      type: 'bool',
      description: 'Bloqueia edição direta, atuando como gatilho.',
      selectedValue: VariableOption(value: false),
      builders: _searchFieldBuildersAll,
    ),
  ];

  @override
  String get title => 'TrSearchField';

  @override
  String get description =>
      'Campo de busca em formato pílula com suporte a digitação direta e '
      'modo somente leitura.';

  @override
  String get nameObjectInDisplay => 'TrSearchField';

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
        _setAttribute('hintText', 'Buscar produtos...');
        _setAttribute('readOnly', false);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('hintText', 'Filtrar por #ID ou cliente...');
        _setAttribute('readOnly', false);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('hintText', 'Toque para pesquisar...');
        _setAttribute('readOnly', true);
        _presentationContext.value = widget.spec.contexts.last;
      default:
        _setAttribute('hintText', 'Buscar artigos de ajuda...');
        _setAttribute('readOnly', false);
        _presentationContext.value = widget.spec.contexts[2];
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrSearchField.',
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
    final hintText = _knob<String>('hintText') ?? 'Buscar produtos...';
    final readOnly = _knob<bool>('readOnly') ?? false;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrSearchField>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrSearchField(
          hintText: hintText,
          readOnly: readOnly,
          onTap: readOnly ? () {} : null,
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
