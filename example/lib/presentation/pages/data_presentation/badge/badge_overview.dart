import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrBadge].
class BadgeOverviewPage extends StatefulWidget {
  /// Creates a [BadgeOverviewPage].
  const BadgeOverviewPage({super.key});

  @override
  State<BadgeOverviewPage> createState() => _BadgeOverviewPageState();
}

class _BadgeOverviewPageState extends State<BadgeOverviewPage> {
  TrBadgeVariant _variant = TrBadgeVariant.primary;
  bool _showLeading = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrBadge',
      description:
          'PÃ­lula compacta de status e categorizaÃ§Ã£o com 4 variantes semÃ¢nticas (primary, secondary, destructive e outline) derivadas de TrTheme.',
      componentPath: 'lib/src/components/badge/tr_badge.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne entre as 4 variantes semÃ¢nticas e visualize com ou sem Ã­cone.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final variant in TrBadgeVariant.values)
                        TrButton(
                          label: variant.name,
                          variant: _variant == variant
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () => setState(() => _variant = variant),
                        ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Exibir Ã­cone inicial'),
                    value: _showLeading,
                    onChanged: (value) => setState(() => _showLeading = value),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrBadge(
                    variant: _variant,
                    leading: _showLeading
                        ? TrIcon(
                            _variant == TrBadgeVariant.destructive
                                ? TrIcons.error
                                : TrIcons.tag,
                          )
                        : null,
                    child: Text(_badgeLabel(_variant)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _badgeLabel(TrBadgeVariant variant) {
    return switch (variant) {
      TrBadgeVariant.primary => 'Destaque',
      TrBadgeVariant.secondary => 'Em anÃ¡lise',
      TrBadgeVariant.destructive => 'CrÃ­tico',
      TrBadgeVariant.outline => 'Rascunho',
    };
  }
}
