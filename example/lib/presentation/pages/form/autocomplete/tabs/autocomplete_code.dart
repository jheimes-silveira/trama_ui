import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrAutocomplete`.
final class AutocompleteCode extends ComponentCodeTab<TrAutocomplete> {
  /// Cria uma [AutocompleteCode].
  const AutocompleteCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrAutocomplete(
  options: const ['Belo Horizonte', 'Curitiba', 'Rio de Janeiro', 'São Paulo'],
  label: const Text('Cidade'),
  hint: 'Digite para buscar',
  onSelected: (city) => debugPrint('Selecionada: \$city'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Filtro por substring com clearable e openOnFocus',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrAutocomplete(
  options: departments,
  label: const Text('Departamento'),
  description: const Text('Selecione o centro de custo responsável.'),
  hint: 'Digite ou escolha da lista',
  emptyText: 'Nenhum departamento encontrado',
  clearable: true,
  openOnFocus: true,
  filter: (query, options) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return options;
    return options
        .where((item) => item.toLowerCase().contains(q))
        .toList(growable: false);
  },
  onSelected: (value) => setState(() => _department = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrAutocompleteStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrAutocomplete(
  options: cities,
  style: TrAutocompleteStyle.inherit(ds).copyWith(
    popoverMaxHeight: 280,
    highlightedOptionBackgroundColor: ds.colors.secondary.withValues(alpha: 0.12),
  ),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Acessibilidade — Rótulo semântico explícito',
      kind: DocumentationSnippetKind.accessibility,
      code: '''
TrAutocomplete(
  options: cities,
  hint: 'Buscar cidade',
  semanticsLabel: 'Campo de busca de cidade de entrega',
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrAutocomplete({required options, ...})',
      whenToUse: 'Campo de texto com sugestões filtradas em popover ancorado e navegação por teclado.',
      requiredParameters: ['options'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'options',
      type: 'List<String>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Lista completa de sugestões candidatas.',
    ),
    DocumentationParameter(
      name: 'filter',
      type: 'TrAutocompleteFilter?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (prefixo case-insensitive)',
      description:
          'Função personalizada para filtrar options com base em query.',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrAutocompleteController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description:
          'Controlador externo opcional para leitura e seleção programática.',
    ),
    DocumentationParameter(
      name: 'focusNode',
      type: 'FocusNode?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description: 'FocusNode externo opcional para gerenciar foco.',
    ),
    DocumentationParameter(
      name: 'onSelected',
      type: 'ValueChanged<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Chamado quando uma sugestão é selecionada por clique ou Enter.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Chamado sempre que o texto do campo é alterado.',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo opcional exibido acima do campo via TrLabel.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Texto auxiliar opcional exibido abaixo do campo via TrLabel.',
    ),
    DocumentationParameter(
      name: 'error',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Mensagem de erro de validação exibida abaixo do campo.',
    ),
    DocumentationParameter(
      name: 'hint',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Placeholder exibido quando o campo está vazio.',
    ),
    DocumentationParameter(
      name: 'emptyText',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrLocalizations.emptySearchResults',
      description:
          'Mensagem exibida quando nenhuma sugestão corresponde à busca.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Controla se o campo está habilitado para interação.',
    ),
    DocumentationParameter(
      name: 'clearable',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Exibe botão de limpar quando o campo contém texto.',
    ),
    DocumentationParameter(
      name: 'openOnFocus',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description:
          'Abre o popover de sugestões imediatamente ao focar o campo.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrAutocompleteStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrAutocompleteStyle.inherit(theme)',
      description: 'Tokens visuais do campo, popover e itens de sugestão.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo semântico acessível para o campo de entrada.',
    ),
  ];

  @override
  String get styleName => 'TrAutocompleteStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'textFieldStyle',
      type: 'TrTextFieldStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrTextFieldStyle.inherit(theme)',
      description: 'Estilo repassado ao TrTextField interno.',
    ),
    DocumentationParameter(
      name: 'popoverStyle',
      type: 'TrPopoverStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrPopoverStyle.inherit(theme)',
      description:
          'Estilo do popover ancorado que envolve a lista de sugestões.',
    ),
    DocumentationParameter(
      name: 'popoverMaxHeight',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '240',
      description: 'Altura máxima da lista rolável de sugestões.',
    ),
    DocumentationParameter(
      name: 'optionTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodyMedium (onSurface)',
      description: 'Tipografia dos itens de sugestão em repouso.',
    ),
    DocumentationParameter(
      name: 'highlightedOptionTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodyMedium (primary, w600)',
      description: 'Tipografia do item destacado pela navegação por teclado.',
    ),
    DocumentationParameter(
      name: 'optionBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'Color(0x00000000)',
      description: 'Cor de fundo dos itens de sugestão em repouso.',
    ),
    DocumentationParameter(
      name: 'highlightedOptionBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary (alpha 0.1)',
      description: 'Cor de fundo do item destacado pelo teclado.',
    ),
    DocumentationParameter(
      name: 'optionPadding',
      type: 'EdgeInsetsGeometry',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'symmetric(horizontal: sm, vertical: xs + xxs)',
      description: 'Espaçamento interno de cada linha de sugestão.',
    ),
    DocumentationParameter(
      name: 'emptyTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'typography.bodyMedium (onSurfaceVariant)',
      description: 'Tipografia da mensagem exibida quando não há sugestões.',
    ),
  ];
}
