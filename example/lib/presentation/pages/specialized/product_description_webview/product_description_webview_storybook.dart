import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';
import 'product_description_webview_safe_preview.dart';

const _descriptionBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrProductDescriptionWebView] no preview.
enum ProductDescriptionWebViewPresentationContext {
  product(
    label: 'Produto',
    caption: 'Descrição completa na página do produto.',
  ),
  specs(
    label: 'Ficha técnica',
    caption: 'Tabela de especificações do produto.',
  ),
  empty(label: 'Vazio', caption: 'Produto sem descrição cadastrada.'),
  standalone(
    label: 'Isolado',
    caption: 'Fallback visual sobre superfície neutra para inspeção.',
  );

  const ProductDescriptionWebViewPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _DescriptionQuickPreset {
  const _DescriptionQuickPreset({
    required this.title,
    required this.description,
    required this.context,
  });

  final String title;
  final String description;
  final ProductDescriptionWebViewPresentationContext context;
}

const _productHtml = '''
<h2>Camiseta Algodão Premium</h2>
<p>Confeccionada em <strong>100% algodão</strong> com costuras reforçadas.</p>
<ul><li>5 cores</li><li>Lavável à máquina</li></ul>''';

const _specsHtml = '''
<h3>Especificações</h3>
<table>
  <tr><td>Peso</td><td>180g</td></tr>
  <tr><td>Tamanhos</td><td>P, M, G, GG</td></tr>
</table>''';

const _quickPresets = <_DescriptionQuickPreset>[
  _DescriptionQuickPreset(
    title: 'Produto',
    description: _productHtml,
    context: ProductDescriptionWebViewPresentationContext.product,
  ),
  _DescriptionQuickPreset(
    title: 'Ficha técnica',
    description: _specsHtml,
    context: ProductDescriptionWebViewPresentationContext.specs,
  ),
  _DescriptionQuickPreset(
    title: 'Sem descrição',
    description: '',
    context: ProductDescriptionWebViewPresentationContext.empty,
  ),
];

List<AttributeModel> _buildDescriptionAttributes() {
  return <AttributeModel>[
    AttributeModel.string(
      name: 'description',
      description: 'Descrição em HTML ou texto simples.',
      selectedValue: _productHtml,
      builders: _descriptionBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrProductDescriptionWebView].
///
/// Em ambientes sem WebView nativo (headless/preview), exibe o fallback visual
/// seguro [ProductDescriptionWebViewSafePreview] em vez de montar o
/// PlatformView.
class ProductDescriptionWebViewStorybookPage extends StatefulWidget {
  /// Cria uma [ProductDescriptionWebViewStorybookPage].
  const ProductDescriptionWebViewStorybookPage({super.key});

  @override
  Storybook<ProductDescriptionWebViewStorybookPage> createState() =>
      _ProductDescriptionWebViewStorybookPageState();
}

class _ProductDescriptionWebViewStorybookPageState
    extends Storybook<ProductDescriptionWebViewStorybookPage>
    with TrStorybookThemeMixin<ProductDescriptionWebViewStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<ProductDescriptionWebViewPresentationContext>
  _presentationContext =
      ValueNotifier<ProductDescriptionWebViewPresentationContext>(
        ProductDescriptionWebViewPresentationContext.product,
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
  late final List<AttributeModel> attributes = _buildDescriptionAttributes();

  @override
  String get title => 'TrProductDescriptionWebView';

  @override
  String get description =>
      'Descrição do produto (HTML ou texto) renderizada em WebView. Requer '
      'WebView nativo; neste preview é exibido um fallback visual seguro.';

  @override
  String get nameObjectInDisplay => 'TrProductDescriptionWebView';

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

  void _applyQuickPreset(_DescriptionQuickPreset preset) {
    _setAttribute('description', preset.description);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica descrições reais de produto e ficha técnica.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(
    TrTheme ds,
    ProductDescriptionWebViewPresentationContext context,
  ) {
    final raw = _knob<String>('description');
    final description = raw ?? '';

    return StorybookSurfaceCard(
      child: ProductDescriptionWebViewSafePreview(
        description: description,
        viewportHeight: 360,
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<
      ProductDescriptionWebViewPresentationContext
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: ProductDescriptionWebViewPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      maxWidth: 560,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
