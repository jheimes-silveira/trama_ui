import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrAlert].
class AlertVariantsPage extends StatelessWidget {
  /// Creates an [AlertVariantsPage].
  const AlertVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrAlert — Variantes',
      description:
          'Todas as variantes semânticas mapeadas para TrColors em claro e escuro.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Variantes Semânticas',
            description:
                'Cada variante define fundo, borda, ícone e contraste específicos.',
            child: Column(
              children: <Widget>[
                const TrAlert(
                  variant: TrAlertVariant.default_,
                  title: Text('Default'),
                  subtitle: Text('Mensagem informativa padrão sobre surface.'),
                ),
                SizedBox(height: ds.spacing.md),
                const TrAlert.destructive(
                  title: Text('Destructive'),
                  subtitle: Text('Indica erro crítico usando errorContainer.'),
                ),
                SizedBox(height: ds.spacing.md),
                const TrAlert.warning(
                  title: Text('Warning'),
                  subtitle: Text('Indica alerta preventivo usando warningContainer.'),
                ),
                SizedBox(height: ds.spacing.md),
                const TrAlert.success(
                  title: Text('Success'),
                  subtitle: Text('Confirma conclusão bem-sucedida via successContainer.'),
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Valores do enum TrAlertVariant.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'default_',
                  description: 'Fundo surface, borda outline e ícone primary.',
                ),
                VariantItem(
                  name: 'destructive',
                  description: 'Fundo errorContainer, borda error e texto onErrorContainer.',
                ),
                VariantItem(
                  name: 'warning',
                  description: 'Fundo warningContainer, borda warning e texto onWarningContainer.',
                ),
                VariantItem(
                  name: 'success',
                  description: 'Fundo successContainer, borda success e texto onSuccessContainer.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
