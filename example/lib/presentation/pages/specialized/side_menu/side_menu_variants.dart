// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for the domain-exclusive [TrSideMenu].
class SideMenuVariantsPage extends StatefulWidget {
  /// Creates a [SideMenuVariantsPage].
  const SideMenuVariantsPage({super.key});

  @override
  State<SideMenuVariantsPage> createState() => _SideMenuVariantsPageState();
}

class _SideMenuVariantsPageState extends State<SideMenuVariantsPage> {
  final SideMenuController _controller = SideMenuController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<SideMenuItem> _items(TrColors colors) {
    return <SideMenuItem>[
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
      TrSideMenuMenuItem(
        icon: TrIcons.fileText,
        label: 'Documentos',
        badge: '3',
        targetIndex: 2,
        controller: _controller,
        colors: colors,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSideMenu — Variantes',
      description: 'Modo expandido/compacto, com cabeçalho e rodapé.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Com Toggle (expandido/compacto)',
            description:
                'O toggle alterna entre os modos open e compact automaticamente.',
            child: TrCard(
              padding: EdgeInsets.zero,
              child: SizedBox(
                height: 340,
                child: TrSideMenu(
                  controller: _controller,
                  items: _items(ds.colors),
                  title: Padding(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: Text('Menu', style: ds.typography.titleSmall),
                  ),
                  showToggle: true,
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Com Cabeçalho e Rodapé',
            description: 'Slots de title e footer com conteúdo customizado.',
            child: TrCard(
              padding: EdgeInsets.zero,
              child: SizedBox(
                height: 340,
                child: TrSideMenu(
                  controller: _controller,
                  items: _items(ds.colors),
                  title: Padding(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: Text(
                      'Trama UI',
                      style: ds.typography.titleSmall.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  footer: Padding(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: Row(
                      children: <Widget>[
                        const TrIcon(TrIcons.account, size: 18),
                        SizedBox(width: ds.spacing.sm),
                        Text('Maria Admin', style: ds.typography.bodySmall),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Recursos suportados pelo componente.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'showToggle: true',
                  description: 'Alterna entre modo aberto e compacto.',
                ),
                VariantItem(
                  name: 'title / footer',
                  description: 'Slots de cabeçalho e rodapé.',
                ),
                VariantItem(
                  name: 'Seções e espaçadores',
                  description: 'TrSideMenuSectionItem e TrSideMenuSpacerItem.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
