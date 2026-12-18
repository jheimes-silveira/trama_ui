import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrSelect`.
final class SelectCode extends ComponentCodeTab<TrSelect<String>> {
  /// Cria uma [SelectCode].
  const SelectCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrSelect<String>(
  label: const Text('Cargo'),
  placeholder: 'Selecione um cargo',
  options: const [
    TrSelectOption(value: 'admin', label: 'Administrador'),
    TrSelectOption(value: 'editor', label: 'Editor'),
  ],
  onChanged: (value) => setState(() => _role = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrSelect.search',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'search',
      code: '''
TrSelect<String>.search(
  label: const Text('País'),
  searchPlaceholder: 'Filtrar país...',
  clearable: true,
  options: const [
    TrSelectOption(value: 'br', label: 'Brasil'),
    TrSelectOption(value: 'pt', label: 'Portugal'),
  ],
  onChanged: (value) => setState(() => _country = value),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Seções agrupadas com validação',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrSelect<String>(
  label: const Text('Região do servidor'),
  error: _region == null ? const Text('Selecione uma região') : null,
  sections: const [
    TrSelectSection(
      label: 'América do Sul',
      options: [TrSelectOption(value: 'sa-east-1', label: 'São Paulo')],
    ),
    TrSelectSection(
      label: 'América do Norte',
      options: [TrSelectOption(value: 'us-east-1', label: 'Virgínia')],
    ),
  ],
  onChanged: (value) => setState(() => _region = value),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrSelect({options, sections, controller, ...})',
      whenToUse:
          'Seleção única em listas curtas ou médias sem busca obrigatória.',
      requiredParameters: [],
      differencesFromDefault:
          'Construtor padrão (searchable: false por padrão).',
    ),
    DocumentationConstructor(
      name: 'search',
      signature: 'TrSelect.search({options, sections, searchPlaceholder, ...})',
      whenToUse:
          'Listas longas onde o usuário precisa filtrar opções por texto.',
      requiredParameters: [],
      differencesFromDefault:
          'Fixa searchable = true e omite o parâmetro searchable.',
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
      description: 'Lista plana de opções selecionáveis.',
    ),
    DocumentationParameter(
      name: 'sections',
      type: 'List<TrSelectSection<T>>',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'const []',
      description: 'Grupos de opções com cabeçalho de seção.',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrSelectController<T>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description: 'Controlador externo opcional. Mutuamente exclusivo com initialValue.',
    ),
    DocumentationParameter(
      name: 'initialValue',
      type: 'T?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Valor inicial quando controller é omitido.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<T?>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Callback chamado quando o valor selecionado muda ou é limpo.',
    ),
    DocumentationParameter(
      name: 'searchable',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      availableIn: ['TrSelect'],
      description: 'Exibe campo de busca no topo do popover.',
    ),
    DocumentationParameter(
      name: 'searchPlaceholder',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (TrLocalizations)',
      description: 'Placeholder do campo de busca interno.',
    ),
    DocumentationParameter(
      name: 'emptyText',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (TrLocalizations)',
      description: 'Mensagem exibida quando a busca não encontra resultados.',
    ),
    DocumentationParameter(
      name: 'placeholder',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (TrLocalizations)',
      description: 'Texto exibido no gatilho quando nada está selecionado.',
    ),
    DocumentationParameter(
      name: 'clearable',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Exibe botão para limpar a seleção atual.',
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
      description: 'Mensagem de erro exibida abaixo do campo.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Define se o seletor aceita interação.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrSelectStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrSelectStyle.inherit(theme)',
      description: 'Tokens visuais do gatilho, popover e opções.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo acessível anunciado para o gatilho.',
    ),
    DocumentationParameter(
      name: 'format',
      type: 'String Function(T value)?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Formatador de fallback quando o valor não corresponde a nenhuma opção.',
    ),
  ];

  @override
  String get styleName => 'TrSelectStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'backgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.surface',
      description: 'Cor de fundo do gatilho quando habilitado.',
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
      description: 'Cor da borda quando aberto ou focado.',
    ),
    DocumentationParameter(
      name: 'errorBorderColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.error',
      description: 'Cor da borda em estado de erro.',
    ),
    DocumentationParameter(
      name: 'popoverMaxHeight',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '280.0',
      description: 'Altura máxima da lista rolável no popover.',
    ),
    DocumentationParameter(
      name: 'selectedOptionBackgroundColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary (10%)',
      description: 'Fundo da opção atualmente selecionada na lista.',
    ),
  ];
}
