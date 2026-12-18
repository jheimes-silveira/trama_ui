import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _framedNav(BuildContext context, TrBottomNavigationBar bar) {
  final ds = TrTheme.of(context);
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: ds.colors.outlineVariant),
      borderRadius: ds.borderRadius.md,
    ),
    clipBehavior: Clip.antiAlias,
    child: bar,
  );
}

/// Aba Variantes da documentação de `TrBottomNavigationBar`.
final class BottomNavigationBarVariants
    extends ComponentVariantsTab<TrBottomNavigationBar> {
  /// Cria uma [BottomNavigationBarVariants].
  const BottomNavigationBarVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrBottomNavigationBar>> get variants => [
    DocumentationVariant<TrBottomNavigationBar>(
      name: 'Padrão (TrTheme)',
      description:
          'Herda cores, borda superior, indicador suave e tipografia do '
          'TrBottomNavigationBarStyle.inherit(theme).',
      example: DocumentationExample<TrBottomNavigationBar>(
        title: '4 destinos padrão',
        description: 'Indicador translúcido no item selecionado.',
        componentBuilder: (_) => TrBottomNavigationBar(
          index: 0,
          safeAreaBottom: false,
          onChange: (_) {},
          children: const [
            TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
            TrBottomNavigationBarItem(icon: TrIcons.search, label: 'Buscar'),
            TrBottomNavigationBarItem(icon: TrIcons.bell, label: 'Alertas'),
            TrBottomNavigationBarItem(icon: TrIcons.user, label: 'Perfil'),
          ],
        ),
        contextBuilder: _framedNav,
      ),
    ),
    DocumentationVariant<TrBottomNavigationBar>(
      name: 'Estilo Customizado (TrBottomNavigationBarStyle)',
      description:
          'Personaliza cor de fundo, cor do indicador e raio de borda via '
          'TrBottomNavigationBarStyle.inherit(theme).copyWith(...).',
      example: DocumentationExample<TrBottomNavigationBar>(
        title: 'Indicador secundário em pílula',
        description: 'Usa borderRadius.full e cor secondary.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrBottomNavigationBar(
            index: 1,
            safeAreaBottom: false,
            onChange: (_) {},
            style: TrBottomNavigationBarStyle.inherit(ds).copyWith(
              selectedIconColor: ds.colors.secondary,
              selectedIndicatorColor: ds.colors.secondary.withValues(
                alpha: 0.14,
              ),
              selectedLabelStyle: ds.typography.labelSmall.copyWith(
                color: ds.colors.secondary,
                fontWeight: FontWeight.w600,
              ),
              borderRadius: ds.borderRadius.full,
            ),
            children: const [
              TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
              TrBottomNavigationBarItem(icon: TrIcons.fileText, label: 'Docs'),
              TrBottomNavigationBarItem(icon: TrIcons.user, label: 'Perfil'),
            ],
          );
        },
        contextBuilder: _framedNav,
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Selecionado',
      description:
          'Aplica selectedIndicatorColor, selectedIconColor, selectedLabelStyle '
          'e activeIcon quando definido.',
    ),
    StateItem(
      name: 'Não selecionado',
      description:
          'Fundo transparente com unselectedIconColor e unselectedLabelStyle.',
    ),
    StateItem(
      name: 'Desabilitado',
      description:
          'Item com enabled: false ou barra com onChange: null ignora toques.',
    ),
  ];
}
