import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrSheet`.
final class SheetCode extends ComponentCodeTab<TrSheet> {
  /// Cria uma [SheetCode].
  const SheetCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

await showTrSheet<void>(
  context: context,
  side: TrSheetSide.bottom,
  builder: (ctx) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const Text('Filtros rápidos'),
      TrButton(variant: TrButtonVariant.primary, 
        onPressed: () => Navigator.of(ctx).pop(),
        child: const Text('Aplicar'),
      ),
    ],
  ),
);''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Gaveta lateral direita com retorno tipado',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
final updated = await showTrSheet<bool>(
  context: context,
  side: TrSheetSide.right,
  builder: (ctx) => TrSheet(
    side: TrSheetSide.right,
    semanticsLabel: 'Editar registro',
    child: EditRecordForm(
      onSaved: () => Navigator.of(ctx).pop(true),
    ),
  ),
);''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrSheet({required child, side, style, ...})',
      whenToUse:
          'Superfície modal ancorada em uma das quatro bordas da viewport.',
      requiredParameters: ['child'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'child',
      type: 'Widget',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Conteúdo principal exibido dentro do sheet.',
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
      type: 'TrSheetStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrSheetStyle.inherit(theme)',
      description: 'Tokens visuais, de tamanho e de transição.',
    ),
    DocumentationParameter(
      name: 'constraints',
      type: 'BoxConstraints?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Restrições personalizadas da superfície do sheet.',
    ),
    DocumentationParameter(
      name: 'draggable',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Habilita o gesto de arrastar para dispensar.',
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
      description: 'Aplica SafeArea ao conteúdo interno.',
    ),
    DocumentationParameter(
      name: 'onClose',
      type: 'VoidCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Callback opcional de fechamento quando usado fora de showTrSheet.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo acessível anunciado para a rota modal.',
    ),
  ];

  @override
  String get styleName => 'TrSheetStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo da superfície do sheet.',
    ),
    DocumentationParameter(
      name: 'barrierColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.scrim (55% alpha)',
      description: 'Cor do scrim desenhado atrás do sheet modal.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outlineVariant',
      description: 'Cor da borda na aresta interna do sheet.',
    ),
    DocumentationParameter(
      name: 'maxHorizontalExtent',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '380.0',
      description: 'Largura máxima para sheets laterais (left/right).',
    ),
    DocumentationParameter(
      name: 'maxVerticalRatio',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '0.85',
      description: 'Fração máxima da altura para sheets superior/inferior.',
    ),
    DocumentationParameter(
      name: 'transitionDuration',
      type: 'Duration',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Duration(milliseconds: 250)',
      description: 'Duração da transição de entrada e saída.',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'TrSheetSide',
      values: const [
        DocumentationEnumValue(
          name: 'TrSheetSide.bottom',
          description: 'Ancorado na borda inferior (padrão).',
        ),
        DocumentationEnumValue(
          name: 'TrSheetSide.top',
          description: 'Ancorado na borda superior.',
        ),
        DocumentationEnumValue(
          name: 'TrSheetSide.left',
          description: 'Ancorado na borda esquerda.',
        ),
        DocumentationEnumValue(
          name: 'TrSheetSide.right',
          description: 'Ancorado na borda direita.',
        ),
      ],
    ),
  ];
}
