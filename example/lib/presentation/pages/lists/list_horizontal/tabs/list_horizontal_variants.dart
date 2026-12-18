import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _variantBanner(BuildContext context, String label, Color bg, Color fg) {
  final ds = TrTheme.of(context);
  return Container(
    color: bg,
    padding: EdgeInsets.all(ds.spacing.md),
    alignment: Alignment.bottomLeft,
    child: Text(label, style: ds.typography.titleMedium.copyWith(color: fg)),
  );
}

/// Aba Variantes da documentação de `TrListHorizontal`.
final class ListHorizontalVariants
    extends ComponentVariantsTab<TrListHorizontal> {
  /// Cria uma [ListHorizontalVariants].
  const ListHorizontalVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrListHorizontal>> get variants => [
    DocumentationVariant<TrListHorizontal>(
      name: 'CardSize.small (220x96)',
      description:
          'Preset compacto padrão para cards de resumo e atalhos horizontais.',
      example: DocumentationExample<TrListHorizontal>(
        title: 'Tamanho small',
        description: 'Itens com largura 220px e altura 96px.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrListHorizontal(
            title: 'Atalhos',
            onPressedShowAll: () {},
            size: CardSize.small,
            items: [
              TrCard(
                child: Text(
                  'Item 1',
                  style: ds.typography.labelLarge.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
              ),
              TrCard(
                child: Text(
                  'Item 2',
                  style: ds.typography.labelLarge.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
    DocumentationVariant<TrListHorizontal>(
      name: 'CardSize.medium (86% x 160)',
      description:
          'Banners médios envolvidos automaticamente em TrCard com recorte '
          'arredondado (ds.borderRadius.lg).',
      example: DocumentationExample<TrListHorizontal>(
        title: 'Tamanho medium',
        description: 'Altura 160px e largura proporcional de 86%.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrListHorizontal(
            title: 'Banners Médios',
            size: CardSize.medium,
            items: [
              _variantBanner(
                context,
                'Campanha Outono',
                ds.colors.primary,
                ds.colors.onPrimary,
              ),
              _variantBanner(
                context,
                'Frete Grátis',
                ds.colors.secondary,
                ds.colors.onSecondary,
              ),
            ],
          );
        },
      ),
    ),
    DocumentationVariant<TrListHorizontal>(
      name: 'CardSize.large (92% x 200)',
      description:
          'Banners amplos para destaque editorial com altura de 200px.',
      example: DocumentationExample<TrListHorizontal>(
        title: 'Tamanho large',
        description: 'Altura 200px e largura proporcional de 92%.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrListHorizontal(
            title: 'Destaque Editorial',
            size: CardSize.large,
            items: [
              _variantBanner(
                context,
                'Coleção Assinada',
                ds.colors.tertiary,
                ds.colors.onTertiary,
              ),
            ],
          );
        },
      ),
    ),
    DocumentationVariant<TrListHorizontal>(
      name: 'CardSize.productTile (172x340)',
      description:
          'Slot vertical dedicado a cards de produto em vitrines horizontais.',
      example: DocumentationExample<TrListHorizontal>(
        title: 'Tamanho productTile',
        description: 'Dimensões fixas de 172x340px por item.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrListHorizontal(
            title: 'Produtos em Alta',
            onPressedShowAll: () {},
            size: CardSize.productTile,
            items: [
              TrCard(
                child: Center(
                  child: Text(
                    'Produto A',
                    style: ds.typography.labelLarge.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                ),
              ),
              TrCard(
                child: Center(
                  child: Text(
                    'Produto B',
                    style: ds.typography.labelLarge.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
  ];
}
