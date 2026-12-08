import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrProductImageEmpty].
class ProductImageEmptyOverviewPage extends StatefulWidget {
  /// Creates a [ProductImageEmptyOverviewPage].
  const ProductImageEmptyOverviewPage({super.key});

  @override
  State<ProductImageEmptyOverviewPage> createState() =>
      _ProductImageEmptyOverviewPageState();
}

class _ProductImageEmptyOverviewPageState
    extends State<ProductImageEmptyOverviewPage> {
  double _height = 180;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrProductImageEmpty',
      description:
          'Ilustração de empty state para produtos sem imagem ou com falha de '
          'carregamento. Usa o mesmo asset do TrProductCard e cai para um ícone '
          'seguro quando o asset não está disponível.',
      componentPath:
          'lib/src/components/product_image_empty/tr_product_image_empty.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Ajuste a altura da área reservada para a imagem.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final height in const <double>[120, 180, 240])
                        TrButton(
                          label: '${height.toInt()}px',
                          variant: _height == height
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () => setState(() => _height = height),
                        ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  SizedBox(
                    width: 200,
                    height: _height,
                    child: const TrProductImageEmpty(),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para reservar espaço de imagem sem quebrar o layout.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use como placeholder de produto sem imagem',
                  description:
                      'Mantém a grade alinhada quando o produto não possui foto cadastrada.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Defina largura e altura iguais às da imagem real',
                  description:
                      'Assim o layout não salta quando a imagem verdadeira carrega.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Combine com o estado de erro de carregamento',
                  description:
                      'É o fallback visual de TrFadingNetworkProductImage quando a rede falha.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para esconder a ausência de dados',
                  description:
                      'Se o produto realmente não tem imagem, informe o usuário em vez de mascarar.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use em tamanhos arbitrários fora da grade',
                  description:
                      'Mantenha a proporção usada nos cards para consistência visual.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Produto sem foto cadastrada na grade do catálogo.',
            child: TrCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const SizedBox(
                    width: 96,
                    height: 96,
                    child: TrProductImageEmpty(),
                  ),
                  SizedBox(width: ds.spacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'Fone Bluetooth X2',
                          style: ds.typography.titleSmall.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: ds.spacing.xxs),
                        Text(
                          'Sem imagem cadastrada',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
