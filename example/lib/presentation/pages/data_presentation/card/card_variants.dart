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
      title: 'TrCard — Variantes',
      description:
          'Modos estruturados (title/subtitle/image), TrCard.raw e compatibilidade com TrLegacyCard.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Composições Suportadas',
            description: 'Adapta-se desde cartões simples até mídia + cabeçalho.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const TrCard(
                  title: Text('Card Estruturado'),
                  subtitle: Text('Com título e subtítulo estilizados por TrCardStyle.'),
                  child: Text('Conteúdo principal com espaçamento automático.'),
                ),
                SizedBox(height: ds.spacing.md),
                const TrCard.raw(
                  child: Text('TrCard.raw — corpo livre sem cabeçalho estruturado.'),
                ),
                SizedBox(height: ds.spacing.md),
                // ignore: deprecated_member_use_from_same_package, deprecated_member_use
                const TrLegacyCard(
                  child: Text(
                    'TrLegacyCard (@Deprecated) — preservado durante a transição.',
                  ),
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Tipos de Card',
            description: 'Construtores disponíveis.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrCard',
                  description: 'Suporta image, title, subtitle, child e onTap via TrTappable.',
                ),
                VariantItem(
                  name: 'TrCard.raw',
                  description: 'Container mínimo apenas com child, estilo e onTap opcionais.',
                ),
                VariantItem(
                  name: 'TrLegacyCard',
                  description: 'Implementação legada anotada com @Deprecated.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
