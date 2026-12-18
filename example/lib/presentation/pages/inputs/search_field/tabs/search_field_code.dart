import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrSearchField`.
final class SearchFieldCode extends ComponentCodeTab<TrSearchField> {
  /// Cria uma [SearchFieldCode].
  const SearchFieldCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrSearchField(
  hintText: 'Buscar produtos...',
  onChanged: (query) {},
  onSubmitted: (query) {},
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Gatilho somente leitura na tela inicial',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
TrSearchField(
  hintText: 'Pesquisar pedidos ou clientes...',
  readOnly: true,
  onTap: () => Navigator.of(context).pushNamed('/busca'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Acessibilidade — Hint específico e controle de foco',
      kind: DocumentationSnippetKind.accessibility,
      code: '''
TrSearchField(
  controller: _searchController,
  focusNode: _searchFocusNode,
  hintText: 'Buscar artigos na central de ajuda',
  onSubmitted: _runSearch,
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrSearchField({...})',
      whenToUse: 'Campo de busca em formato pílula para catálogos e listas.',
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'hintText',
      type: 'String',
      isRequired: false,
      acceptsNull: false,
      defaultValue: "'Buscar produtos...'",
      description: 'Texto de dica exibido quando o campo está vazio.',
    ),
    DocumentationParameter(
      name: 'onChanged',
      type: 'ValueChanged<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Callback chamado a cada alteração no termo digitado.',
    ),
    DocumentationParameter(
      name: 'onSubmitted',
      type: 'ValueChanged<String>?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description:
          'Callback chamado quando o usuário confirma a busca no teclado.',
    ),
    DocumentationParameter(
      name: 'controller',
      type: 'TextEditingController?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Controlador externo opcional; quando fornecido, o chamador deve chamar dispose.',
    ),
    DocumentationParameter(
      name: 'focusNode',
      type: 'FocusNode?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'FocusNode externo opcional; quando fornecido, o chamador deve chamar dispose.',
    ),
    DocumentationParameter(
      name: 'autofocus',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description: 'Solicita foco automaticamente ao montar o campo.',
    ),
    DocumentationParameter(
      name: 'readOnly',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description:
          'Impede digitação direta; útil com onTap para abrir tela de busca.',
    ),
    DocumentationParameter(
      name: 'onTap',
      type: 'VoidCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null (implícito)',
      description: 'Callback disparado quando o campo recebe toque.',
    ),
  ];
}
