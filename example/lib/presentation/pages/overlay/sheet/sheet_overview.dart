import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrSheet].
class SheetOverviewPage extends StatefulWidget {
  /// Creates a [SheetOverviewPage].
  const SheetOverviewPage({super.key});

  @override
  State<SheetOverviewPage> createState() => _SheetOverviewPageState();
}

class _SheetOverviewPageState extends State<SheetOverviewPage> {
  TrSheetSide _side = TrSheetSide.bottom;
  bool _barrierDismissible = true;
  bool _draggable = true;

  void _openSheet() {
    showTrSheet<void>(
      context: context,
      side: _side,
      barrierDismissible: _barrierDismissible,
      draggable: _draggable,
      builder: (sheetContext) {
        final ds = TrTheme.of(sheetContext);
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Painel Modal (${_side.name})',
              style: ds.typography.titleLarge,
            ),
            SizedBox(height: ds.spacing.xs),
            Text(
              'Este painel ancora na borda ${_side.name}, aplica TrColors.scrim e suporta gesto de arraste e Escape quando habilitados.',
              style: ds.typography.bodyMedium.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
            SizedBox(height: ds.spacing.lg),
            TrButton(
              label: 'Fechar Sheet',
              onPressed: () => Navigator.of(sheetContext).pop(),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSheet',
      description:
          'Folha modal ancorada nas 4 bordas da viewport (top, bottom, left, right) com TrColors.scrim, gesto de arraste para fechar e FocusScope.',
      componentPath: 'lib/src/components/sheet/tr_sheet.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Escolha o lado de ancoragem, habilite arraste e bloqueio de scrim antes de abrir.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final side in TrSheetSide.values)
                        TrButton(
                          label: side.name.toUpperCase(),
                          variant: _side == side
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () => setState(() => _side = side),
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
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('draggable (arrastar para fechar)'),
                    value: _draggable,
                    onChanged: (value) => setState(() => _draggable = value),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrButton(
                    label: 'Abrir TrSheet (${_side.name})',
                    onPressed: _openSheet,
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
