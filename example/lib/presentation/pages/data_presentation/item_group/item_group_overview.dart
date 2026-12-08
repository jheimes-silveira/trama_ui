import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrItemGroup].
class ItemGroupOverviewPage extends StatefulWidget {
  /// Creates an [ItemGroupOverviewPage].
  const ItemGroupOverviewPage({super.key});

  @override
  State<ItemGroupOverviewPage> createState() => _ItemGroupOverviewPageState();
}

class _ItemGroupOverviewPageState extends State<ItemGroupOverviewPage> {
  String _lastTapped = 'Nenhum item acionado';
  bool _showDividers = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrItemGroup',
      description:
          'Container agrupador de itens com borda unificada e inserção automática de exatamente N-1 divisores entre N filhos (e 0 quando vazio).',
      componentPath: 'lib/src/components/item_group/tr_item_group.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Toque nos itens agrupados ou alterne a exibição automática de divisores.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Exibir N-1 divisores (showDividers)'),
                    value: _showDividers,
                    onChanged: (value) => setState(() => _showDividers = value),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  TrItemGroup(
                    showDividers: _showDividers,
                    label: const Text('Preferências da conta'),
                    description: Text('Última ação: $_lastTapped'),
                    children: <Widget>[
                      TrItem(
                        prefix: TrIcon(TrIcons.user),
                        title: const Text('Perfil'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () => setState(() => _lastTapped = 'Perfil'),
                      ),
                      TrItem(
                        prefix: TrIcon(TrIcons.notifications),
                        title: const Text('Notificações'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () =>
                            setState(() => _lastTapped = 'Notificações'),
                      ),
                      TrItem(
                        prefix: TrIcon(TrIcons.key),
                        title: const Text('Segurança'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () =>
                            setState(() => _lastTapped = 'Segurança'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para agrupar itens relacionados sob uma superfície unificada.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Agrupe itens que compartilham um mesmo contexto',
                  description:
                      'Seções de configuração, menus e listas de opções ganham borda unificada e divisores automáticos.',
                  example: TrItemGroup(
                    label: const Text('Preferências'),
                    children: <Widget>[
                      TrItem(title: const Text('Perfil'), onPress: () {}),
                      TrItem(title: const Text('Segurança'), onPress: () {}),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use maxHeight em listas extensas',
                  description:
                      'Limita a altura e ativa virtualização via ListView.separated para muitos itens.',
                  example: TrItemGroup(
                    maxHeight: 120,
                    children: <Widget>[
                      TrItem(title: const Text('Opção 1'), onPress: () {}),
                      TrItem(title: const Text('Opção 2'), onPress: () {}),
                      TrItem(title: const Text('Opção 3'), onPress: () {}),
                    ],
                  ),
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use label e description para dar contexto ao grupo',
                  description:
                      'O rótulo acima e a descrição abaixo situam o usuário sobre o conjunto de itens.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não insira TrDivider manualmente entre os filhos',
                  description:
                      'Deixe o TrItemGroup gerenciar os N-1 divisores automaticamente para manter a consistência.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não misture itens não relacionados no mesmo grupo',
                  description:
                      'Agrupe apenas o que pertence ao mesmo contexto; para assuntos distintos, use grupos separados.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Cenários comuns de produção mostrando o TrItemGroup em contexto.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                TrCard(
                  child: TrItemGroup(
                    label: const Text('Preferências da conta'),
                    description: const Text('Gerencie as opções da sua conta.'),
                    children: <Widget>[
                      TrItem(
                        prefix: TrIcon(TrIcons.user),
                        title: const Text('Perfil'),
                        subtitle: const Text('Nome, foto e dados pessoais'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () {},
                      ),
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
                  child: TrItemGroup(
                    maxHeight: 160,
                    label: const Text('Menu de navegação'),
                    children: <Widget>[
                      TrItem(
                        prefix: TrIcon(TrIcons.gridFour),
                        title: const Text('Dashboard'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () {},
                      ),
                      TrItem(
                        prefix: TrIcon(TrIcons.users),
                        title: const Text('Clientes'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () {},
                      ),
                      TrItem(
                        prefix: TrIcon(TrIcons.fileText),
                        title: const Text('Relatórios'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () {},
                      ),
                      TrItem(
                        prefix: TrIcon(TrIcons.palette),
                        title: const Text('Aparência'),
                        suffix: TrIcon(TrIcons.chevronRight),
                        onPress: () {},
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  child: TrItemGroup(
                    showDividers: false,
                    children: <Widget>[
                      TrItem(
                        prefix: TrIcon(TrIcons.checkCircle),
                        title: const Text('Aprovar'),
                        onPress: () {},
                      ),
                      TrItem(
                        prefix: TrIcon(TrIcons.error),
                        title: const Text('Rejeitar'),
                        onPress: () {},
                      ),
                    ],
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
