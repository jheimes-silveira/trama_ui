import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrDivider].
class DividerVariantsPage extends StatelessWidget {
  /// Creates a [DividerVariantsPage].
  const DividerVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrDivider — Variantes',
      description: 'Orientações horizontal e vertical, variações de espessura e cor via TrDividerStyle.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Orientação',
            description:
                'Horizontal para listas/colunas e vertical para linhas/barras.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Horizontal (padrão)', style: ds.typography.labelLarge),
                  SizedBox(height: ds.spacing.xs),
                  const TrDivider.horizontal(),
                  SizedBox(height: ds.spacing.lg),
                  Text('Vertical', style: ds.typography.labelLarge),
                  SizedBox(height: ds.spacing.xs),
                  SizedBox(
                    height: 40,
                    child: Row(
                      children: <Widget>[
                        Text('Item A', style: ds.typography.bodyMedium),
                        const TrDivider.vertical(),
                        Text('Item B', style: ds.typography.bodyMedium),
                        const TrDivider.vertical(),
                        Text('Item C', style: ds.typography.bodyMedium),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Estilos Customizados',
            description: 'Personalize cor, largura do traço e padding usando TrDividerStyle.inherit(theme).copyWith(...).',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Padrão (outlineVariant, 1px)',
                    style: ds.typography.bodySmall,
                  ),
                  const TrDivider(),
                  SizedBox(height: ds.spacing.sm),
                  Text(
                    'Destaque primário (2px)',
                    style: ds.typography.bodySmall,
                  ),
                  TrDivider(
                    style: TrDividerStyle.inherit(ds)
                        .copyWith(color: ds.colors.primary, width: 2.0),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  Text(
                    'Sem padding externo (0px)',
                    style: ds.typography.bodySmall,
                  ),
                  TrDivider(
                    style: TrDividerStyle.inherit(ds)
                        .copyWith(padding: EdgeInsets.zero),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Construtores disponíveis em TrDivider.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrDivider.horizontal()',
                  description:
                      'Preenche a largura disponível com traço horizontal.',
                ),
                VariantItem(
                  name: 'TrDivider.vertical()',
                  description:
                      'Preenche a altura disponível dentro de Rows limitados.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
