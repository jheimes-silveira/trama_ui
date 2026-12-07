import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrCard] and legacy compatibility.
class CardVariantsPage extends StatelessWidget {
  /// Creates a [CardVariantsPage].
  const CardVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCard â€” Variantes',
      description:
          'Modos estruturados (title/subtitle/image), TrCard.raw e compatibilidade com TrLegacyCard.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'ComposiÃ§Ãµes Suportadas',
            description: 'Adapta-se desde cartÃµes simples atÃ© mÃ­dia + cabeÃ§alho.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const TrCard(
                  title: Text('Card Estruturado'),
                  subtitle: Text('Com tÃ­tulo e subtÃ­tulo estilizados por TrCardStyle.'),
                  child: Text('ConteÃºdo principal com espaÃ§amento automÃ¡tico.'),
                ),
                SizedBox(height: ds.spacing.md),
                const TrCard.raw(
                  child: Text('TrCard.raw â€” corpo livre sem cabeÃ§alho estruturado.'),
                ),
                SizedBox(height: ds.spacing.md),
                // ignore: deprecated_member_use_from_same_package, deprecated_member_use
                const TrLegacyCard(
                  child: Text(
                    'TrLegacyCard (@Deprecated) â€” preservado durante a transiÃ§Ã£o.',
                  ),
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Tipos de Card',
            description: 'Construtores disponÃ­veis.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrCard',
                  description: 'Suporta image, title, subtitle, child e onTap via TrTappable.',
                ),
                VariantItem(
                  name: 'TrCard.raw',
                  description: 'Container mÃ­nimo apenas com child, estilo e onTap opcionais.',
                ),
                VariantItem(
                  name: 'TrLegacyCard',
                  description: 'ImplementaÃ§Ã£o legada anotada com @Deprecated.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
