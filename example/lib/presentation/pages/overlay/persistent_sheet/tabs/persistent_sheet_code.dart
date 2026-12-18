import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrPersistentSheet`.
final class PersistentSheetCode extends ComponentCodeTab<TrPersistentSheet> {
  /// Cria uma [PersistentSheetCode].
  const PersistentSheetCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrPersistentSheet(
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: const [
      Text('Resumo da seleção'),
    ],
  ),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Abertura imperativa com showTrPersistentSheet',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
final controller = showTrPersistentSheet(
  context: context,
  side: TrSheetSide.bottom,
  semanticsLabel: 'Ações em lote',
  builder: (sheetContext, sheetController) => Row(
    children: [
      const Expanded(child: Text('4 itens selecionados')),
      TrButton(variant: TrButtonVariant.outline, 
        onPressed: sheetController.close,
        child: const Text('Fechar'),
      ),
    ],
  ),
);''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrPersistentSheetStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrPersistentSheet(
  style: TrPersistentSheetStyle.inherit(ds).copyWith(
    maxHorizontalExtent: 420,
    maxVerticalRatio: 0.5,
  ),
  child: inspectorContent,
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrPersistentSheet({controller, child, builder, side, ...})',
      whenToUse: 'Renderizar uma folha não modal inline ou via TrScaffold.bottomSheet.',
      requiredParameters: [],
      differencesFromDefault: 'Construtor padrão (exige child ou builder).',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'controller',
      type: 'TrPersistentSheetController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description: 'Controlador externo para abrir/fechar programaticamente.',
    ),
    DocumentationParameter(
      name: 'child',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Conteúdo estático da folha (alternativa a builder).',
    ),
    DocumentationParameter(
      name: 'builder',
      type: 'TrPersistentSheetBuilder?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Construtor que recebe (context, controller).',
    ),
    DocumentationParameter(
      name: 'side',
      type: 'TrSheetSide',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrSheetSide.bottom',
      description: 'Borda de ancoragem (top, bottom, left ou right).',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrPersistentSheetStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrPersistentSheetStyle.inherit(theme)',
      description: 'Sobrescrita opcional de tokens visuais e de transição.',
    ),
    DocumentationParameter(
      name: 'constraints',
      type: 'BoxConstraints?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Restrições personalizadas de tamanho da superfície.',
    ),
    DocumentationParameter(
      name: 'draggable',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Habilita o gesto de arrastar para fechar a folha.',
    ),
    DocumentationParameter(
      name: 'showDragHandle',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Exibe a alça visual de arrasto.',
    ),
    DocumentationParameter(
      name: 'useSafeArea',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Aplica SafeArea ao conteúdo interno da folha.',
    ),
    DocumentationParameter(
      name: 'onClose',
      type: 'VoidCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback disparado quando a folha é fechada.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo acessível opcional para a região da folha.',
    ),
  ];

  @override
  String get styleName => 'TrPersistentSheetStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo da superfície da folha.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da borda ao longo da margem interna.',
    ),
    DocumentationParameter(
      name: 'dragHandleColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outline',
      description: 'Cor da alça de arrasto.',
    ),
    DocumentationParameter(
      name: 'maxHorizontalExtent',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '360.0',
      description: 'Largura máxima quando ancorada em left ou right.',
    ),
    DocumentationParameter(
      name: 'maxVerticalRatio',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '0.6',
      description: 'Fração máxima da altura quando ancorada em top ou bottom.',
    ),
    DocumentationParameter(
      name: 'transitionDuration',
      type: 'Duration',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Duration(milliseconds: 220)',
      description: 'Duração da animação de abertura e fechamento.',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'TrSheetSide',
      values: const [
        DocumentationEnumValue(
          name: 'TrSheetSide.bottom',
          description: 'Ancorada na borda inferior (padrão).',
        ),
        DocumentationEnumValue(
          name: 'TrSheetSide.top',
          description: 'Ancorada na borda superior.',
        ),
        DocumentationEnumValue(
          name: 'TrSheetSide.left',
          description: 'Ancorada na borda esquerda.',
        ),
        DocumentationEnumValue(
          name: 'TrSheetSide.right',
          description: 'Ancorada na borda direita.',
        ),
      ],
    ),
  ];
}
