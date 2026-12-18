import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrPagination`.
final class PaginationAccessibility
    extends ComponentAccessibilityTab<TrPagination> {
  /// Cria uma [PaginationAccessibility].
  const PaginationAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '4.1.2',
      title: 'Nome, Papel, Valor',
      description:
          'Cada página expõe Semantics com rótulo localizado ("Página N"), '
          'papel de botão e estado selecionado; Anterior/Próxima expõem enabled.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste (Mínimo)',
      description:
          'Usa pares semânticos primary/onPrimary e surface/onSurface do '
          'TrTheme para distinguir claramente a página ativa.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrPagination>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrPagination>(
      type: DoAndDontType.do_,
      title: 'Mantenha minItemSize >= 36px (ideal 44px em mobile)',
      description:
          'Garante alvo de toque confortável ao alternar entre páginas.',
      example: DocumentationExample<TrPagination>(
        title: 'Alvos confortáveis',
        description: 'Botões com minItemSize 44px.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrPagination(
            totalPages: 5,
            initialPage: 2,
            onPageChanged: (_) {},
            style: TrPaginationStyle.inherit(ds).copyWith(minItemSize: 44),
          );
        },
        contextBuilder: (_, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrPagination>(
      type: DoAndDontType.do_,
      title: 'Forneça TrLocalizations para traduzir Anterior, Próxima e Página',
      description:
          'O componente lê os rótulos semânticos diretamente de '
          'TrLocalizations.of(context).',
      code: '''
// Os rótulos "Anterior", "Próxima" e "Página N" vêm de TrLocalizations.''',
    ),
    DocumentationDoAndDont<TrPagination>(
      type: DoAndDontType.dont_,
      title: 'Não reduza itemSpacing para 0 em telas sensíveis ao toque',
      description:
          'Botões colados aumentam erros de toque acidental entre páginas '
          'adjacentes.',
      code: '''
// Evite itemSpacing: 0; mantenha ao menos spacing.xs.''',
    ),
    DocumentationDoAndDont<TrPagination>(
      type: DoAndDontType.dont_,
      title: 'Não remova a diferenciação de contraste da página ativa',
      description:
          'Usuários com baixa visão precisam identificar imediatamente qual '
          'página está selecionada.',
      code: '''
// Preserve contraste forte em activeBackgroundColor e activeTextStyle.''',
    ),
  ];
}
