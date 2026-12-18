import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _variantPanel(BuildContext context, String label) {
  final ds = TrTheme.of(context);
  return Container(
    color: ds.colors.surface,
    alignment: Alignment.center,
    padding: EdgeInsets.all(ds.spacing.sm),
    child: Text(
      label,
      style: ds.typography.labelMedium.copyWith(color: ds.colors.onSurface),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    ),
  );
}

/// Aba Variantes da documentação de `TrResizable`.
final class ResizableVariants extends ComponentVariantsTab<TrResizable> {
  /// Cria uma [ResizableVariants].
  const ResizableVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrResizable>> get variants => [
    DocumentationVariant<TrResizable>(
      name: 'Horizontal (Axis.horizontal)',
      description:
          'Divide painéis lado a lado — padrão para layouts mestre-detalhe e '
          'barras laterais redimensionáveis.',
      example: DocumentationExample<TrResizable>(
        title: 'Divisão horizontal',
        description: 'Dois painéis lado a lado (35% / 65%).',
        componentBuilder: (context) => TrResizable(
          axis: Axis.horizontal,
          initialRatios: const [0.35, 0.65],
          minExtent: 72,
          children: [
            _variantPanel(context, 'Navegação'),
            _variantPanel(context, 'Conteúdo'),
          ],
        ),
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Container(
            height: 120,
            decoration: BoxDecoration(
              border: Border.all(color: ds.colors.outlineVariant),
              borderRadius: ds.borderRadius.md,
            ),
            clipBehavior: Clip.antiAlias,
            child: component,
          );
        },
      ),
    ),
    DocumentationVariant<TrResizable>(
      name: 'Vertical (Axis.vertical)',
      description:
          'Empilha painéis verticalmente com alça horizontal, ideal para '
          'editor + console ou gráfico + tabela.',
      example: DocumentationExample<TrResizable>(
        title: 'Divisão vertical',
        description: 'Dois painéis empilhados (55% / 45%).',
        componentBuilder: (context) => TrResizable(
          axis: Axis.vertical,
          initialRatios: const [0.55, 0.45],
          minExtent: 52,
          children: [
            _variantPanel(context, 'Editor'),
            _variantPanel(context, 'Logs'),
          ],
        ),
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Container(
            height: 160,
            decoration: BoxDecoration(
              border: Border.all(color: ds.colors.outlineVariant),
              borderRadius: ds.borderRadius.md,
            ),
            clipBehavior: Clip.antiAlias,
            child: component,
          );
        },
      ),
    ),
    DocumentationVariant<TrResizable>(
      name: 'Estilo Customizado (TrResizableStyle)',
      description:
          'Personaliza espessura da linha divisória, cor ativa e dimensões da '
          'pílula via TrResizableStyle.inherit(theme).copyWith(...).',
      example: DocumentationExample<TrResizable>(
        title: 'Alça destacada',
        description: 'Espessura 3px e alça mais longa.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrResizable(
            minExtent: 72,
            style: TrResizableStyle.inherit(ds).copyWith(
              dividerThickness: 3,
              handleLength: 44,
              activeDividerColor: ds.colors.secondary,
            ),
            children: [
              _variantPanel(context, 'Esquerda'),
              _variantPanel(context, 'Direita'),
            ],
          );
        },
        contextBuilder: (context, component) {
          final ds = TrTheme.of(context);
          return Container(
            height: 120,
            decoration: BoxDecoration(
              border: Border.all(color: ds.colors.outlineVariant),
              borderRadius: ds.borderRadius.md,
            ),
            clipBehavior: Clip.antiAlias,
            child: component,
          );
        },
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Repouso',
      description:
          'Linha divisória em dividerColor (outlineVariant) e pílula em '
          'handleColor.',
    ),
    StateItem(
      name: 'Hover / Arraste',
      description:
          'Linha assume activeDividerColor (colors.primary) e cursor muda '
          'para redimensionamento horizontal ou vertical.',
    ),
    StateItem(
      name: 'Focado por teclado',
      description:
          'Exibe TrFocusedOutline ao redor da alça e aceita teclas de seta '
          'para redimensionar em passos de keyboardStep.',
    ),
  ];
}
