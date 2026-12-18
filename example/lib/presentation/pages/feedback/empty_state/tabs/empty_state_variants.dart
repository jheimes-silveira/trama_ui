import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrEmptyState`.
final class EmptyStateVariants extends ComponentVariantsTab<TrEmptyState> {
  /// Cria uma [EmptyStateVariants].
  const EmptyStateVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrEmptyState>> get variants => [
    DocumentationVariant<TrEmptyState>(
      name: 'Padrão (tela cheia)',
      description:
          'Usa iconSize maior para ocupar o centro de páginas ou abas sem '
          'registros.',
      example: DocumentationExample<TrEmptyState>(
        title: 'Página sem registros',
        description: 'Escala ampla para telas completas.',
        componentBuilder: (_) => const TrEmptyState(
          icon: TrIcons.info,
          iconSize: 80,
          title: 'Nenhuma movimentação registrada',
          description: 'Os lançamentos financeiros do mês selecionado serão exibidos aqui.',
        ),
      ),
    ),
    DocumentationVariant<TrEmptyState>(
      name: 'Compacto (card / painel)',
      description:
          'Reduz iconSize para 48px para caber confortavelmente em cards, '
          'gavetas ou seções secundárias.',
      example: DocumentationExample<TrEmptyState>(
        title: 'Seção compacta',
        description: 'Ideal para listas dentro de cards ou painéis laterais.',
        componentBuilder: (_) => const TrEmptyState(
          icon: TrIcons.search,
          iconSize: 48,
          title: 'Nenhum cliente encontrado',
          description: 'Tente buscar pelo CPF, CNPJ ou razão social.',
        ),
      ),
    ),
  ];
}
