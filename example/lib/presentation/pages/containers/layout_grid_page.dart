import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../widgets/documentation_widgets.dart';

class LayoutGridPage extends StatelessWidget {
  const LayoutGridPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'Grade de Layout',
      description:
          'O TrLayoutGrid organiza automaticamente os filhos em uma grade responsiva que se adapta à largura disponível. Ele calcula as colunas com base em minColumnWidth e pode ser limitado com maxColumns.',
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BasicLayoutGridSection(),
          _MinColumnWidthSection(),
          _MaxColumnsSection(),
          _CustomGapSection(),
        ],
      ),
    );
  }
}

class _BasicLayoutGridSection extends StatelessWidget {
  const _BasicLayoutGridSection();

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return ComponentSection(
      title: 'Grade de Layout Básica',
      description:
          'Grade padrão com minColumnWidth de 200px. A grade ajusta automaticamente o número de colunas conforme o espaço disponível.',
      child: TrLayoutGrid(
        children: List.generate(
          6,
          (index) => _GridItem(
            label: 'Item ${index + 1}',
            color: _getItemColor(ds, index),
          ),
        ),
      ),
    );
  }
}

class _MinColumnWidthSection extends StatelessWidget {
  const _MinColumnWidthSection();

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return ComponentSection(
      title: 'minColumnWidth Personalizado',
      description:
          'Ajuste a largura mínima da coluna para controlar quantos itens cabem por linha. Valores menores criam mais colunas.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'minColumnWidth: 150',
            style: ds.typography.labelMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          TrLayoutGrid(
            minColumnWidth: 150,
            children: List.generate(
              8,
              (index) => _GridItem(
                label: 'Item ${index + 1}',
                color: _getItemColor(ds, index),
              ),
            ),
          ),
          SizedBox(height: ds.spacing.lg),
          Text(
            'minColumnWidth: 300',
            style: ds.typography.labelMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          TrLayoutGrid(
            minColumnWidth: 300,
            children: List.generate(
              4,
              (index) => _GridItem(
                label: 'Item ${index + 1}',
                color: _getItemColor(ds, index),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MaxColumnsSection extends StatelessWidget {
  const _MaxColumnsSection();

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return ComponentSection(
      title: 'Máximo de Colunas',
      description:
          'Limite o número máximo de colunas mesmo quando houver espaço para mais itens com base em minColumnWidth.',
      child: TrLayoutGrid(
        minColumnWidth: 150,
        maxColumns: 3,
        children: List.generate(
          9,
          (index) => _GridItem(
            label: 'Item ${index + 1}',
            color: _getItemColor(ds, index),
          ),
        ),
      ),
    );
  }
}

class _CustomGapSection extends StatelessWidget {
  const _CustomGapSection();

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return ComponentSection(
      title: 'Espaçamentos Personalizados',
      description: 'Ajuste o espaçamento de colunas e linhas entre os itens.',
      child: TrLayoutGrid(
        columnGap: ds.spacing.lg,
        rowGap: ds.spacing.lg,
        children: List.generate(
          6,
          (index) => _GridItem(
            label: 'Item ${index + 1}',
            color: _getItemColor(ds, index),
          ),
        ),
      ),
    );
  }
}

class _GridItem extends StatelessWidget {
  const _GridItem({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: ds.borderRadius.sm,
        border: Border.all(color: color.withValues(alpha: 0.4), width: 1),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(TrIcons.gridFour.icon, size: 24, color: color),
          SizedBox(height: ds.spacing.xs),
          Text(
            label,
            style: ds.typography.labelMedium.copyWith(
              color: ds.colors.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

Color _getItemColor(TrTheme ds, int index) {
  final colors = [
    ds.colors.primary,
    ds.colors.secondary,
    ds.colors.tertiary,
    ds.colors.error,
    ds.colors.success,
    ds.colors.warning,
    ds.colors.secondaryContainer,
  ];
  return colors[index % colors.length];
}
