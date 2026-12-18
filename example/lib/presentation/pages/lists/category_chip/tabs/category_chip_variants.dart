import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrCategoryItemChip`.
final class CategoryChipVariants
    extends ComponentVariantsTab<TrCategoryItemChip> {
  /// Cria uma [CategoryChipVariants].
  const CategoryChipVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrCategoryItemChip>> get variants => [
    DocumentationVariant<TrCategoryItemChip>(
      name: 'Não selecionado (padrão)',
      description:
          'Círculo com fundo surface, borda outlineVariant atenuada e ícone '
          'em onSurfaceVariant.',
      example: DocumentationExample<TrCategoryItemChip>(
        title: 'Estado padrão',
        description: 'isSelected: false (padrão).',
        componentBuilder: (context) =>
            TrCategoryItemChip(label: 'Casa', icon: TrIcons.home, onTap: () {}),
      ),
    ),
    DocumentationVariant<TrCategoryItemChip>(
      name: 'Selecionado (isSelected: true)',
      description:
          'Transição animada de 300ms para fundo primary, ícone onPrimary, '
          'sombra primária e rótulo em negrito.',
      example: DocumentationExample<TrCategoryItemChip>(
        title: 'Estado selecionado',
        description: 'isSelected: true com destaque visual completo.',
        componentBuilder: (context) => TrCategoryItemChip(
          label: 'Ofertas',
          icon: TrIcons.star,
          isSelected: true,
          onTap: () {},
        ),
      ),
    ),
  ];
}
