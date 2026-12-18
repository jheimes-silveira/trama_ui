import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _variantBox(BuildContext context, String label) {
  final ds = TrTheme.of(context);
  return Container(
    padding: EdgeInsets.all(ds.spacing.sm),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      borderRadius: ds.borderRadius.sm,
      border: Border.all(color: ds.colors.outlineVariant),
    ),
    child: Text(
      label,
      style: ds.typography.bodySmall.copyWith(color: ds.colors.onSurface),
    ),
  );
}

/// Aba Variantes da documentação de `TrCollapsible`.
final class CollapsibleVariants extends ComponentVariantsTab<TrCollapsible> {
  /// Cria uma [CollapsibleVariants].
  const CollapsibleVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrCollapsible>> get variants => [
    DocumentationVariant<TrCollapsible>(
      name: 'Eixo Vertical (padrão)',
      description: 'Expande e recolhe animando heightFactor.',
      example: DocumentationExample<TrCollapsible>(
        title: 'Axis.vertical',
        description: 'Ideal para accordions, FAQs e seções de formulário.',
        componentBuilder: (context) => TrCollapsible(
          value: 1.0,
          axis: Axis.vertical,
          child: SizedBox(
            width: double.infinity,
            child: _variantBox(context, 'Conteúdo vertical expandido'),
          ),
        ),
      ),
    ),
    DocumentationVariant<TrCollapsible>(
      name: 'Eixo Horizontal',
      description: 'Expande e recolhe animando widthFactor.',
      example: DocumentationExample<TrCollapsible>(
        title: 'Axis.horizontal',
        description: 'Ideal para painéis laterais e barras de filtro.',
        componentBuilder: (context) => TrCollapsible(
          value: 1.0,
          axis: Axis.horizontal,
          child: SizedBox(
            width: 200,
            child: _variantBox(context, 'Painel lateral expandido'),
          ),
        ),
      ),
    ),
    DocumentationVariant<TrCollapsible>(
      name: 'Estilo Customizado',
      description: 'Duração e curva personalizadas via TrCollapsibleStyle.',
      example: DocumentationExample<TrCollapsible>(
        title: 'TrCollapsibleStyle',
        description: 'Transição com 350ms e Curves.easeOutBack.',
        componentBuilder: (context) => TrCollapsible(
          value: 1.0,
          style: const TrCollapsibleStyle(
            duration: Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
          ),
          child: SizedBox(
            width: double.infinity,
            child: _variantBox(context, 'Estilo customizado aplicado'),
          ),
        ),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Expandido (value: 1.0)',
      description: 'Conteúdo totalmente visível com foco e semântica ativos.',
    ),
    StateItem(
      name: 'Em transição (0.0 < value < 1.0)',
      description:
          'Recorta gradualmente via ClipRect e Align sem causar overflow.',
    ),
    StateItem(
      name: 'Recolhido (value: 0.0)',
      description:
          'Extensão zerada com ExcludeFocus e ExcludeSemantics aplicados.',
    ),
  ];
}
