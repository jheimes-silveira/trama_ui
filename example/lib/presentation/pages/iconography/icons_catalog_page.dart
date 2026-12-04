import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';
import '../../widgets/documentation_widgets.dart';

class IconsCatalogPage extends StatelessWidget {
  const IconsCatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Catálogo de Ícones',
      description:
          'Sistema de ícones do Trama UI Design System baseado em Phosphor Icons. '
          'Use TrIcons para ícones curados e TrIcon para renderizá-los.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ComponentSection(
            title: 'Uso Básico',
            description:
                'TrIcon é um widget Stateless que renderiza um ícone a partir de um TrIconData. '
                'É possível especificar tamanho e cor.',
            child: Row(
              children: [
                TrIcon(TrIcons.star, size: 32, color: ds.colors.primary),
                SizedBox(width: ds.spacing.lg),
                TrIcon(TrIcons.checkCircle, size: 24, color: ds.colors.success),
                SizedBox(width: ds.spacing.lg),
                TrIcon(TrIcons.error, size: 24, color: ds.colors.error),
                SizedBox(width: ds.spacing.lg),
                TrIcon(TrIcons.warning, size: 24, color: ds.colors.warning),
              ],
            ),
          ),
          ComponentSection(
            title: 'Tamanhos Padrão',
            description: 'Sizes padrão para manter consistência visual.',
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _SizeExample(size: 16, label: '16px - inline'),
                SizedBox(width: ds.spacing.lg),
                _SizeExample(size: 20, label: '20px - inputs'),
                SizedBox(width: ds.spacing.lg),
                _SizeExample(size: 24, label: '24px - buttons/lists'),
                SizedBox(width: ds.spacing.lg),
                _SizeExample(size: 32, label: '32px - empty states'),
              ],
            ),
          ),
          ComponentSection(
            title: 'Navegação e E-commerce',
            description:
                'Ícones para navegação principal e funcionalidades de e-commerce.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: [
                _IconItem(iconData: TrIcons.home, label: 'home'),
                _IconItem(iconData: TrIcons.favorite, label: 'favorite'),
                _IconItem(iconData: TrIcons.account, label: 'account'),
                _IconItem(iconData: TrIcons.bag, label: 'bag'),
                _IconItem(iconData: TrIcons.parcel, label: 'parcel'),
                _IconItem(iconData: TrIcons.search, label: 'search'),
                _IconItem(iconData: TrIcons.help, label: 'help'),
                _IconItem(iconData: TrIcons.cart, label: 'cart'),
                _IconItem(iconData: TrIcons.categories, label: 'categories'),
                _IconItem(
                  iconData: TrIcons.addShoppingCart,
                  label: 'addShoppingCart',
                ),
                _IconItem(iconData: TrIcons.inventory, label: 'inventory'),
                _IconItem(
                  iconData: TrIcons.removeShoppingCart,
                  label: 'removeShoppingCart',
                ),
                _IconItem(iconData: TrIcons.hanger, label: 'hanger'),
                _IconItem(iconData: TrIcons.tag, label: 'tag'),
              ],
            ),
          ),
          ComponentSection(
            title: 'UI Components e Ações',
            description:
                'Ícones para componentes de interface e ações do usuário.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: [
                _IconItem(iconData: TrIcons.arrowBack, label: 'arrowBack'),
                _IconItem(iconData: TrIcons.close, label: 'close'),
                _IconItem(iconData: TrIcons.menu, label: 'menu'),
                _IconItem(iconData: TrIcons.chevronDown, label: 'chevronDown'),
                _IconItem(
                  iconData: TrIcons.chevronRight,
                  label: 'chevronRight',
                ),
                _IconItem(iconData: TrIcons.chevronLeft, label: 'chevronLeft'),
                _IconItem(
                  iconData: TrIcons.arrowForward,
                  label: 'arrowForward',
                ),
                _IconItem(iconData: TrIcons.refresh, label: 'refresh'),
                _IconItem(iconData: TrIcons.tune, label: 'tune'),
                _IconItem(iconData: TrIcons.add, label: 'add'),
                _IconItem(iconData: TrIcons.remove, label: 'remove'),
                _IconItem(iconData: TrIcons.radioOff, label: 'radioOff'),
                _IconItem(iconData: TrIcons.radioOn, label: 'radioOn'),
                _IconItem(iconData: TrIcons.imageBroken, label: 'imageBroken'),
              ],
            ),
          ),
          ComponentSection(
            title: 'Feedback e Status',
            description: 'Ícones para feedback visual e estados de conteúdo.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: [
                _IconItem(
                  iconData: TrIcons.notifications,
                  label: 'notifications',
                ),
                _IconItem(iconData: TrIcons.share, label: 'share'),
                _IconItem(iconData: TrIcons.star, label: 'star'),
                _IconItem(iconData: TrIcons.chat, label: 'chat'),
                _IconItem(iconData: TrIcons.locationOn, label: 'locationOn'),
                _IconItem(iconData: TrIcons.checkCircle, label: 'checkCircle'),
                _IconItem(iconData: TrIcons.info, label: 'info'),
                _IconItem(iconData: TrIcons.error, label: 'error'),
              ],
            ),
          ),
          ComponentSection(
            title: 'Aparência e Temas',
            description: 'Ícones relacionados a temas visuais.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: [
                _IconItem(iconData: TrIcons.sun, label: 'sun'),
                _IconItem(iconData: TrIcons.moon, label: 'moon'),
                _IconItem(
                  iconData: TrIcons.brightnessAuto,
                  label: 'brightnessAuto',
                ),
                _IconItem(iconData: TrIcons.palette, label: 'palette'),
                _IconItem(iconData: TrIcons.typography, label: 'typography'),
                _IconItem(iconData: TrIcons.colorLens, label: 'colorLens'),
                _IconItem(iconData: TrIcons.ruler, label: 'ruler'),
              ],
            ),
          ),
          ComponentSection(
            title: 'Interação e Dados',
            description: 'Ícones para interação com dados e conteúdo.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: [
                _IconItem(iconData: TrIcons.visibility, label: 'visibility'),
                _IconItem(
                  iconData: TrIcons.visibilityOff,
                  label: 'visibilityOff',
                ),
                _IconItem(iconData: TrIcons.copy, label: 'copy'),
                _IconItem(iconData: TrIcons.paperPlane, label: 'paperPlane'),
                _IconItem(
                  iconData: TrIcons.dotsSixVertical,
                  label: 'dotsSixVertical',
                ),
                _IconItem(
                  iconData: TrIcons.moreVertical,
                  label: 'moreVertical',
                ),
                _IconItem(iconData: TrIcons.magicWand, label: 'magicWand'),
              ],
            ),
          ),
          ComponentSection(
            title: 'Negócios e Enterprise',
            description: 'Ícones para funcionalidades de negócio.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: [
                _IconItem(iconData: TrIcons.chartBar, label: 'chartBar'),
                _IconItem(iconData: TrIcons.users, label: 'users'),
                _IconItem(iconData: TrIcons.fileText, label: 'fileText'),
                _IconItem(iconData: TrIcons.signOut, label: 'signOut'),
                _IconItem(iconData: TrIcons.calendar, label: 'calendar'),
                _IconItem(iconData: TrIcons.bank, label: 'bank'),
                _IconItem(
                  iconData: TrIcons.currencyCircleDollar,
                  label: 'currencyCircleDollar',
                ),
                _IconItem(iconData: TrIcons.check, label: 'check'),
                _IconItem(iconData: TrIcons.warning, label: 'warning'),
                _IconItem(
                  iconData: TrIcons.uploadSimple,
                  label: 'uploadSimple',
                ),
                _IconItem(iconData: TrIcons.upload, label: 'upload'),
                _IconItem(iconData: TrIcons.list, label: 'list'),
                _IconItem(iconData: TrIcons.receipt, label: 'receipt'),
                _IconItem(iconData: TrIcons.buildings, label: 'buildings'),
                _IconItem(iconData: TrIcons.schedule, label: 'schedule'),
                _IconItem(iconData: TrIcons.cancel, label: 'cancel'),
                _IconItem(iconData: TrIcons.searchOff, label: 'searchOff'),
                _IconItem(
                  iconData: TrIcons.arrowDropDown,
                  label: 'arrowDropDown',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Integrações e Marcas',
            description: 'Ícones para plataformas de e-commerce integradas.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: [
                _IconItem(iconData: TrIcons.nuvemshop, label: 'nuvemshop'),
                _IconItem(iconData: TrIcons.shopify, label: 'shopify'),
                _IconItem(iconData: TrIcons.vtex, label: 'vtex'),
                _IconItem(iconData: TrIcons.woocommerce, label: 'woocommerce'),
              ],
            ),
          ),
          ComponentSection(
            title: 'Navegação Expandida',
            description:
                'Ícones adicionais para expansão e recolhimento de conteúdo.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: [
                _IconItem(
                  iconData: TrIcons.arrowsOutCardinal,
                  label: 'arrowsOutCardinal',
                ),
                _IconItem(
                  iconData: TrIcons.arrowsInCardinal,
                  label: 'arrowsInCardinal',
                ),
                _IconItem(iconData: TrIcons.business, label: 'business'),
                _IconItem(iconData: TrIcons.person, label: 'person'),
                _IconItem(iconData: TrIcons.group, label: 'group'),
                _IconItem(iconData: TrIcons.firstPage, label: 'firstPage'),
                _IconItem(iconData: TrIcons.lastPage, label: 'lastPage'),
              ],
            ),
          ),
          ComponentSection(
            title: 'Uso em Código',
            description: 'Exemplos de como usar ícones no código.',
            child: Container(
              padding: EdgeInsets.all(ds.spacing.md),
              decoration: BoxDecoration(
                color: ds.colors.surfaceContainerHighest,
                borderRadius: ds.borderRadius.sm,
              ),
              child: const SelectableText(
                '// Ícone simples\n'
                'TrIcon(TrIcons.star, size: 20)\n\n'
                '// Ícone com cor\n'
                'TrIcon(TrIcons.check, color: ds.colors.success)\n\n'
                '// Botão de ícone\n'
                'TrIconButton(\n'
                '  icon: TrIcons.refresh,\n'
                '  onPressed: () {},\n'
                '  tooltip: "Atualizar",\n'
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

class _IconItem extends StatelessWidget {
  final TrIconData iconData;
  final String label;

  const _IconItem({required this.iconData, required this.label});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Tooltip(
      message: label,
      child: Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          color: ds.colors.surfaceContainerHighest,
          borderRadius: ds.borderRadius.sm,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TrIcon(iconData, size: 24, color: ds.colors.onSurface),
            SizedBox(height: ds.spacing.xxs),
            Text(
              label,
              style: ds.typography.labelSmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}

class _SizeExample extends StatelessWidget {
  final double size;
  final String label;

  const _SizeExample({required this.size, required this.label});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      children: [
        TrIcon(TrIcons.star, size: size, color: ds.colors.primary),
        SizedBox(height: ds.spacing.xs),
        Text(
          label,
          style: ds.typography.labelSmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
