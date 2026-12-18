import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrMultiSelect`.
final class MultiSelectCode extends ComponentCodeTab<TrMultiSelect<String>> {
  /// Cria uma [MultiSelectCode].
  const MultiSelectCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrMultiSelect<String>(
  label: const Text('Áreas'),
  options: const [
    TrSelectOption(value: 'backend', label: 'Backend'),
    TrSelectOption(value: 'frontend', label: 'Frontend'),
    TrSelectOption(value: 'mobile', label: 'Mobile'),
  ],
  initialValue: const {'mobile'},
  onChanged: (values) => debugPrint('Selecionados: \$values'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Permissões agrupadas com limites min/max',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrMultiSelect<String>(
  label: const Text('Permissões do perfil'),
  description: const Text('Escolha entre 1 e 4 permissões.'),
  min: 1,
  max: 4,
  clearable: true,
  sections: const [
    TrSelectSection(
      label: 'Faturamento',
      options: [
        TrSelectOption(value: 'billing.read', label: 'Visualizar faturas'),
        TrSelectOption(value: 'billing.pay', label: 'Aprovar pagamentos'),
      ],
    ),
  ],
  onChanged: (values) => setState(() => _permissions = values),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrMultiSelect.search',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'search',
      code: '''
TrMultiSelect<String>.search(
  label: const Text('Etiquetas'),
  searchPlaceholder: 'Filtrar etiquetas...',
  emptyText: 'Nenhuma etiqueta encontrada',
  clearable: true,
  options: tagOptions,
  onChanged: (values) => setState(() => _tags = values),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrMultiSelect<T>({options, sections, initialValue, ...})',
      whenToUse: 'Seleção múltipla com chips removíveis e popover ancorado.',
      requiredParameters: [],
      differencesFromDefault: 'Construtor padrão (searchable: false).',
    ),
    DocumentationConstructor(
      name: 'search',
      signature: 'TrMultiSelect<T>.search({options, sections, ...})',
      whenToUse: 'Listas longas que exigem busca em tempo real no popover.',
      requiredParameters: [],
      differencesFromDefault: 'Define searchable = true automaticamente.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'options',
      type: 'List<TrSelectOption<T>>',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'const []',
      description: 'Lista não agrupada de opções selecionáveis.',
    ),
    DocumentationParameter(
      name: 'sections',
      type: 'List<TrSelectSection<T>>',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'const []',
      description: 'Seções agrupadas de opções com cabeçalho.',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrMultiSelectController<T>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description: 'Controlador externo opcional (mutuamente exclusivo com initialValue).',
    ),
    DocumentationParameter(
      name: 'initialValue',
      type: 'Set<T>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Conjunto inicial selecionado quando controller é omitido.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<Set<T>>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Chamado quando o conjunto de valores selecionados muda.',
    ),
    DocumentationParameter(
      name: 'min',
      type: 'int',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '0',
      description: 'Quantidade mínima de itens selecionados (>= 0).',
    ),
    DocumentationParameter(
      name: 'max',
      type: 'int?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Quantidade máxima opcional de itens selecionados (>= min).',
    ),
    DocumentationParameter(
      name: 'searchable',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false (true em .search)',
      description: 'Exibe campo de busca no topo do popover.',
    ),
    DocumentationParameter(
      name: 'searchPlaceholder',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrLocalizations.searchPlaceholder',
      description: 'Placeholder do campo de busca.',
    ),
    DocumentationParameter(
      name: 'emptyText',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrLocalizations.emptySearchResults',
      description: 'Mensagem exibida quando a busca não retorna resultados.',
    ),
    DocumentationParameter(
      name: 'placeholder',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrLocalizations.selectPlaceholder',
      description: 'Texto exibido quando nenhum item está selecionado.',
    ),
    DocumentationParameter(
      name: 'clearable',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Exibe botão para limpar toda a seleção.',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo exibido acima do campo via TrLabel.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Texto auxiliar exibido abaixo do campo.',
    ),
    DocumentationParameter(
      name: 'error',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Mensagem de erro de validação.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Controla se o componente está habilitado.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrMultiSelectStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrMultiSelectStyle.inherit(theme)',
      description: 'Tokens visuais do gatilho, chips e popover.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo semântico acessível para o gatilho.',
    ),
    DocumentationParameter(
      name: 'format',
      type: 'String Function(T value)?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Formatador de fallback quando um valor não tem opção correspondente.',
    ),
  ];

  @override
  String get styleName => 'TrMultiSelectStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo do gatilho.',
    ),
    DocumentationParameter(
      name: 'borderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.outline',
      description: 'Cor da borda em repouso.',
    ),
    DocumentationParameter(
      name: 'focusedBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor da borda quando focado ou aberto.',
    ),
    DocumentationParameter(
      name: 'chipBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary (alpha 0.12)',
      description: 'Cor de fundo dos chips de itens selecionados.',
    ),
    DocumentationParameter(
      name: 'popoverMaxHeight',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '280',
      description: 'Altura máxima da lista rolável no popover.',
    ),
  ];
}
