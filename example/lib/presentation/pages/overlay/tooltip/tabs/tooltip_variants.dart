import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Variantes da documentação de `TrTooltip`.
final class TooltipVariants extends ComponentVariantsTab<TrTooltip> {
  /// Cria uma [TooltipVariants].
  const TooltipVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrTooltip>> get variants => [
    DocumentationVariant<TrTooltip>(
      name: 'Superior (Padrão)',
      description: 'Abre acima do alvo (targetAnchor: topCenter, followerAnchor: bottomCenter).',
      example: DocumentationExample<TrTooltip>(
        title: 'Tooltip superior',
        description: 'Posição padrão com deslocamento vertical de -6px.',
        componentBuilder: (context) => TrTooltip(
          tip: const Text('Dica exibida acima'),
          child: TrButton(
            variant: TrButtonVariant.outline,
            onPressed: () {},
            child: const Text('Hover acima'),
          ),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrTooltip>(
      name: 'Inferior (bottomCenter / topCenter)',
      description: 'Ideal para elementos próximos ao topo da viewport.',
      example: DocumentationExample<TrTooltip>(
        title: 'Tooltip inferior',
        description: 'Posicionado abaixo do gatilho.',
        componentBuilder: (context) => TrTooltip(
          targetAnchor: AlignmentDirectional.bottomCenter,
          followerAnchor: AlignmentDirectional.topCenter,
          offset: const Offset(0, 6),
          tip: const Text('Dica exibida abaixo'),
          child: TrButton(
            variant: TrButtonVariant.outline,
            onPressed: () {},
            child: const Text('Hover abaixo'),
          ),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationVariant<TrTooltip>(
      name: 'Estilo Customizado (TrTooltipStyle)',
      description:
          'Personaliza largura máxima, cores e padding via '
          'TrTooltipStyle.inherit(theme).copyWith(...).',
      example: DocumentationExample<TrTooltip>(
        title: 'Tooltip compacto',
        description: 'Largura máxima de 180px e hover imediato.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrTooltip(
            hoverEnterDuration: Duration.zero,
            style: TrTooltipStyle.inherit(ds).copyWith(maxWidth: 180),
            tip: const Text('Dica com largura máxima de 180px.'),
            child: TrButton(
              variant: TrButtonVariant.outline,
              onPressed: () {},
              child: const Text('Hover imediato'),
            ),
          );
        },
        contextBuilder: (context, component) => component,
      ),
    ),
  ];
}
