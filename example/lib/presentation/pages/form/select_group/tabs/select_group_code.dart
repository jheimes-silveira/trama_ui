import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrSelectGroup`.
final class SelectGroupCode extends ComponentCodeTab<TrSelectGroup<String>> {
  /// Cria uma [SelectGroupCode].
  const SelectGroupCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrSelectGroup<String>(
  label: const Text('Interesses'),
  mode: TrSelectGroupMode.checkbox,
  items: const [
    TrSelectGroupItem(value: 'ui', label: Text('Design System')),
    TrSelectGroupItem(value: 'mobile', label: Text('Flutter')),
  ],
  onChanged: (values) => setState(() => _selected = values),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrSelectGroup.radio',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'radio',
      code: '''
TrSelectGroup<String>.radio(
  label: const Text('Tipo de conta'),
  initialValue: 'pf',
  items: const [
    TrSelectGroupItem(value: 'pf', label: Text('Pessoa Física')),
    TrSelectGroupItem(value: 'pj', label: Text('Pessoa Jurídica')),
  ],
  onChanged: (values) => setState(() => _accountType = values.first),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Construtor nomeado — TrSelectGroup.checkbox',
      kind: DocumentationSnippetKind.namedConstructor,
      constructorName: 'checkbox',
      code: '''
TrSelectGroup<String>.checkbox(
  label: const Text('Notificações'),
  initialValue: const {'email'},
  items: const [
    TrSelectGroupItem(value: 'email', label: Text('E-mail')),
    TrSelectGroupItem(value: 'push', label: Text('Push')),
  ],
  validator: (v) => (v == null || v.isEmpty) ? 'Escolha ao menos um' : null,
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Controlador com mínimo e máximo',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
final _controller = TrSelectGroupController<String>.checkbox(
  value: {'email'},
  min: 1,
  max: 2,
);

TrSelectGroup<String>.checkbox(
  label: const Text('Escolha até 2 canais'),
  controller: _controller,
  items: const [
    TrSelectGroupItem(value: 'email', label: Text('E-mail')),
    TrSelectGroupItem(value: 'push', label: Text('Push')),
    TrSelectGroupItem(value: 'sms', label: Text('SMS')),
  ],
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrSelectGroup({required items, mode, ...})',
      whenToUse: 'Quando o modo (radio/checkbox) é dinâmico ou definido pelo controller.',
      requiredParameters: ['items'],
      differencesFromDefault: 'Construtor padrão.',
    ),
    DocumentationConstructor(
      name: 'radio',
      signature: 'TrSelectGroup.radio({required items, T? initialValue, ...})',
      whenToUse:
          'Seleção única mutuamente exclusiva com valor inicial tipado T?.',
      requiredParameters: ['items'],
      differencesFromDefault:
          'Fixa mode: TrSelectGroupMode.radio e aceita initialValue: T?.',
    ),
    DocumentationConstructor(
      name: 'checkbox',
      signature:
          'TrSelectGroup.checkbox({required items, Set<T>? initialValue, ...})',
      whenToUse: 'Seleção múltipla de itens com integração a Form.',
      requiredParameters: ['items'],
      differencesFromDefault: 'Fixa mode: TrSelectGroupMode.checkbox.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'items',
      type: 'List<TrSelectGroupItem<T>>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Lista de opções renderizadas no grupo.',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrSelectGroupController<T>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Controlador externo com suporte a min/max. Exclusivo com initialValue.',
    ),
    DocumentationParameter(
      name: 'initialValue',
      type: 'Set<T>? / T?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description:
          'Seleção inicial quando controller é omitido (T? em .radio).',
    ),
    DocumentationParameter(
      name: 'mode',
      type: 'TrSelectGroupMode?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'TrSelectGroupMode.checkbox',
      availableIn: ['TrSelectGroup'],
      description: 'Define se os itens usam TrRadio ou TrCheckbox.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<Set<T>>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback chamado com o conjunto atualizado de valores.',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo principal do grupo via TrLabel.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Texto auxiliar do grupo.',
    ),
    DocumentationParameter(
      name: 'error',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Erro manual (complementa validator do FormField).',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrSelectGroupStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrSelectGroupStyle.inherit(theme)',
      description:
          'Tokens de espaçamento e estilos de rótulo, rádio e checkbox.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo acessível para o grupo.',
    ),
    DocumentationParameter(
      name: 'validator',
      type: 'FormFieldValidator<Set<T>>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Função de validação integrada ao Form do Flutter.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Habilita ou bloqueia todos os itens do grupo.',
    ),
  ];

  @override
  String get styleName => 'TrSelectGroupStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'itemSpacing',
      type: 'double',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'spacing.sm',
      description: 'Espaçamento vertical entre os itens do grupo.',
    ),
    DocumentationParameter(
      name: 'labelStyle',
      type: 'TrLabelStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrLabelStyle.inherit(theme)',
      description: 'Estilo do TrLabel do grupo.',
    ),
    DocumentationParameter(
      name: 'radioStyle',
      type: 'TrRadioStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrRadioStyle.inherit(theme)',
      description: 'Estilo encaminhado aos itens no modo rádio.',
    ),
    DocumentationParameter(
      name: 'checkboxStyle',
      type: 'TrCheckboxStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrCheckboxStyle.inherit(theme)',
      description: 'Estilo encaminhado aos itens no modo checkbox.',
    ),
    DocumentationParameter(
      name: 'errorTextStyle',
      type: 'TextStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'labelStyle.errorTextStyle',
      description: 'Estilo da mensagem de erro de validação.',
    ),
  ];

  @override
  List<DocumentationEnumReference> get enums => [
    DocumentationEnumReference(
      name: 'TrSelectGroupMode',
      values: const [
        DocumentationEnumValue(
          name: 'TrSelectGroupMode.radio',
          description:
              'Seleção única mutuamente exclusiva renderizada com TrRadio.',
        ),
        DocumentationEnumValue(
          name: 'TrSelectGroupMode.checkbox',
          description: 'Seleção múltipla renderizada com TrCheckbox.',
        ),
      ],
    ),
  ];
}
