import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';
import 'pdf_viewer_safe_preview.dart';

const _pdfViewerBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrPdfViewer] no preview.
enum PdfViewerPresentationContext {
  contract(
    label: 'Contrato',
    caption: 'Documento contratual com toolbar e navegação por páginas.',
  ),
  report(
    label: 'Relatório',
    caption: 'Relatório com indicador de página simples.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Documento sem toolbar sobre superfície neutra.',
  );

  const PdfViewerPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _PdfViewerQuickPreset {
  const _PdfViewerQuickPreset({
    required this.title,
    required this.fileName,
    required this.showToolbar,
    required this.canJumpToPage,
    required this.context,
  });

  final String title;
  final String fileName;
  final bool showToolbar;
  final bool canJumpToPage;
  final PdfViewerPresentationContext context;
}

const _quickPresets = <_PdfViewerQuickPreset>[
  _PdfViewerQuickPreset(
    title: 'Contrato',
    fileName: 'Contrato.pdf',
    showToolbar: true,
    canJumpToPage: true,
    context: PdfViewerPresentationContext.contract,
  ),
  _PdfViewerQuickPreset(
    title: 'Relatório',
    fileName: 'Relatório Mensal.pdf',
    showToolbar: true,
    canJumpToPage: false,
    context: PdfViewerPresentationContext.report,
  ),
  _PdfViewerQuickPreset(
    title: 'Sem toolbar',
    fileName: 'Documento.pdf',
    showToolbar: false,
    canJumpToPage: false,
    context: PdfViewerPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildPdfViewerAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'showToolbar',
      type: 'bool',
      description: 'Exibe a toolbar do visualizador.',
      selectedValue: VariableOption(value: true),
      builders: _pdfViewerBuildersAll,
    ),
    AttributeModel(
      name: 'canJumpToPage',
      type: 'bool',
      description: 'Exibe o indicador "atual / total".',
      selectedValue: VariableOption(value: true),
      builders: _pdfViewerBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrPdfViewer].
///
/// Em ambientes sem renderização nativa (headless/preview), exibe o fallback
/// visual seguro [PdfViewerSafePreview] em vez de montar o PlatformView.
class PdfViewerStorybookPage extends StatefulWidget {
  /// Cria uma [PdfViewerStorybookPage].
  const PdfViewerStorybookPage({super.key});

  @override
  Storybook<PdfViewerStorybookPage> createState() =>
      _PdfViewerStorybookPageState();
}

class _PdfViewerStorybookPageState extends Storybook<PdfViewerStorybookPage>
    with TrStorybookThemeMixin<PdfViewerStorybookPage> {
  ThemeData? _previewTheme;
  String _fileName = 'Contrato.pdf';

  final ValueNotifier<PdfViewerPresentationContext> _presentationContext =
      ValueNotifier<PdfViewerPresentationContext>(
        PdfViewerPresentationContext.contract,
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
  late final List<AttributeModel> attributes = _buildPdfViewerAttributes();

  @override
  String get title => 'TrPdfViewer';

  @override
  String get description =>
      'Visualizador de PDF do domínio Trama UI. Requer renderização nativa; '
      'neste preview é exibido um fallback visual seguro.';

  @override
  String get nameObjectInDisplay => 'TrPdfViewer';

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

  void _applyQuickPreset(_PdfViewerQuickPreset preset) {
    _setAttribute('showToolbar', preset.showToolbar);
    _setAttribute('canJumpToPage', preset.canJumpToPage);
    setState(() => _fileName = preset.fileName);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica contextos reais de documentos e toolbar.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, PdfViewerPresentationContext context) {
    final showToolbar = _knob<bool>('showToolbar') ?? true;
    final canJumpToPage = _knob<bool>('canJumpToPage') ?? true;
    return StorybookSurfaceCard(
      child: SizedBox(
        height: 360,
        child: PdfViewerSafePreview(
          fileName: _fileName,
          showToolbar: showToolbar,
          canJumpToPage: canJumpToPage,
        ),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<PdfViewerPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: PdfViewerPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
