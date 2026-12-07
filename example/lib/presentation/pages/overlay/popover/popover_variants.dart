import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrPopover].
class PopoverVariantsPage extends StatelessWidget {
  /// Creates a [PopoverVariantsPage].
  const PopoverVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'Variantes de TrPopover',
      description:
          'Exemplos de ancoragem direcional e customizaÃ§Ã£o via TrPopoverStyle.inherit(TrTheme).copyWith(...).',
      componentPath: 'lib/src/components/popover/tr_popover_style.dart',
      child: ComponentSection(
        title: 'Ancoragem e Estilo Customizado',
        description: 'Popover padrÃ£o abaixo do gatilho e popover acima com estilo customizado.',
        child: TrCard(
          child: Wrap(
            spacing: ds.spacing.md,
            runSpacing: ds.spacing.md,
            children: <Widget>[
              TrPopover(
                popoverBuilder: (context, _) => const Text(
                  'Ancorado abaixo (bottomStart -> topStart).',
                ),
                builder: (context, controller, _) => TrButton(
                  label: 'Abaixo (PadrÃ£o)',
                  onPressed: controller.toggle,
                ),
              ),
              TrPopover(
                targetAnchor: AlignmentDirectional.topStart,
                followerAnchor: AlignmentDirectional.bottomStart,
                offset: const Offset(0, -6),
                style: TrPopoverStyle.inherit(ds).copyWith(
                  borderColor: ds.colors.primary,
                  borderWidth: 1.5,
                ),
                popoverBuilder: (context, _) => const Text(
                  'Ancorado acima com borda primÃ¡ria.',
                ),
                builder: (context, controller, _) => TrButton(
                  label: 'Acima (Customizado)',
                  variant: TrButtonVariant.outline,
                  onPressed: controller.toggle,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
