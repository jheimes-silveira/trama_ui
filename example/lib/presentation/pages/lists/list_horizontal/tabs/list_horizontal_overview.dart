import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _demoTile(
  BuildContext context, {
  required String title,
  required String subtitle,
  Color? background,
}) {
  final ds = TrTheme.of(context);
  return TrCard(
    padding: EdgeInsets.all(ds.spacing.sm),
    child: Container(
      color: background,
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: ds.typography.labelLarge.copyWith(
              color: ds.colors.onSurface,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: ds.spacing.xxs),
          Text(
            subtitle,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    ),
  );
}

/// Aba Visão Geral da documentação de `TrListHorizontal`.
final class ListHorizontalOverview
    extends ComponentOverviewTab<TrListHorizontal> {
  /// Cria uma [ListHorizontalOverview].
  const ListHorizontalOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _ListHorizontalPlayground();

  @override
  List<DocumentationDoAndDont<TrListHorizontal>> get usageDoAndDont => [
    DocumentationDoAndDont<TrListHorizontal>(
      type: DoAndDontType.do_,
      title: 'Escolha o CardSize adequado ao conteúdo dos itens',
      description:
          'Use small (220x96) para atalhos rápidos, medium/large para banners '
          'e productTile (172x340) para vitrines de produtos.',
      example: DocumentationExample<TrListHorizontal>(
        title: 'Faixa compacta (CardSize.small)',
        description: 'Itens de 220x96px com título e ação Ver tudo.',
        componentBuilder: (context) => TrListHorizontal(
          title: 'Vistos recentemente',
          onPressedShowAll: () {},
          size: CardSize.small,
          items: [
            _demoTile(context, title: 'Luminária Arco', subtitle: 'R\$ 289,00'),
            _demoTile(context, title: 'Cadeira Trama', subtitle: 'R\$ 649,00'),
            _demoTile(context, title: 'Tapete Linho', subtitle: 'R\$ 420,00'),
          ],
        ),
      ),
    ),
    DocumentationDoAndDont<TrListHorizontal>(
      type: DoAndDontType.do_,
      title: 'Forneça onPressedShowAll quando existir listagem completa',
      description:
          'O botão "Ver tudo" no cabeçalho oferece um caminho previsível para '
          'explorar todos os itens sem sobrecarregar o carrossel horizontal.',
      code: '''
TrListHorizontal(
  title: 'Mais vendidos',
  onPressedShowAll: () => context.push('/catalog/best-sellers'),
  size: CardSize.small,
  items: topItems,
)''',
    ),
    DocumentationDoAndDont<TrListHorizontal>(
      type: DoAndDontType.do_,
      title: 'Mantenha os itens com estrutura visual consistente',
      description:
          'Todos os filhos de uma mesma faixa devem compartilhar o mesmo tipo '
          'de card para preservar o alinhamento e a leitura lateral.',
      example: DocumentationExample<TrListHorizontal>(
        title: 'Banners em destaque (CardSize.medium)',
        description: 'Banners com altura fixa de 160px envolvidos em TrCard.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrListHorizontal(
            title: 'Coleções da Semana',
            size: CardSize.medium,
            items: [
              Container(
                color: ds.colors.primaryContainer,
                padding: EdgeInsets.all(ds.spacing.lg),
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Sala de Estar • Até 25% off',
                  style: ds.typography.titleMedium.copyWith(
                    color: ds.colors.onPrimaryContainer,
                  ),
                ),
              ),
              Container(
                color: ds.colors.secondaryContainer,
                padding: EdgeInsets.all(ds.spacing.lg),
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Home Office • Entrega expressa',
                  style: ds.typography.titleMedium.copyWith(
                    color: ds.colors.onSecondaryContainer,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrListHorizontal>(
      type: DoAndDontType.dont_,
      title: 'Não misture cards de alturas ou propósitos diferentes na mesma faixa',
      description:
          'Cada preset impõe largura e altura fixas (96px, 160px, 200px ou '
          '340px). Conteúdos maiores que o slot serão cortados.',
      code: '''
// Evite colocar widgets altos dentro de CardSize.small (altura fixa 96px).''',
    ),
    DocumentationDoAndDont<TrListHorizontal>(
      type: DoAndDontType.dont_,
      title: 'Não passe lista vazia sem tratar a seção na tela',
      description:
          'Quando items está vazio, o corpo retorna SizedBox.shrink(), mas o '
          'cabeçalho (title / Ver tudo) ainda será renderizado.',
      code: '''
// Evite exibir título órfão quando não há itens:
if (products.isNotEmpty)
  TrListHorizontal(title: 'Ofertas', items: products)''',
    ),
    DocumentationDoAndDont<TrListHorizontal>(
      type: DoAndDontType.dont_,
      title: 'Não aninhe TrListHorizontal dentro de outro scroll horizontal',
      description:
          'Rolagens horizontais aninhadas competem pelo gesto de arraste e '
          'prejudicam a usabilidade em dispositivos móveis.',
      code: '''
// Use TrListHorizontal dentro de ListView vertical (Axis.vertical).''',
    ),
  ];

  @override
  List<DocumentationExample<TrListHorizontal>> get realExamples => [
    DocumentationExample<TrListHorizontal>(
      title: 'Home — Atalhos rápidos (CardSize.small)',
      description: 'Lista compacta com título e ação Ver tudo.',
      componentBuilder: (context) => TrListHorizontal(
        title: 'Continue comprando',
        onPressedShowAll: () {},
        size: CardSize.small,
        items: [
          _demoTile(context, title: 'Mesa Lateral', subtitle: 'Em estoque'),
          _demoTile(context, title: 'Abajur Cúpula', subtitle: 'Frete grátis'),
          _demoTile(context, title: 'Vaso Cerâmica', subtitle: 'Últimas peças'),
        ],
      ),
    ),
    DocumentationExample<TrListHorizontal>(
      title: 'Campanhas editoriais (CardSize.medium)',
      description: 'Banners horizontais com largura de 86% da tela.',
      componentBuilder: (context) {
        final ds = TrTheme.of(context);
        return TrListHorizontal(
          title: 'Destaques do Mês',
          size: CardSize.medium,
          items: [
            Container(
              color: ds.colors.primary,
              padding: EdgeInsets.all(ds.spacing.lg),
              alignment: Alignment.bottomLeft,
              child: Text(
                'Arquitetura Brasileira',
                style: ds.typography.titleMedium.copyWith(
                  color: ds.colors.onPrimary,
                ),
              ),
            ),
            Container(
              color: ds.colors.secondary,
              padding: EdgeInsets.all(ds.spacing.lg),
              alignment: Alignment.bottomLeft,
              child: Text(
                'Peças Artesanais',
                style: ds.typography.titleMedium.copyWith(
                  color: ds.colors.onSecondary,
                ),
              ),
            ),
          ],
        );
      },
    ),
    DocumentationExample<TrListHorizontal>(
      title: 'Lista sem cabeçalho',
      description: 'Quando title e onPressedShowAll são omitidos.',
      componentBuilder: (context) => TrListHorizontal(
        size: CardSize.small,
        items: [
          _demoTile(context, title: 'Cupom TRAMA10', subtitle: '10% off hoje'),
          _demoTile(context, title: 'Cashback 5%', subtitle: 'No app'),
        ],
      ),
    ),
  ];
}

class _ListHorizontalPlayground extends StatefulWidget {
  const _ListHorizontalPlayground();

  @override
  State<_ListHorizontalPlayground> createState() =>
      _ListHorizontalPlaygroundState();
}

class _ListHorizontalPlaygroundState extends State<_ListHorizontalPlayground> {
  CardSize _size = CardSize.small;
  bool _showHeader = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TrListHorizontal(
          title: _showHeader ? 'Selecionados para você' : null,
          onPressedShowAll: _showHeader ? () {} : null,
          size: _size,
          items: [
            _demoTile(context, title: 'Poltrona Nuvem', subtitle: 'R\$ 1.290'),
            _demoTile(context, title: 'Estante Modular', subtitle: 'R\$ 890'),
            _demoTile(context, title: 'Luminária Piso', subtitle: 'R\$ 450'),
          ],
        ),
        SizedBox(height: ds.spacing.sm),
        Wrap(
          spacing: ds.spacing.sm,
          runSpacing: ds.spacing.xs,
          children: [
            for (final preset in CardSize.values)
              TrButton(
                label: preset.name,
                onPressed: () => setState(() => _size = preset),
              ),
            TrButton(
              label: _showHeader ? 'Ocultar cabeçalho' : 'Exibir cabeçalho',
              onPressed: () => setState(() => _showHeader = !_showHeader),
            ),
          ],
        ),
      ],
    );
  }
}
