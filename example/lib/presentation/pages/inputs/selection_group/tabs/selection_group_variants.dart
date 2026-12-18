// ignore_for_file: deprecated_member_use

import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrSelectionGroup`.
final class SelectionGroupVariants
    extends ComponentVariantsTab<TrSelectionGroup<String>> {
  /// Cria uma [SelectionGroupVariants].
  const SelectionGroupVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrSelectionGroup<String>>> get variants => [
    DocumentationVariant<TrSelectionGroup<String>>(
      name: 'Binário (2 segmentos)',
      description: 'Ideal para alternâncias diretas como Mensal/Anual ou Entrega/Retirada.',
      example: DocumentationExample<TrSelectionGroup<String>>(
        title: 'Ciclo de cobrança',
        description: 'Dois segmentos dividindo 50% da largura cada.',
        componentBuilder: (_) => TrSelectionGroup<String>(
          items: [
            TrSelectionItem<String>(value: 'monthly', label: 'Mensal'),
            TrSelectionItem<String>(value: 'yearly', label: 'Anual'),
          ],
          selectedValue: 'monthly',
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrSelectionGroup<String>>(
      name: 'Três segmentos',
      description:
          'Usado para filtros rápidos de período ou ordenação com 3 opções.',
      example: DocumentationExample<TrSelectionGroup<String>>(
        title: 'Janela de relatório',
        description: 'Três opções curtas em linha.',
        componentBuilder: (_) => TrSelectionGroup<String>(
          items: [
            TrSelectionItem<String>(value: '7d', label: '7 dias'),
            TrSelectionItem<String>(value: '30d', label: '30 dias'),
            TrSelectionItem<String>(value: '90d', label: '90 dias'),
          ],
          selectedValue: '30d',
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationVariant<TrSelectionGroup<String>>(
      name: 'Sem seleção inicial (selectedValue: null)',
      description:
          'Estado neutro antes da primeira escolha do usuário, sem destaque '
          'elevado em nenhum segmento.',
      example: DocumentationExample<TrSelectionGroup<String>>(
        title: 'Escolha pendente',
        description: 'Nenhum segmento selecionado inicialmente.',
        componentBuilder: (_) => TrSelectionGroup<String>(
          items: [
            TrSelectionItem<String>(value: 'pf', label: 'Pessoa Física'),
            TrSelectionItem<String>(value: 'pj', label: 'Pessoa Jurídica'),
          ],
          selectedValue: null,
          onChanged: (_) {},
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Selecionado',
      description:
          'Fundo colors.surface com sombra suave, texto em colors.primary e '
          'FontWeight.bold.',
    ),
    StateItem(
      name: 'Não selecionado',
      description:
          'Fundo transparente sobre o container surfaceVariant (alpha 0.3) e '
          'texto em colors.onSurfaceVariant.',
    ),
  ];
}
