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
  String _lastOutcome = 'Nenhuma ação executada';

  Future<void> _openDialog() async {
    final confirmed = await showTrDialog<bool>(
      context: context,
      barrierDismissible: _barrierDismissible,
      builder: (dialogContext) {
        return TrDialog(
          direction: _direction,
          title: const Text('Confirmar publicação'),
          body: const Text(
            'Deseja publicar as alterações do catálogo agora? Esta ação ficará visível para toda a equipe.',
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
        true => 'Confirmado pelo usuário',
        false => 'Cancelado pelo botão',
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
          'Diálogo modal estilizado via TrDialogStyle.inherit(TrTheme) com FocusScope (focus trap), Semantics(scopesRoute: true, namesRoute: true), suporte a Escape e layouts horizontal, vertical e adaptativo.',
      componentPath: 'lib/src/components/dialog/tr_dialog.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Configure a direção das ações e o comportamento do scrim antes de abrir o diálogo.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      TrButton(
                        label: 'Ações: Horizontal',
                        variant: _direction == Axis.horizontal
                            ? TrButtonVariant.primary
                            : TrButtonVariant.outline,
                        onPressed: () =>
                            setState(() => _direction = Axis.horizontal),
                      ),
                      TrButton(
                        label: 'Ações: Vertical',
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
                        'Último resultado: $_lastOutcome',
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
