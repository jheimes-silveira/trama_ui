import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrAlert].
class AlertOverviewPage extends StatefulWidget {
  /// Creates an [AlertOverviewPage].
  const AlertOverviewPage({super.key});

  @override
  State<AlertOverviewPage> createState() => _AlertOverviewPageState();
}

class _AlertOverviewPageState extends State<AlertOverviewPage> {
  TrAlertVariant _variant = TrAlertVariant.default_;
  bool _showSubtitle = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    final (String titleText, String subtitleText) = switch (_variant) {
      TrAlertVariant.default_ => (
        'Atualização disponível',
        'Uma nova versão do catálogo está pronta para revisão.',
      ),
      TrAlertVariant.destructive => (
        'Falha na validação',
        'Revise os campos destacados antes de confirmar o envio.',
      ),
      TrAlertVariant.warning => (
        'Atenção ao prazo',
        'O certificado digital expira em 5 dias úteis.',
      ),
      TrAlertVariant.success => (
        'Alterações salvas',
        'Todas as configurações foram sincronizadas com sucesso.',
      ),
    };

    return DocumentationPage(
      title: 'TrAlert',
      description:
          'Banner contextual com variantes semânticas derivadas de TrColors, ícones TrIcons e anúncio automático em leitores de tela via Semantics(liveRegion: true).',
      componentPath: 'lib/src/components/alert/tr_alert.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description:
                'Alterne entre as 4 variantes semânticas e visualize com ou sem subtítulo.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final variant in TrAlertVariant.values)
                        TrButton(
                          label: _variantLabel(variant),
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
                    title: const Text('Exibir subtítulo'),
                    value: _showSubtitle,
                    onChanged: (value) =>
                        setState(() => _showSubtitle = value),
                  ),
                  SizedBox(height: ds.spacing.md),
                  TrAlert(
                    variant: _variant,
                    title: Text(titleText),
                    subtitle: _showSubtitle ? Text(subtitleText) : null,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _variantLabel(TrAlertVariant variant) {
    return switch (variant) {
      TrAlertVariant.default_ => 'Default',
      TrAlertVariant.destructive => 'Destructive',
      TrAlertVariant.warning => 'Warning',
      TrAlertVariant.success => 'Success',
    };
  }
}
