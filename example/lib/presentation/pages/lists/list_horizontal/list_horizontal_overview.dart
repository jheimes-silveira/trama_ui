import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrListHorizontal].
class ListHorizontalOverviewPage extends StatefulWidget {
  /// Creates a [ListHorizontalOverviewPage].
  const ListHorizontalOverviewPage({super.key});

  @override
  State<ListHorizontalOverviewPage> createState() =>
      _ListHorizontalOverviewPageState();
}

class _ListHorizontalOverviewPageState
    extends State<ListHorizontalOverviewPage> {
  CardSize _size = CardSize.small;

  List<Widget> _items(TrTheme ds) {
    const icons = <TrIconData>[
      TrIcons.user,
      TrIcons.briefcase,
      TrIcons.receipt,
      TrIcons.chartLine,
      TrIcons.calendar,
      TrIcons.folder,
    ];
    return List<Widget>.generate(6, (index) {
      return Container(
        padding: EdgeInsets.all(ds.spacing.sm),
        decoration: BoxDecoration(
          color: ds.colors.primaryContainer,
          borderRadius: ds.borderRadius.sm,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TrIcon(
              icons[index % icons.length],
              size: 24,
              color: ds.colors.onPrimaryContainer,
            ),
            SizedBox(height: ds.spacing.xs),
            Text(
              'Item ${index + 1}',
              style: ds.typography.labelSmall.copyWith(
                color: ds.colors.onPrimaryContainer,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrListHorizontal',
      description:
          'Lista horizontal com título opcional e botão "Ver tudo". Suporta os '
          'tamanhos small, medium, large e productTile.',
      componentPath: 'lib/src/components/tr_list_horizontal.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Alterne o tamanho dos itens da lista.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final size in CardSize.values)
                        TrButton(
                          label: size.name,
                          variant: _size == size
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () => setState(() => _size = size),
                        ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrListHorizontal(
                    title: 'Categorias',
                    size: _size,
                    onPressedShowAll: () {},
                    items: _items(ds),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para listas horizontais escaneáveis e sem scroll excessivo.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para destaques e atalhos com poucos itens',
                  description:
                      'Listas de 4 a 8 itens funcionam bem para categorias, produtos em destaque e atalhos.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Inclua o botão "Ver tudo" quando houver mais itens',
                  description:
                      'onPressedShowAll leva o usuário à listagem completa sem sobrecarregar a tela inicial.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para conteúdo que exige comparação lado a lado',
                  description:
                      'Listas horizontais rolam; para comparar dados prefira tabelas ou grids visíveis.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não misture tamanhos na mesma lista',
                  description:
                      'Mantenha um CardSize uniforme para preservar o alinhamento e o ritmo visual.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Produtos em destaque e clientes recentes.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                TrCard(
                  child: TrListHorizontal(
                    title: 'Produtos em destaque',
                    size: CardSize.medium,
                    onPressedShowAll: () {},
                    items: _items(ds),
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: TrListHorizontal(
                    title: 'Clientes recentes',
                    size: CardSize.large,
                    onPressedShowAll: () {},
                    items: _items(ds).take(3).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
