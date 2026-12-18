import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _sidebarVariantFrame(BuildContext context, TrSidebar sidebar) {
  final ds = TrTheme.of(context);
  return Container(
    height: 280,
    decoration: BoxDecoration(
      border: Border.all(color: ds.colors.outlineVariant),
      borderRadius: ds.borderRadius.md,
    ),
    clipBehavior: Clip.antiAlias,
    child: Row(
      children: [
        sidebar,
        Expanded(
          child: Container(
            color: ds.colors.surfaceVariant,
            alignment: Alignment.center,
            child: Text(
              'Conteúdo',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

/// Aba Variantes da documentação de `TrSidebar`.
final class SidebarVariants extends ComponentVariantsTab<TrSidebar> {
  /// Cria uma [SidebarVariants].
  const SidebarVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrSidebar>> get variants => [
    DocumentationVariant<TrSidebar>(
      name: 'Expandida Padrão',
      description:
          'Exibe grupos recolhíveis, ícones, rótulos e badges em largura '
          'padrão de 260px.',
      example: DocumentationExample<TrSidebar>(
        title: 'Barra lateral expandida',
        description: 'Navegação principal completa.',
        componentBuilder: (_) => TrSidebar(
          groups: const [
            TrSidebarGroup(
              id: 'main',
              label: 'Navegação',
              children: [
                TrSidebarItem(id: 'home', label: 'Início', icon: TrIcons.home),
                TrSidebarItem(
                  id: 'orders',
                  label: 'Pedidos',
                  icon: TrIcons.fileText,
                  badgeText: '5',
                ),
              ],
            ),
          ],
          currentDestinationId: 'home',
          onDestinationSelected: (_) {},
          mobilePresentationEnabled: false,
          searchEnabled: false,
        ),
        contextBuilder: _sidebarVariantFrame,
      ),
    ),
    DocumentationVariant<TrSidebar>(
      name: 'Com Recolhimento e Utilitários',
      description:
          'Inclui botão de recolher/expandir e utilitários declarativos no '
          'rodapé.',
      example: DocumentationExample<TrSidebar>(
        title: 'Utilitários e collapse',
        description: 'Suporte a ações rápidas de rodapé.',
        componentBuilder: (_) => TrSidebar(
          groups: const [
            TrSidebarGroup(
              id: 'main',
              label: 'Workspace',
              children: [
                TrSidebarItem(id: 'home', label: 'Início', icon: TrIcons.home),
                TrSidebarItem(
                  id: 'clients',
                  label: 'Clientes',
                  icon: TrIcons.user,
                ),
              ],
            ),
          ],
          currentDestinationId: 'clients',
          showCollapseButton: true,
          utilities: const [
            TrSidebarUtility(
              id: 'help',
              icon: TrIcons.info,
              label: 'Central de Ajuda',
            ),
          ],
          onDestinationSelected: (_) {},
          onUtilityPressed: (_) {},
          mobilePresentationEnabled: false,
          searchEnabled: false,
        ),
        contextBuilder: _sidebarVariantFrame,
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Expandida / Recolhida',
      description:
          'Alterna entre expandedWidth (260px) e collapsedWidth (56px) via '
          'TrSidebarController ou showCollapseButton.',
    ),
    StateItem(
      name: 'Item selecionado',
      description:
          'Aplica itemSelectedBackgroundColor, itemSelectedTextStyle e '
          'selectedIconColor.',
    ),
    StateItem(
      name: 'Grupo recolhido',
      description: 'Oculta os filhos do grupo via TrCollapsible preservando o cabeçalho.',
    ),
  ];
}
