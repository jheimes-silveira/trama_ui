import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrPopover].
class PopoverOverviewPage extends StatefulWidget {
  /// Creates a [PopoverOverviewPage].
  const PopoverOverviewPage({super.key});

  @override
  State<PopoverOverviewPage> createState() => _PopoverOverviewPageState();
}

class _PopoverOverviewPageState extends State<PopoverOverviewPage> {
  final TrPopoverController _controller = TrPopoverController();
  bool _dismissOnTapOutside = true;
  bool _dismissOnEscape = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPopover',
      description:
          'SuperfÃ­cie flutuante ancorada via TrPortal com reposicionamento automÃ¡tico (flip/shift), fechamento por clique fora (TapRegion) e tecla Escape.',
      componentPath: 'lib/src/components/popover/tr_popover.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Configure as opÃ§Ãµes de fechamento e abra o popover ancorado ao botÃ£o.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('dismissOnTapOutside'),
                    value: _dismissOnTapOutside,
                    onChanged: (v) => setState(() => _dismissOnTapOutside = v),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('dismissOnEscape'),
                    value: _dismissOnEscape,
                    onChanged: (v) => setState(() => _dismissOnEscape = v),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrPopover(
                    controller: _controller,
                    dismissOnTapOutside: _dismissOnTapOutside,
                    dismissOnEscape: _dismissOnEscape,
                    popoverBuilder: (context, controller) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Detalhes do Popover',
                            style: ds.typography.titleMedium,
                          ),
                          SizedBox(height: ds.spacing.xs),
                          Text(
                            'ConteÃºdo contextual ancorado ao gatilho usando TrPortal e TrTheme.',
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                          SizedBox(height: ds.spacing.sm),
                          TrButton(
                            label: 'Fechar',
                            variant: TrButtonVariant.outline,
                            onPressed: controller.hide,
                          ),
                        ],
                      );
                    },
                    builder: (context, controller, _) {
                      return TrButton(
                        label: 'Abrir TrPopover',
                        onPressed: controller.toggle,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
