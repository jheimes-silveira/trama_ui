import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class BottomNavPage extends StatefulWidget {
  const BottomNavPage({super.key});

  @override
  State<BottomNavPage> createState() => _BottomNavPageState();
}

class _BottomNavPageState extends State<BottomNavPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrBottomNavigationBar',
      description:
          'Navegação inferior com blur e radius no topo. Use em mobile para navegação principal.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Uso Típico',
            description: 'Bottom navigation em mobile com 3 itens.',
            child: Container(
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: Column(
                children: [
                  Container(
                    height: 200,
                    width: double.infinity,
                    color: ds.colors.surfaceContainerHighest,
                    child: Center(
                      child: Text(
                        ['Início', 'Buscar', 'Perfil'][_selectedIndex],
                        style: ds.typography.headlineMedium,
                      ),
                    ),
                  ),
                  TrBottomNavigationBar(
                    currentIndex: _selectedIndex,
                    onTap: (index) => setState(() => _selectedIndex = index),
                    items: [
                      TrBottomNavigationBarItem(
                        icon: TrIcon(TrIcons.home),
                        label: 'Início',
                      ),
                      TrBottomNavigationBarItem(
                        icon: TrIcon(TrIcons.search),
                        label: 'Buscar',
                      ),
                      TrBottomNavigationBarItem(
                        icon: TrIcon(TrIcons.account),
                        label: 'Perfil',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Com4 Itens',
            description: 'Bottom navigation com mais itens.',
            child: TrBottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: (index) => setState(() => _selectedIndex = index),
              items: [
                TrBottomNavigationBarItem(
                  icon: TrIcon(TrIcons.home),
                  label: 'Início',
                ),
                TrBottomNavigationBarItem(
                  icon: TrIcon(TrIcons.fileText),
                  label: 'Docs',
                ),
                TrBottomNavigationBarItem(
                  icon: TrIcon(TrIcons.notifications),
                  label: 'Alertas',
                ),
                TrBottomNavigationBarItem(
                  icon: TrIcon(TrIcons.account),
                  label: 'Perfil',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Tipo Shifting',
            description: 'Bottom navigation com animação shifting.',
            child: TrBottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: (index) => setState(() => _selectedIndex = index),
              type: TrBottomNavigationBarType.shifting,
              items: [
                TrBottomNavigationBarItem(
                  icon: TrIcon(TrIcons.home),
                  label: 'Início',
                ),
                TrBottomNavigationBarItem(
                  icon: TrIcon(TrIcons.search),
                  label: 'Buscar',
                ),
                TrBottomNavigationBarItem(
                  icon: TrIcon(TrIcons.account),
                  label: 'Perfil',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Esconder Labels',
            description: 'Bottom navigation sem labels.',
            child: TrBottomNavigationBar(
              currentIndex: _selectedIndex,
              onTap: (index) => setState(() => _selectedIndex = index),
              showUnselectedLabels: false,
              items: [
                TrBottomNavigationBarItem(
                  icon: TrIcon(TrIcons.home),
                  label: 'Início',
                ),
                TrBottomNavigationBarItem(
                  icon: TrIcon(TrIcons.search),
                  label: 'Buscar',
                ),
                TrBottomNavigationBarItem(
                  icon: TrIcon(TrIcons.account),
                  label: 'Perfil',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Responsividade',
            description:
                'Em desktop, substitua por NavigationRail ou drawer lateral.',
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: ds.colors.surfaceContainerHighest,
                      borderRadius: ds.borderRadius.sm,
                    ),
                    child: Row(
                      children: [
                        TrIcon(
                          TrIcons.checkCircle,
                          size: 20,
                          color: ds.colors.success,
                        ),
                        SizedBox(width: ds.spacing.sm),
                        Expanded(
                          child: Text(
                            'Mobile: BottomNavigationBar visível',
                            style: ds.typography.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: ds.spacing.md),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(ds.spacing.md),
                    decoration: BoxDecoration(
                      color: ds.colors.surfaceContainerHighest,
                      borderRadius: ds.borderRadius.sm,
                    ),
                    child: Row(
                      children: [
                        TrIcon(
                          TrIcons.checkCircle,
                          size: 20,
                          color: ds.colors.success,
                        ),
                        SizedBox(width: ds.spacing.sm),
                        Expanded(
                          child: Text(
                            'Desktop: NavigationRail ou drawer',
                            style: ds.typography.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Propriedades configuráveis do TrBottomNavigationBar.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ParamRow(
                  param: 'items',
                  type: 'List<TrBottomNavigationBarItem>',
                  description: 'Lista de itens de navegação.',
                ),
                ParamRow(
                  param: 'currentIndex',
                  type: 'int',
                  description: 'Índice do item selecionado.',
                ),
                ParamRow(
                  param: 'onTap',
                  type: 'ValueChanged<int>',
                  description: 'Callback quando um item é tocado.',
                ),
                ParamRow(
                  param: 'type',
                  type: 'TrBottomNavigationBarType',
                  defaultValue: 'fixed',
                  description: 'Tipo de animação (fixed ou shifting).',
                ),
                ParamRow(
                  param: 'showSelectedLabels',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Se deve mostrar labels dos itens selecionados.',
                ),
                ParamRow(
                  param: 'showUnselectedLabels',
                  type: 'bool',
                  defaultValue: 'true',
                  description:
                      'Se deve mostrar labels dos itens não selecionados.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de uso do TrBottomNavigationBar.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                'TrBottomNavigationBar(\n'
                '  currentIndex: _selectedIndex,\n'
                '  onTap: (index) {\n'
                '    setState(() => _selectedIndex = index);\n'
                '  },\n'
                '  items: [\n'
                '    TrBottomNavigationBarItem(\n'
                '      icon: TrIcon(TrIcons.home),\n'
                '      label: "Início",\n'
                '    ),\n'
                '    TrBottomNavigationBarItem(\n'
                '      icon: TrIcon(TrIcons.search),\n'
                '      label: "Buscar",\n'
                '    ),\n'
                '    TrBottomNavigationBarItem(\n'
                '      icon: TrIcon(TrIcons.account),\n'
                '      label: "Perfil",\n'
                '    ),\n'
                '  ],\n'
                ')',
                style: TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
