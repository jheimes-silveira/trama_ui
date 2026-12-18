import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrSearchField`.
final class SearchFieldVariants extends ComponentVariantsTab<TrSearchField> {
  /// Cria uma [SearchFieldVariants].
  const SearchFieldVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrSearchField>> get variants => [
    DocumentationVariant<TrSearchField>(
      name: 'Busca Interativa Padrão',
      description:
          'Permite digitação direta com ícone de lupa na cor primária e '
          'formato pílula (borderRadius.full).',
      example: DocumentationExample<TrSearchField>(
        title: 'Busca de catálogo',
        description: 'Configuração padrão com hintText customizado.',
        componentBuilder: (_) =>
            const TrSearchField(hintText: 'Buscar produtos ou categorias...'),
      ),
    ),
    DocumentationVariant<TrSearchField>(
      name: 'Gatilho Somente Leitura (readOnly: true)',
      description:
          'Impede a abertura do teclado local e dispara onTap para navegar '
          'até uma tela dedicada de pesquisa.',
      example: DocumentationExample<TrSearchField>(
        title: 'Atalho de busca na home',
        description: 'readOnly: true combinado com onTap.',
        componentBuilder: (_) => TrSearchField(
          hintText: 'Pesquisar pedidos, clientes...',
          readOnly: true,
          onTap: () {},
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Repouso',
      description:
          'Fundo colors.surface sem borda visível, destacado por sombra suave '
          'com alpha 0.06.',
    ),
    StateItem(
      name: 'Focado',
      description:
          'Exibe OutlineInputBorder em formato pílula com colors.primary '
          '(alpha 0.2) e espessura derivada de theme.borderWidth.',
    ),
    StateItem(
      name: 'Somente leitura',
      description:
          'Bloqueia edição mantendo o gesto onTap disponível para navegação.',
    ),
  ];
}
