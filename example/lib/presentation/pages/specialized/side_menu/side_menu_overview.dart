// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for the domain-exclusive [TrSideMenu].
class SideMenuOverviewPage extends StatefulWidget {
  /// Creates a [SideMenuOverviewPage].
  const SideMenuOverviewPage({super.key});

  @override
  State<SideMenuOverviewPage> createState() => _SideMenuOverviewPageState();
}

class _SideMenuOverviewPageState extends State<SideMenuOverviewPage> {
  final SideMenuController _controller = SideMenuController();
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChange);
  }

  @override
  void dispose() {
    _controller.removeListener(_onChange);
    _controller.dispose();
    super.dispose();
  }

  void _onChange() {
    if (_controller.currentIndex != _selectedIndex) {
      setState(() => _selectedIndex = _controller.currentIndex);
    }
  }

  List<SideMenuItem> _items(TrColors colors) {
    return <SideMenuItem>[
      TrSideMenuSectionItem(label: 'PRINCIPAL', colors: colors),
      TrSideMenuMenuItem(
        icon: TrIcons.home,
        label: 'Dashboard',
        targetIndex: 0,
        controller: _controller,
        colors: colors,
      ),
      TrSideMenuMenuItem(
        icon: TrIcons.users,
        label: 'Clientes',
        targetIndex: 1,
        controller: _controller,
        colors: colors,
      ),
      TrSideMenuSectionItem(label: 'DOCUMENTOS', colors: colors),
      TrSideMenuMenuItem(
        icon: TrIcons.fileText,
        label: 'Documentos',
        badge: '3',
        targetIndex: 2,
        controller: _controller,
        colors: colors,
      ),
      TrSideMenuMenuItem(
        icon: TrIcons.calendar,
        label: 'Calendário',
        targetIndex: 3,
        controller: _controller,
        colors: colors,
      ),
      TrSideMenuSpacerItem(),
      TrSideMenuMenuItem(
        icon: TrIcons.signOut,
        label: 'Sair',
        targetIndex: 4,
        controller: _controller,
        colors: colors,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSideMenu',
      description:
          'Menu lateral do domínio Trama UI com seções, itens com ícone/badge, '
          'modo expandido/compacto e toggle. Componente legado: prefira TrSidebar '
          'em novos desenvolvimentos.',
      componentPath: 'lib/src/components/side_menu/tr_side_menu.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Navegue entre os itens e alterne o modo expandido/compacto pelo toggle.',
            child: TrCard(
              padding: EdgeInsets.zero,
              child: SizedBox(
                height: 380,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    TrSideMenu(
                      controller: _controller,
                      items: _items(ds.colors),
                      title: Padding(
                        padding: EdgeInsets.all(ds.spacing.md),
                        child: Text(
                          'Trama Admin',
                          style: ds.typography.titleSmall.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      showToggle: true,
                    ),
                    Expanded(
                      child: Container(
                        alignment: Alignment.center,
                        child: Text(
                          'Conteúdo do item $_selectedIndex',
                          style: ds.typography.bodyMedium.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para navegação lateral em aplicações administrativas.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Prefira TrSidebar em novos desenvolvimentos',
                  description:
                      'TrSideMenu é legado e está depreciado; TrSidebar oferece a API recomendada.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Agrupe itens em seções para muitos destinos',
                  description:
                      'Use TrSideMenuSectionItem para separar grupos e melhorar a escaneabilidade.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use em telas estreitas sem modo compacto',
                  description:
                      'Em mobile, o menu lateral deve recolher ou virar drawer.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não sobrecarregue com badges em todos os itens',
                  description:
                      'Reserve badges para contagens que exigem atenção do usuário.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
