import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrDialog].
class DialogOverviewPage extends StatefulWidget {
  /// Creates a [DialogOverviewPage].
  const DialogOverviewPage({super.key});

  @override
  State<DialogOverviewPage> createState() => _DialogOverviewPageState();
}

class _DialogOverviewPageState extends State<DialogOverviewPage> {
  Axis _direction = Axis.horizontal;
  bool _barrierDismissible = true;
  String _lastOutcome = 'Nenhuma aÃ§Ã£o executada';

  Future<void> _openDialog() async {
    final confirmed = await showTrDialog<bool>(
      context: context,
      barrierDismissible: _barrierDismissible,
      builder: (dialogContext) {
        return TrDialog(
          direction: _direction,
          title: const Text('Confirmar publicaÃ§Ã£o'),
          body: const Text(
            'Deseja publicar as alteraÃ§Ãµes do catÃ¡logo agora? Esta aÃ§Ã£o ficarÃ¡ visÃ­vel para toda a equipe.',
          ),
          actions: <Widget>[
            TrButton(
              label: 'Cancelar',
              variant: TrButtonVariant.outline,
              onPressed: () => Navigator.of(dialogContext).pop(false),
            ),
            TrButton(
              label: 'Confirmar',
              onPressed: () => Navigator.of(dialogContext).pop(true),
            ),
          ],
        );
      },
    );

    if (!mounted) return;
    setState(() {
      _lastOutcome = switch (confirmed) {
        true => 'Confirmado pelo usuÃ¡rio',
        false => 'Cancelado pelo botÃ£o',
        null => 'Fechado por scrim ou Escape',
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrDialog',
      description:
          'DiÃ¡logo modal estilizado via TrDialogStyle.inherit(TrTheme) com FocusScope (focus trap), Semantics(scopesRoute: true, namesRoute: true), suporte a Escape e layouts horizontal, vertical e adaptativo.',
      componentPath: 'lib/src/components/dialog/tr_dialog.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Configure a direÃ§Ã£o das aÃ§Ãµes e o comportamento do scrim antes de abrir o diÃ¡logo.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: 'AÃ§Ãµes: Horizontal',
                        variant: _direction == Axis.horizontal
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () =>
                            setState(() => _direction = Axis.horizontal),
                      ),
                      TrButton(
                        label: 'AÃ§Ãµes: Vertical',
                        variant: _direction == Axis.vertical
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () =>
                            setState(() => _direction = Axis.vertical),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('barrierDismissible (scrim e Escape)'),
                    value: _barrierDismissible,
                    onChanged: (value) =>
                        setState(() => _barrierDismissible = value),
                  ),
                  SizedBox(height: ds.spacing.md),
                  Wrap(
                    spacing: ds.spacing.md,
                    runSpacing: ds.spacing.sm,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      TrButton(
                        label: 'Abrir TrDialog',
                        onPressed: _openDialog,
                      ),
                      Text(
                        'Ãšltimo resultado: $_lastOutcome',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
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
