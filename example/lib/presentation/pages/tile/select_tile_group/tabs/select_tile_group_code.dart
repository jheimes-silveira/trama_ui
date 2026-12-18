import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrSelectTileGroup`.
final class SelectTileGroupCode
    extends ComponentCodeTab<TrSelectTileGroup<String>> {
  /// Cria uma [SelectTileGroupCode].
  const SelectTileGroupCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrSelectTileGroup<String>(
  label: const Text('Frequência'),
  initialValue: const {'daily'},
  onChange: (values) {},
  children: const [
    TrSelectTile(value: 'daily', title: Text('Diário')),
    TrSelectTile(value: 'weekly', title: Text('Semanal')),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Seleção múltipla com validação em Form',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrSelectTileGroup<String>(
  label: const Text('Canais de notificação'),
  multiSelect: true,
  autovalidateMode: AutovalidateMode.onUserInteraction,
  validator: (values) =>
      (values == null || values.isEmpty) ? 'Selecione ao menos um canal.' : null,
  children: const [
    TrSelectTile(value: 'email', title: Text('E-mail')),
    TrSelectTile(value: 'push', title: Text('Push')),
  ],
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Customização de estilo via TrSelectTileGroupStyle',
      kind: DocumentationSnippetKind.styling,
      code: '''
final ds = TrTheme.of(context);

TrSelectTileGroup<String>(
  style: TrSelectTileGroupStyle.inherit(ds).copyWith(
    checkIconColor: ds.colors.secondary,
    checkIconSize: 20,
  ),
  children: const [
    TrSelectTile(value: 'a', title: Text('Opção A')),
  ],
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrSelectTileGroup<T>({required children, ...})',
      whenToUse:
          'Grupo selecionável (única ou múltipla) com suporte a FormField.',
      requiredParameters: ['children'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'children',
      type: 'List<TrSelectTile<T>>',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Lista ordenada de opções selecionáveis.',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TrSelectTileGroupController<T>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (interno)',
      description: 'Controlador externo opcional de seleção.',
    ),
    DocumentationParameter(
      name: 'initialValue',
      type: 'Set<T>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Valores iniciais usados quando controller é omitido.',
    ),
    DocumentationParameter(
      name: 'multiSelect',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Permite seleção múltipla no controlador interno.',
    ),
    DocumentationParameter(
      name: 'onChange',
      type: 'ValueChanged<Set<T>>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback invocado quando a seleção muda por interação.',
    ),
    DocumentationParameter(
      name: 'enabled',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Define se o grupo aceita interação.',
    ),
    DocumentationParameter(
      name: 'label',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo exibido acima do grupo.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Texto auxiliar exibido abaixo do grupo.',
    ),
    DocumentationParameter(
      name: 'error',
      type: 'Widget?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Erro explícito que substitui o erro do FormField.',
    ),
    DocumentationParameter(
      name: 'showDividers',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'true',
      description: 'Insere divisores entre tiles adjacentes.',
    ),
    DocumentationParameter(
      name: 'validator',
      type: 'FormFieldValidator<Set<T>>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Validador integrado ao FormField.',
    ),
    DocumentationParameter(
      name: 'onSaved',
      type: 'FormFieldSetter<Set<T>>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback de salvamento do FormField.',
    ),
    DocumentationParameter(
      name: 'autovalidateMode',
      type: 'AutovalidateMode',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'AutovalidateMode.disabled',
      description: 'Controla quando validator é executado no Form.',
    ),
    DocumentationParameter(
      name: 'style',
      type: 'TrSelectTileGroupStyle?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null → TrSelectTileGroupStyle.inherit(theme)',
      description: 'Sobrescrita opcional de estilo.',
    ),
    DocumentationParameter(
      name: 'semanticsLabel',
      type: 'String?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Rótulo acessível do grupo.',
    ),
  ];

  @override
  String get styleName => 'TrSelectTileGroupStyle';

  @override
  List<DocumentationParameter> get styleParameters => const [
    DocumentationParameter(
      name: 'tileGroupStyle',
      type: 'TrTileGroupStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrTileGroupStyle.inherit(theme)',
      description: 'Estilo encaminhado ao TrTileGroup subjacente.',
    ),
    DocumentationParameter(
      name: 'tileStyle',
      type: 'TrTileStyle',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'TrTileStyle.inherit(theme)',
      description: 'Estilo encaminhado a cada TrTile renderizado.',
    ),
    DocumentationParameter(
      name: 'checkIconColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.primary',
      description: 'Cor do ícone de marcação em tiles habilitados.',
    ),
    DocumentationParameter(
      name: 'disabledCheckIconColor',
      type: 'Color',
      isRequired: true,
      acceptsNull: false,
      defaultValue: 'colors.disabled',
      description: 'Cor do ícone de marcação em tiles desabilitados.',
    ),
    DocumentationParameter(
      name: 'checkIconSize',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '18.0',
      description: 'Tamanho do ícone de marcação padrão.',
    ),
  ];
}
