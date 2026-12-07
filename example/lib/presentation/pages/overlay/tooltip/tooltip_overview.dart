import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrTooltip].
class TooltipOverviewPage extends StatefulWidget {
  /// Creates a [TooltipOverviewPage].
  const TooltipOverviewPage({super.key});

  @override
  State<TooltipOverviewPage> createState() => _TooltipOverviewPageState();
}

class _TooltipOverviewPageState extends State<TooltipOverviewPage> {
  final TrTooltipController _controller = TrTooltipController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTooltip',
      description:
          'Dica flutuante ancorada via TrPortal, disparada por hover (com hoverEnterDuration e hoverExitDuration) e long-press, com cancelamento automÃ¡tico de timers no dispose() e Semantics(tooltip: ...).',
      componentPath: 'lib/src/components/tooltip/tr_tooltip.dart',
      child: ComponentSection(
        title: 'Playground Interativo',
        description:
            'Passe o mouse sobre o botÃ£o ou pressione e segure para exibir a dica.',
        child: TrCard(
          child: Wrap(
            spacing: ds.spacing.md,
            runSpacing: ds.spacing.sm,
            children: <Widget>[
              TrTooltip(
                controller: _controller,
                semanticsTooltip: 'Atalho Ctrl+K',
                tip: const Text('Atalho Ctrl+K'),
                child: TrButton(
                  label: 'Buscar (Hover / Long-press)',
                  onPressed: () {},
                ),
              ),
              TrButton(
                label: 'Alternar via Controller',
                variant: TrButtonVariant.outline,
                onPressed: _controller.toggle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
