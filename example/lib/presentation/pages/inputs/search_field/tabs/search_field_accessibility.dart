import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrSearchField`.
final class SearchFieldAccessibility
    extends ComponentAccessibilityTab<TrSearchField> {
  /// Cria uma [SearchFieldAccessibility].
  const SearchFieldAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste Mínimo',
      description:
          'O texto digitado usa colors.onSurface sobre colors.surface e o '
          'ícone de busca usa colors.primary do TrTheme em modo claro e escuro.',
    ),
    DocumentationWcagRule(
      criterion: '2.1.1',
      title: 'Teclado',
      description:
          'Baseado em TextField nativo, suporta foco por Tab, digitação e '
          'submissão via Enter (onSubmitted).',
    ),
    DocumentationWcagRule(
      criterion: '2.4.7',
      title: 'Foco Visível',
      description:
          'Ao receber foco, exibe borda arredondada com colors.primary para '
          'indicar visualmente o elemento ativo.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrSearchField>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrSearchField>(
      type: DoAndDontType.do_,
      title: 'Use um hintText claro que indique o que será pesquisado',
      description:
          'Como o campo não exibe label externo, o hintText funciona como '
          'principal referência textual para leitores de tela.',
      example: DocumentationExample<TrSearchField>(
        title: 'Hint descritivo',
        description: 'Comunica claramente o escopo da busca.',
        componentBuilder: (_) =>
            const TrSearchField(hintText: 'Buscar artigos na central de ajuda'),
      ),
    ),
    DocumentationDoAndDont<TrSearchField>(
      type: DoAndDontType.do_,
      title: 'Anuncie a quantidade de resultados após filtrar',
      description:
          'Quando a lista é filtrada dinamicamente via onChanged, exiba um '
          'contador visível (ex.: "12 resultados encontrados") próximo ao campo.',
      code: '''
Semantics(
  liveRegion: true,
  child: Text('\${results.length} resultados encontrados'),
)''',
    ),
    DocumentationDoAndDont<TrSearchField>(
      type: DoAndDontType.dont_,
      title: 'Não deixe hintText vazio',
      description:
          'Um campo de busca sem hintText nem Semantics externo deixa o usuário '
          'de leitor de tela sem contexto sobre a finalidade do campo.',
      code: '''
// Evite hintText vazio:
const TrSearchField(hintText: '')''',
    ),
    DocumentationDoAndDont<TrSearchField>(
      type: DoAndDontType.dont_,
      title: 'Não coloque o campo em superfícies sem contraste com surface',
      description:
          'Como o TrSearchField usa fillColor: colors.surface e borda sutil em '
          'repouso, ele precisa de contraste com o fundo (ex.: colors.background).',
      code: '''
// Prefira posicionar TrSearchField sobre colors.background
// ou container com separação visual clara.''',
    ),
  ];
}
