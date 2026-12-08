import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';
import 'document_viewer_safe_preview.dart';

const _documentViewerBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrDocumentViewer] no preview.
enum DocumentViewerPresentationContext {
  contract(
    label: 'Contrato',
    caption: 'Documento PDF contratual aberto em fullscreen.',
  ),
  image(
    label: 'Imagem',
    caption: 'Foto de produto com zoom e pan.',
  ),
  unsupported(
    label: 'Não suportado',
    caption: 'Arquivo sem viewer nativo, com caminho de download.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Fallback visual sobre superfície neutra para inspeção.',
  );

  const DocumentViewerPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _DocumentViewerQuickPreset {
  const _DocumentViewerQuickPreset({
    required this.title,
    required this.fileName,
    required this.kind,
    required this.context,
  });

  final String title;
  final String fileName;
  final DocumentViewerKind kind;
  final DocumentViewerPresentationContext context;
}

const _quickPresets = <_DocumentViewerQuickPreset>[
  _DocumentViewerQuickPreset(
    title: 'Contrato PDF',
    fileName: 'Contrato.pdf',
    kind: DocumentViewerKind.pdf,
    context: DocumentViewerPresentationContext.contract,
  ),
  _DocumentViewerQuickPreset(
    title: 'Foto de produto',
    fileName: 'foto-produto.jpg',
    kind: DocumentViewerKind.image,
    context: DocumentViewerPresentationContext.image,
  ),
  _DocumentViewerQuickPreset(
    title: 'Arquivo .zip',
    fileName: 'anexo.zip',
    kind: DocumentViewerKind.unsupported,
    context: DocumentViewerPresentationContext.unsupported,
  ),
];

List<AttributeModel> _buildDocumentViewerAttributes() {
  return <AttributeModel>[
    AttributeModel.enumType(
      name: 'kind',
      description: 'Tipo do documento exibido.',
      selectedValue: DocumentViewerKind.pdf,
      values: DocumentViewerKind.values,
      builders: _documentViewerBuildersAll,
    ),
    AttributeModel.string(
      name: 'fileName',
      description: 'Nome do arquivo exibido na barra superior.',
      selectedValue: 'Contrato.pdf',
      builders: _documentViewerBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrDocumentViewer].
///
/// Em ambientes sem renderização nativa (headless/preview), exibe o fallback
/// visual seguro [DocumentViewerSafePreview] em vez de montar o PlatformView.
class DocumentViewerStorybookPage extends StatefulWidget {
  /// Cria uma [DocumentViewerStorybookPage].
  const DocumentViewerStorybookPage({super.key});

  @override
  Storybook<DocumentViewerStorybookPage> createState() =>
      _DocumentViewerStorybookPageState();
}

class _DocumentViewerStorybookPageState
    extends Storybook<DocumentViewerStorybookPage>
    with TrStorybookThemeMixin<DocumentViewerStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<DocumentViewerPresentationContext> _presentationContext =
      ValueNotifier<DocumentViewerPresentationContext>(
        DocumentViewerPresentationContext.contract,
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
  late final List<AttributeModel> attributes = _buildDocumentViewerAttributes();

  @override
  String get title => 'TrDocumentViewer';

  @override
  String get description =>
      'Visualizador fullscreen de documentos e imagens. Requer renderização '
      'nativa; neste preview é exibido um fallback visual seguro.';

  @override
  String get nameObjectInDisplay => 'TrDocumentViewer';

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
    if (value is Enum) {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: '$value',
        textInSelectedOptions: value.name,
      );
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_DocumentViewerQuickPreset preset) {
    _setAttribute('kind', preset.kind);
    _setAttribute('fileName', preset.fileName);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica tipos reais de documento e seus fallbacks.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, DocumentViewerPresentationContext context) {
    final kind =
        _knob<DocumentViewerKind>('kind') ?? DocumentViewerKind.pdf;
    final rawName = _knob<String>('fileName');
    final fileName =
        (rawName == null || rawName.trim().isEmpty) ? 'documento' : rawName;

    return StorybookSurfaceCard(
      child: SizedBox(
        height: 360,
        child: DocumentViewerSafePreview(fileName: fileName, kind: kind),
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<DocumentViewerPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: DocumentViewerPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      maxWidth: 560,
      builder: (context, scenario) => _buildStage(TrTheme.of(context), scenario),
    );
  }
}
