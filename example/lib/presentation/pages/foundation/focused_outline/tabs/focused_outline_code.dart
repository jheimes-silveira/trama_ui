import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrFocusedOutline`.
final class FocusedOutlineCode extends ComponentCodeTab<TrFocusedOutline> {
  /// Cria uma [FocusedOutlineCode].
  const FocusedOutlineCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      kind: DocumentationSnippetKind.basicUsage,
      title: 'Uso básico',
      code: '''
TrFocusedOutline(
  focused: isFocused,
  child: MyCustomButton(),
)''',
    ),
    DocumentationCodeSnippet(
      kind: DocumentationSnippetKind.realScenario,
      title: 'Controle customizado com foco por teclado',
      code: '''
Focus(
  onFocusChange: (hasFocus) => setState(() => _focused = hasFocus),
  child: TrFocusedOutline(
    focused: _focused,
    respectHighlightMode: true,
    borderRadius: BorderRadius.circular(12),
    child: Container(
      padding: const EdgeInsets.all(12),
      child: const Text('Card interativo'),
    ),
  ),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrFocusedOutline({required focused, required child, ...})',
      whenToUse: 'Desenha um anel de contorno de foco acessível ao redor de child sem alterar o layout.',
      requiredParameters: ['focused', 'child'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'focused',
      type: 'bool',
      description: 'Indica se o controle envolvido está atualmente focado.',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
    ),
    DocumentationParameter(
      name: 'child',
      type: 'Widget',
      description: 'Widget ao redor do qual o anel de foco é desenhado.',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrFocusedOutlineStyle?',
      description: 'Sobrescrita opcional de cor, raio, espessura e spacing.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'TrFocusedOutlineStyle.inherit(theme)',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry?',
      description: 'Sobrescrita opcional do raio de borda aplicada no lugar de style.borderRadius.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'style.borderRadius',
    ),
    DocumentationParameter(
      name: 'respectHighlightMode',
      type: 'bool',
      description: 'Quando true, exibe o anel apenas em FocusHighlightMode.traditional (teclado).',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
    ),
  ];

  @override
  String get styleName => 'TrFocusedOutlineStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'color',
      type: 'Color',
      description: 'Cor do traço do anel de foco.',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'theme.colors.primary',
    ),
    DocumentationParameter(
      name: 'borderRadius',
      type: 'BorderRadiusGeometry',
      description: 'Raio de borda do controle envolvido, expandido concentricamente por spacing.',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'theme.borderRadius.sm',
    ),
    DocumentationParameter(
      name: 'width',
      type: 'double',
      description: 'Espessura do traço do anel de foco.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '2.0',
    ),
    DocumentationParameter(
      name: 'spacing',
      type: 'double',
      description: 'Espaçamento externo entre o controle e o anel de foco.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '2.0',
    ),
  ];
}
