import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _crumbFrame(BuildContext context, TrBreadcrumb breadcrumb) {
  final ds = TrTheme.of(context);
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(ds.spacing.md),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      borderRadius: ds.borderRadius.md,
      border: Border.all(color: ds.colors.outlineVariant),
    ),
    child: breadcrumb,
  );
}

/// Aba Variantes da documentação de `TrBreadcrumb`.
final class BreadcrumbVariants extends ComponentVariantsTab<TrBreadcrumb> {
  /// Cria uma [BreadcrumbVariants].
  const BreadcrumbVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrBreadcrumb>> get variants => [
    DocumentationVariant<TrBreadcrumb>(
      name: 'Padrão (Chevron)',
      description:
          'Separador padrão TrIcons.chevronRight herdando cores e tipografia '
          'do TrBreadcrumbStyle.inherit(theme).',
      example: DocumentationExample<TrBreadcrumb>(
        title: 'Trilha padrão',
        description: 'Três níveis com chevron.',
        componentBuilder: (_) => TrBreadcrumb(
          children: [
            TrBreadcrumbItem(child: const Text('Início'), onPress: () {}),
            TrBreadcrumbItem(child: const Text('Produtos'), onPress: () {}),
            const TrBreadcrumbItem(child: Text('Detalhes'), current: true),
          ],
        ),
        contextBuilder: _crumbFrame,
      ),
    ),
    DocumentationVariant<TrBreadcrumb>(
      name: 'Com Itens Recolhidos (TrBreadcrumbItem.collapsed)',
      description:
          'Compacta níveis intermediários em um botão "..." que abre um '
          'TrPopover clicável.',
      example: DocumentationExample<TrBreadcrumb>(
        title: 'Popover intermediário',
        description: 'Ideal para caminhos com 4 ou mais níveis.',
        componentBuilder: (_) => TrBreadcrumb(
          children: [
            TrBreadcrumbItem(child: const Text('Início'), onPress: () {}),
            TrBreadcrumbItem.collapsed(
              items: [
                TrBreadcrumbItem(
                  child: const Text('Configurações'),
                  onPress: () {},
                ),
                TrBreadcrumbItem(
                  child: const Text('Segurança'),
                  onPress: () {},
                ),
              ],
            ),
            const TrBreadcrumbItem(child: Text('Chaves API'), current: true),
          ],
        ),
        contextBuilder: _crumbFrame,
      ),
    ),
    DocumentationVariant<TrBreadcrumb>(
      name: 'Separador Customizado',
      description: 'Substitui o chevron padrão via propriedade divider.',
      example: DocumentationExample<TrBreadcrumb>(
        title: 'Separador em barra',
        description: 'Usa "/" entre os níveis.',
        componentBuilder: (_) => TrBreadcrumb(
          divider: const Text('/'),
          children: [
            TrBreadcrumbItem(child: const Text('Docs'), onPress: () {}),
            TrBreadcrumbItem(child: const Text('Componentes'), onPress: () {}),
            const TrBreadcrumbItem(child: Text('TrBreadcrumb'), current: true),
          ],
        ),
        contextBuilder: _crumbFrame,
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Item navegável',
      description:
          'Usa itemTextStyle (onSurfaceVariant) envolvido em TrTappable.',
    ),
    StateItem(
      name: 'Item atual (current: true)',
      description:
          'Usa currentItemTextStyle (onSurface, w600) sem ação de clique.',
    ),
    StateItem(
      name: 'Item recolhido (...)',
      description: 'Aciona TrPopover com a lista de itens ocultos navegáveis.',
    ),
  ];
}
