// ignore_for_file: deprecated_member_use

import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrChosen`.
final class ChosenCode extends ComponentCodeTab<TrChosen<String>> {
  /// Cria uma [ChosenCode].
  const ChosenCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrChosen<String>(
  options: const [
    TrChosenOption(value: 'BR', label: 'Brasil'),
    TrChosenOption(value: 'PT', label: 'Portugal'),
  ],
  value: selectedCountry,
  onChanged: (value) => setState(() => selectedCountry = value),
  placeholder: 'Selecione um país...',
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Seleção múltipla de tecnologias no perfil',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrChosen<String>(
  options: const [
    TrChosenOption(value: 'flutter', label: 'Flutter'),
    TrChosenOption(value: 'dart', label: 'Dart'),
    TrChosenOption(value: 'kotlin', label: 'Kotlin'),
  ],
  value: null,
  values: selectedStacks,
  multiple: true,
  maxSelectedOptions: 3,
  allowClear: true,
  placeholder: 'Escolha até 3 tecnologias...',
  onChanged: (_) {},
  onMultipleChanged: (values) => setState(() => selectedStacks = values),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Wrappers de conveniência (TrChosenSingle e TrChosenMultiple)',
      kind: DocumentationSnippetKind.styling,
      code: '''
TrChosenSingle<String>(
  options: countries,
  value: selectedCountry,
  allowClear: true,
  size: TrChosenSize.medium,
  onChanged: (value) => setState(() => selectedCountry = value),
)

TrChosenMultiple<String>(
  options: stacks,
  values: selectedStacks,
  maxSelectedOptions: 3,
  onChanged: (values) => setState(() => selectedStacks = values),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Acessibilidade — placeholder descritivo e estado desabilitado',
      kind: DocumentationSnippetKind.accessibility,
      code: '''
TrChosen<String>(
  options: departments,
  value: selectedDepartment,
  placeholder: 'Selecione o departamento responsável',
  noResultsText: 'Nenhum departamento encontrado',
  disabled: !canEditDepartment,
  onChanged: (value) => setState(() => selectedDepartment = value),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrChosen<T>({...})',
      whenToUse:
          'Seleção única ou múltipla com busca, agrupamento e controle de tamanho. '
          '(Depreciado: prefira TrSelect / TrMultiSelect em novos fluxos.)',
      requiredParameters: ['options', 'value', 'onChanged'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'options',
      type: 'List<TrChosenOption<T>>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Lista de opções exibidas no dropdown, podendo conter grupos via children.',
    ),
    DocumentationParameter(
      name: 'value',
      type: 'T?',
      isRequired: true,
      acceptsNull: true,
      defaultValue: '—',
      description: 'Valor selecionado atualmente no modo de seleção única.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<T?>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description:
          'Callback disparado quando o valor selecionado muda no modo único.',
    ),
    DocumentationParameter(
      name: 'placeholder',
      type: 'String',
      isRequired: false,
      acceptsNull: false,
      defaultValue: "'Selecione...'",
      description: 'Texto exibido quando nenhum valor está selecionado e usado como rótulo semântico.',
    ),
    DocumentationParameter(
      name: 'multiple',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Ativa o modo de seleção múltipla com chips removíveis (requer values e onMultipleChanged).',
    ),
    DocumentationParameter(
      name: 'allowClear',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Exibe botão para limpar a seleção quando há ao menos um valor selecionado.',
    ),
    DocumentationParameter(
      name: 'allowSearch',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Habilita campo de busca dentro do dropdown quando options.length > disableSearchThreshold.',
    ),
    DocumentationParameter(
      name: 'disableSearchThreshold',
      type: 'int',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '10',
      description: 'Quantidade mínima de opções acima da qual o campo de busca é exibido.',
    ),
    DocumentationParameter(
      name: 'maxSelectedOptions',
      type: 'int?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Número máximo de opções selecionáveis simultaneamente no modo múltiplo.',
    ),
    DocumentationParameter(
      name: 'noResultsText',
      type: 'String',
      isRequired: false,
      acceptsNull: false,
      defaultValue: "'Nenhum resultado encontrado'",
      description:
          'Mensagem exibida quando a busca não encontra nenhuma opção.',
    ),
    DocumentationParameter(
      name: 'disabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Desabilita toda a interação com o componente.',
    ),
    DocumentationParameter(
      name: 'width',
      type: 'double?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Largura máxima fixa do gatilho e base de cálculo da largura do dropdown.',
    ),
    DocumentationParameter(
      name: 'onSearchChanged',
      type: 'ValueChanged<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Callback disparado sempre que o termo de busca é alterado.',
    ),
    DocumentationParameter(
      name: 'size',
      type: 'TrChosenSize',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'TrChosenSize.medium',
      description: 'Define altura mínima, espaçamento interno e tipografia do componente.',
    ),
    DocumentationParameter(
      name: 'values',
      type: 'List<T>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Lista de valores selecionados no modo de seleção múltipla.',
    ),
    DocumentationParameter(
      name: 'onMultipleChanged',
      type: 'void Function(List<T>)?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description:
          'Callback disparado com a nova lista de valores no modo múltiplo.',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'TrChosenSize',
      values: const [
        DocumentationEnumValue(
          name: 'TrChosenSize.small',
          description:
              'Altura mínima de 32px — compacto para tabelas e filtros inline.',
        ),
        DocumentationEnumValue(
          name: 'TrChosenSize.medium',
          description: 'Altura mínima de 48px — padrão para formulários.',
        ),
        DocumentationEnumValue(
          name: 'TrChosenSize.large',
          description: 'Altura mínima de 56px — expandido para maior destaque.',
        ),
      ],
    ),
  ];
}
