import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrCategoryItemChip].
class CategoryChipVariantsPage extends StatelessWidget {
  /// Creates a [CategoryChipVariantsPage].
  const CategoryChipVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCategoryItemChip — Variantes',
      description: 'Estados selecionado/não selecionado e interatividade.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Estados',
            description: 'Comparação lado a lado dos estados visuais.',
            child: TrCard(
              child: Wrap(
                spacing: ds.spacing.xl,
                runSpacing: ds.spacing.md,
                children: <Widget>[
                  Column(
                    children: <Widget>[
                      TrCategoryItemChip(
                        label: 'Selecionado',
                        icon: TrIcons.check,
                        isSelected: true,
                        onTap: () {},
                      ),
                      SizedBox(height: ds.spacing.xs),
                      Text(
                        'isSelected: true',
                        style: ds.typography.labelSmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: <Widget>[
                      TrCategoryItemChip(
                        label: 'Normal',
                        icon: TrIcons.circle,
                        isSelected: false,
                        onTap: () {},
                      ),
                      SizedBox(height: ds.spacing.xs),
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
          ),
          ComponentSection(
            title: 'Sem Interação (onTap nulo)',
            description:
                'Quando onTap é nulo o chip permanece apenas informativo.',
            child: TrCard(
              child: Wrap(
                spacing: ds.spacing.lg,
                children: <Widget>[
                  TrCategoryItemChip(
                    label: 'Somente leitura',
                    icon: TrIcons.bell,
                    isSelected: false,
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Combinações suportadas pelo construtor.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'isSelected: true',
                  description: 'Destaque com fundo primário e sombra.',
                ),
                VariantItem(
                  name: 'isSelected: false',
                  description: 'Estado neutro com borda sutil.',
                ),
                VariantItem(
                  name: 'onTap: null',
                  description: 'Chip apenas informativo, sem interação.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
