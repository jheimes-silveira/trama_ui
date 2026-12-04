import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class CategoryChipPage extends StatefulWidget {
  const CategoryChipPage({super.key});

  @override
  State<CategoryChipPage> createState() => _CategoryChipPageState();
}

class _CategoryChipPageState extends State<CategoryChipPage> {
  String _selectedCategory = 'all';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCategoryItemChip',
      description:
          'Chip de categoria selecionável com animação circular e ícone.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Uso Básico',
            description: 'Chip de categoria simples com ícone.',
            child: Wrap(
              spacing: ds.spacing.lg,
              runSpacing: ds.spacing.md,
              children: [
                TrCategoryItemChip(
                  label: 'Eletrônicos',
                  icon: TrIcons.deviceMobile,
                  isSelected: true,
                  onTap: () {},
                ),
                TrCategoryItemChip(
                  label: 'Vestuário',
                  icon: TrIcons.tShirt,
                  isSelected: false,
                  onTap: () {},
                ),
                TrCategoryItemChip(
                  label: 'Alimentos',
                  icon: TrIcons.coffee,
                  isSelected: false,
                  onTap: () {},
                ),
                TrCategoryItemChip(
                  label: 'Móveis',
                  icon: TrIcons.armchair,
                  isSelected: false,
                  onTap: () {},
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Estados',
            description: 'Chip selecionado e não selecionado.',
            child: Row(
              children: [
                Column(
                  children: [
                    TrCategoryItemChip(
                      label: 'Selecionado',
                      icon: TrIcons.check,
                      isSelected: true,
                      onTap: () {},
                    ),
                    SizedBox(height: ds.spacing.sm),
                    Text(
                      'isSelected: true',
                      style: ds.typography.labelSmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: ds.spacing.xl),
                Column(
                  children: [
                    TrCategoryItemChip(
                      label: 'Normal',
                      icon: TrIcons.circle,
                      isSelected: false,
                      onTap: () {},
                    ),
                    SizedBox(height: ds.spacing.sm),
                    Text(
                      'isSelected: false',
                      style: ds.typography.labelSmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Lista de Categorias',
            description:
                'Exemplo de lista de categorias selecionáveis com seleção única.',
            child: Wrap(
              spacing: ds.spacing.lg,
              runSpacing: ds.spacing.md,
              children: [
                _CategoryChip(
                  label: 'Todos',
                  icon: TrIcons.categories,
                  isSelected: _selectedCategory == 'all',
                  onTap: () => setState(() => _selectedCategory = 'all'),
                ),
                _CategoryChip(
                  label: 'Rural',
                  icon: TrIcons.plant,
                  isSelected: _selectedCategory == 'rural',
                  onTap: () => setState(() => _selectedCategory = 'rural'),
                ),
                _CategoryChip(
                  label: 'Comercial',
                  icon: TrIcons.storefront,
                  isSelected: _selectedCategory == 'commercial',
                  onTap: () => setState(() => _selectedCategory = 'commercial'),
                ),
                _CategoryChip(
                  label: 'Industrial',
                  icon: TrIcons.factory,
                  isSelected: _selectedCategory == 'industrial',
                  onTap: () => setState(() => _selectedCategory = 'industrial'),
                ),
                _CategoryChip(
                  label: 'Serviços',
                  icon: TrIcons.briefcase,
                  isSelected: _selectedCategory == 'services',
                  onTap: () => setState(() => _selectedCategory = 'services'),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Em Filtro',
            description: 'Exemplo de uso em seção de filtro.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Filtrar por categoria',
                    style: ds.typography.titleMedium.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: ds.spacing.md),
                  Wrap(
                    spacing: ds.spacing.lg,
                    runSpacing: ds.spacing.md,
                    children: [
                      TrCategoryItemChip(
                        label: 'Todos',
                        icon: TrIcons.categories,
                        isSelected: true,
                        onTap: () {},
                      ),
                      TrCategoryItemChip(
                        label: 'Rural',
                        icon: TrIcons.plant,
                        isSelected: false,
                        onTap: () {},
                      ),
                      TrCategoryItemChip(
                        label: 'Comercial',
                        icon: TrIcons.storefront,
                        isSelected: false,
                        onTap: () {},
                      ),
                      TrCategoryItemChip(
                        label: 'Industrial',
                        icon: TrIcons.factory,
                        isSelected: false,
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso do TrCategoryItemChip.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                'TrCategoryItemChip(\n'
                '  label: "Eletrônicos",\n'
                '  icon: TrIcons.deviceMobile,\n'
                '  isSelected: true,\n'
                '  onTap: () {\n'
                '    setState(() => selectedCategory = "eletronicos");\n'
                '  },\n'
                ')\n\n'
                '// Lista de categorias\n'
                'Wrap(\n'
                '  spacing: ds.spacing.lg,\n'
                '  children: categories.map((cat) {\n'
                '    return TrCategoryItemChip(\n'
                '      label: cat.name,\n'
                '      icon: cat.icon,\n'
                '      isSelected: selectedId == cat.id,\n'
                '      onTap: () => setState(() => selectedId = cat.id),\n'
                '    );\n'
                '  }).toList(),\n'
                ')',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final TrIconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TrCategoryItemChip(
      label: label,
      icon: icon,
      isSelected: isSelected,
      onTap: onTap,
    );
  }
}
