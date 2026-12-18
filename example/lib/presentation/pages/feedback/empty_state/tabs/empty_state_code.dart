import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrEmptyState`.
final class EmptyStateCode extends ComponentCodeTab<TrEmptyState> {
  /// Cria uma [EmptyStateCode].
  const EmptyStateCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

const TrEmptyState(
  icon: TrIcons.inbox,
  title: 'Nenhum item encontrado',
  description: 'Cadastre um novo registro para visualizar dados nesta lista.',
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Lista de pedidos vazia após filtro',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
if (orders.isEmpty)
  const TrEmptyState(
    icon: TrIcons.search,
    iconSize: 64,
    title: 'Nenhum pedido encontrado',
    description:
        'Não encontramos pedidos para o período selecionado. '
        'Limpe os filtros para ver todos os registros.',
  )''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrEmptyState({required icon, required title, required description, iconSize})',
      whenToUse: 'Exibir estado vazio centralizado em listas, tabelas ou páginas sem dados.',
      requiredParameters: ['icon', 'title', 'description'],
      differencesFromDefault: 'Construtor padrão único.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'icon',
      type: 'TrIconData',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Ícone exibido dentro do contêiner circular de destaque.',
    ),
    DocumentationParameter(
      name: 'title',
      type: 'String',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Título principal que resume o estado vazio.',
    ),
    DocumentationParameter(
      name: 'description',
      type: 'String',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Texto explicativo que orienta o usuário sobre o motivo ou próximo passo.',
    ),
    DocumentationParameter(
      name: 'iconSize',
      type: 'double',
      isRequired: false,
      acceptsNull: false,
      defaultValue: '120',
      description: 'Tamanho do ícone central em pixels lógicos.',
    ),
  ];
}
