import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrItem].
class ItemOverviewPage extends StatefulWidget {
  /// Creates an [ItemOverviewPage].
  const ItemOverviewPage({super.key});

  @override
  State<ItemOverviewPage> createState() => _ItemOverviewPageState();
}

class _ItemOverviewPageState extends State<ItemOverviewPage> {
  bool _selected = false;
  bool _enabled = true;
  int _clicks = 0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrItem',
      description:
          'Linha estruturada para listas e menus com prefix, title, subtitle, details e suffix, respondendo a estados hover, pressed, selected e disabled.',
      componentPath: 'lib/src/components/item/tr_item.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne seleção e habilitação ou clique no item para inspecionar feedback tátil.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Selecionado (selected)'),
                    value: _selected,
                    onChanged: (value) => setState(() => _selected = value),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Habilitado (enabled)'),
                    value: _enabled,
                    onChanged: (value) => setState(() => _enabled = value),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrItem(
                    enabled: _enabled,
                    selected: _selected,
                    prefix: TrIcon(TrIcons.notifications),
                    title: const Text('Notificações do sistema'),
                    subtitle: const Text('Alertas de pedidos e faturamento'),
                    details: Text('$_clicks cliques'),
                    suffix: TrIcon(TrIcons.chevronRight),
                    onPress: () => setState(() => _clicks++),
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para compor linhas de lista e menu com hierarquia clara.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use prefix e suffix para orientar a ação',
                  description:
                      'Um ícone inicial contextualiza o item e o chevron final indica navegação.',
                  example: TrItem(
                    prefix: TrIcon(TrIcons.notifications),
                    title: const Text('Notificações'),
                    suffix: TrIcon(TrIcons.chevronRight),
                    onPress: () {},
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use details para metadados alinhados à direita',
                  description:
                      'Valores, datas e contadores podem ocupar o slot details sem competir com o título.',
                  example: TrItem(
                    title: const Text('Fatura de agosto'),
                    subtitle: const Text('Paga em 12/08'),
                    details: const Text('R\$ 240,00'),
                    onPress: () {},
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Sinalize seleção com selected',
                  description:
                      'O estado selecionado aplica a cor primária e expõe semantics selecionado para leitores de tela.',
                  example: TrItem(
                    selected: true,
                    prefix: TrIcon(TrIcons.checkCircle),
                    title: const Text('Opção selecionada'),
                    onPress: () {},
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use enabled: false sem feedback visual',
                  description:
                      'Itens indisponíveis devem manter o contraste do estado disabled para não parecerem clicáveis.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não empilhe mais de um subtitle por item',
                  description:
                      'Prefira mover informações extras para details ou para uma tela de detalhe.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Cenários comuns de produção mostrando o TrItem em contexto.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Preferências da conta',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      TrItem(
                        prefix: TrIcon(TrIcons.notifications),
                        title: const Text('Notificações'),
                        subtitle: const Text('Alertas e resumos por e-mail'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () {},
                      ),
                      TrItem(
                        prefix: TrIcon(TrIcons.key),
                        title: const Text('Segurança'),
                        subtitle: const Text('Senha e sessões ativas'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () {},
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Faturas recentes',
                        style: ds.typography.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: ds.spacing.xs),
                      TrItem(
                        title: const Text('Fatura de agosto'),
                        subtitle: const Text('Paga em 12/08'),
                        details: const Text('R\$ 240,00'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () {},
                      ),
                      TrItem(
                        title: const Text('Fatura de julho'),
                        subtitle: const Text('Paga em 10/07'),
                        details: const Text('R\$ 240,00'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () {},
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: TrItem(
                    prefix: TrIcon(TrIcons.notifications),
                    title: const Text('Modo avançado'),
                    subtitle: const Text('Disponível apenas no plano Enterprise'),
                    enabled: false,
                    onPress: () {},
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
