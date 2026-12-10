import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrBadge].
class BadgeVariantsPage extends StatelessWidget {
  /// Creates a [BadgeVariantsPage].
  const BadgeVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrBadge — Variantes',
      description:
          'Todas as 4 variantes mapeadas para TrColors em claro e escuro.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Galeria de Variantes',
            description: 'Contraste WCAG AA preservado em todos os modos.',
            child: TrCard(
              child: Wrap(
                spacing: ds.spacing.md,
                runSpacing: ds.spacing.md,
                children: <Widget>[
                  const TrBadge(child: Text('Primary')),
                  const TrBadge.secondary(child: Text('Secondary')),
                  const TrBadge.destructive(child: Text('Destructive')),
                  const TrBadge.outline(child: Text('Outline')),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Valores do enum TrBadgeVariant.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'primary',
                  description: 'Fundo TrColors.primary e texto onPrimary.',
                ),
                VariantItem(
                  name: 'secondary',
                  description: 'Fundo TrColors.secondaryContainer e texto onSecondaryContainer.',
                ),
                VariantItem(
                  name: 'destructive',
                  description: 'Fundo TrColors.errorContainer, borda error e texto onErrorContainer.',
                ),
                VariantItem(
                  name: 'outline',
                  description: 'Fundo TrColors.surface, borda outline e texto onSurface.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
