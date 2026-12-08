import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _htmlTextBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrHtmlText] no preview.
enum HtmlTextPresentationContext {
  product(
    label: 'Produto',
    caption: 'Descrição de produto com destaque e link.',
  ),
  legal(
    label: 'Termos',
    caption: 'Termos legais com lista de condições.',
  ),
  feature(
    label: 'Recursos',
    caption: 'Lista de recursos do produto em um card.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Conteúdo rico sobre superfície neutra para inspeção.',
  );

  const HtmlTextPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _HtmlTextQuickPreset {
  const _HtmlTextQuickPreset({
    required this.title,
    required this.data,
    required this.truncate,
    required this.context,
  });

  final String title;
  final String data;
  final bool truncate;
  final HtmlTextPresentationContext context;
}

const _productHtml =
    '<p>Camiseta <strong>Algodão Premium</strong> com modelagem '
    'confortável e <a href="https://exemplo.com">5 cores</a>.</p>';

const _legalHtml =
    '<p>Ao comprar você concorda com:</p>'
    '<ul><li>Política de troca em 30 dias</li>'
    '<li>Garantia de 90 dias</li></ul>';

const _featureHtml =
    '<ul><li>Lavável à máquina</li><li>Não desbota</li>'
    '<li>Tecido respirável</li></ul>';

const _quickPresets = <_HtmlTextQuickPreset>[
  _HtmlTextQuickPreset(
    title: 'Produto',
    data: _productHtml,
    truncate: false,
    context: HtmlTextPresentationContext.product,
  ),
  _HtmlTextQuickPreset(
    title: 'Termos',
    data: _legalHtml,
    truncate: false,
    context: HtmlTextPresentationContext.legal,
  ),
  _HtmlTextQuickPreset(
    title: 'Truncado',
    data: _featureHtml,
    truncate: true,
    context: HtmlTextPresentationContext.feature,
  ),
];

List<AttributeModel> _buildHtmlTextAttributes() {
  return <AttributeModel>[
    AttributeModel.string(
      name: 'data',
      description: 'Conteúdo que pode conter marcação HTML.',
      selectedValue: _productHtml,
      builders: _htmlTextBuildersAll,
    ),
    AttributeModel(
      name: 'truncate',
      type: 'bool',
      description: 'Limita a 2 linhas com ellipsis.',
      selectedValue: VariableOption(value: false),
      builders: _htmlTextBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrHtmlText].
class HtmlTextStorybookPage extends StatefulWidget {
  /// Cria uma [HtmlTextStorybookPage].
  const HtmlTextStorybookPage({super.key});

  @override
  Storybook<HtmlTextStorybookPage> createState() =>
      _HtmlTextStorybookPageState();
}

class _HtmlTextStorybookPageState extends Storybook<HtmlTextStorybookPage>
    with TrStorybookThemeMixin<HtmlTextStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<HtmlTextPresentationContext> _presentationContext =
      ValueNotifier<HtmlTextPresentationContext>(
        HtmlTextPresentationContext.product,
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
  late final List<AttributeModel> attributes = _buildHtmlTextAttributes();

  @override
  String get title => 'TrHtmlText';

  @override
  String get description =>
      'Renderiza textos que podem conter HTML (descrições de produto, termos) '
      'mantendo tipografia e cores do TrTheme.';

  @override
  String get nameObjectInDisplay => 'TrHtmlText';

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

  void _applyQuickPreset(_HtmlTextQuickPreset preset) {
    _setAttribute('data', preset.data);
    _setAttribute('truncate', preset.truncate);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica conteúdos reais de produto, termos e recursos.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, HtmlTextPresentationContext context) {
    final rawData = _knob<String>('data');
    final data = (rawData == null || rawData.trim().isEmpty)
        ? '<p>Sem conteúdo</p>'
        : rawData;
    final truncate = _knob<bool>('truncate') ?? false;

    return StorybookSurfaceCard(
      child: TrHtmlText(
        data: data,
        style: ds.typography.bodyMedium.copyWith(color: ds.colors.onSurface),
        maxLines: truncate ? 2 : null,
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<HtmlTextPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: HtmlTextPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
