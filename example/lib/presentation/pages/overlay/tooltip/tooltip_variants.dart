import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrTooltip].
class TooltipVariantsPage extends StatelessWidget {
  /// Creates a [TooltipVariantsPage].
  const TooltipVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Variantes de TrTooltip',
      description: 'Posicionamento acima/abaixo e customização de delays e estilo.',
      componentPath: 'lib/src/components/tooltip/tr_tooltip_style.dart',
      child: ComponentSection(
        title: 'Ancoragem e Delay',
        description: 'Tooltip instantâneo acima e tooltip abaixo com estilo primário.',
        child: TrCard(
          child: Wrap(
            spacing: ds.spacing.md,
            runSpacing: ds.spacing.md,
            children: <Widget>[
              TrTooltip(
                hoverEnterDuration: Duration.zero,
                tip: const Text('Exibição imediata (0ms)'),
                child: TrButton(
                  label: 'Instantâneo',
                  onPressed: () {},
                ),
              ),
              TrTooltip(
                targetAnchor: AlignmentDirectional.bottomCenter,
                followerAnchor: AlignmentDirectional.topCenter,
                offset: const Offset(0, 6),
                style: TrTooltipStyle.inherit(ds).copyWith(
                  backgroundColor: ds.colors.primary,
                  foregroundColor: ds.colors.onPrimary,
                  textStyle: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onPrimary,
                  ),
                ),
                tip: const Text('Ancorado abaixo com cor primária'),
                child: TrButton(
                  label: 'Abaixo (Primário)',
                  variant: TrButtonVariant.outline,
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
