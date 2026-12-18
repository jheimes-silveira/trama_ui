import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrCollapsible`.
final class CollapsibleCode extends ComponentCodeTab<TrCollapsible> {
  /// Cria uma [CollapsibleCode].
  const CollapsibleCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      kind: DocumentationSnippetKind.basicUsage,
      title: 'Uso básico',
      code: '''
TrCollapsible(
  value: isExpanded ? 1.0 : 0.0,
  child: const Padding(
    padding: EdgeInsets.all(12),
    child: Text('Conteúdo expansível'),
  ),
)''',
    ),
    DocumentationCodeSnippet(
      kind: DocumentationSnippetKind.realScenario,
      title: 'Seção expansível com gatilho e estilo customizado',
      code: '''
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    TrButton(
      variant: TrButtonVariant.ghost,
      onPressed: () => setState(() => _expanded = !_expanded),
      child: Text(_expanded ? 'Ocultar resumo' : 'Ver resumo'),
    ),
    TrCollapsible(
      value: _expanded ? 1.0 : 0.0,
      style: const TrCollapsibleStyle(
        duration: Duration(milliseconds: 220),
        curve: Curves.easeInOutCubic,
      ),
      child: const Text('Plano Pro • Renovação em 15/05'),
    ),
  ],
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrCollapsible({required value, required child, ...})',
      whenToUse: 'Expande ou recolhe suavemente a extensão vertical ou horizontal de um filho.',
      requiredParameters: ['value', 'child'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'value',
      type: 'double',
      description: 'Fator de expansão normalizado entre 0.0 (recolhido) e 1.0 (expandido).',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
    ),
    DocumentationParameter(
      name: 'child',
      type: 'Widget',
      description: 'Widget revelado ou ocultado pela transição.',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrCollapsibleStyle?',
      description: 'Sobrescrita opcional de duração, curva e recorte.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'TrCollapsibleStyle.inherit(theme)',
    ),
    DocumentationParameter(
      name: 'axis',
      type: 'Axis',
      description: 'Eixo ao longo do qual o filho se expande e recolhe.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Axis.vertical',
    ),
    DocumentationParameter(
      name: 'alignment',
      type: 'AlignmentGeometry?',
      description: 'Alinhamento do filho dentro dos limites recortados durante a animação.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'topCenter (vertical) / centerStart (horizontal)',
    ),
    DocumentationParameter(
      name: 'clipBehavior',
      type: 'Clip?',
      description: 'Sobrescrita opcional de recorte. Recai em TrCollapsibleStyle.clipBehavior.',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'style.clipBehavior',
    ),
  ];

  @override
  String get styleName => 'TrCollapsibleStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'duration',
      type: 'Duration',
      description: 'Duração da animação de expandir e recolher.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Duration(milliseconds: 200)',
    ),
    DocumentationParameter(
      name: 'curve',
      type: 'Curve',
      description: 'Curva de interpolação aplicada à transição.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Curves.easeInOutCubic',
    ),
    DocumentationParameter(
      name: 'clipBehavior',
      type: 'Clip',
      description: 'Comportamento de recorte durante a animação.',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'Clip.hardEdge',
    ),
  ];
}
