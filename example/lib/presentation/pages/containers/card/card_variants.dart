import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrCard].
class CardVariantsPage extends StatelessWidget {
  /// Creates a [CardVariantsPage].
  const CardVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCard — Variantes',
      description: 'Construtores padrão e raw, interatividade via TrTappable, controle de elevação, mídia de cabeçalho e customização com TrCardStyle.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Construtores: TrCard vs TrCard.raw',
            description: 'Use o construtor padrão para layouts estruturados com title/subtitle/image ou TrCard.raw para controle total do child.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TrCard(
                  title: const Text('TrCard (Estruturado)'),
                  subtitle: const Text(
                    'Aplica titleTextStyle, subtitleTextStyle, titleSpacing e contentSpacing automaticamente.',
                  ),
                  child: Text(
                    'Corpo principal do card com espaçamento consistente herdado do tema.',
                    style: ds.typography.bodyMedium,
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard.raw(
                  child: Row(
                    children: <Widget>[
                      TrIcon(TrIcons.squaresFour, color: ds.colors.primary),
                      SizedBox(width: ds.spacing.sm),
                      Expanded(
                        child: Text(
                          'TrCard.raw envolve diretamente o child sem cabeçalho pré-definido.',
                          style: ds.typography.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Elevação: Padrão vs Flat (elevation: 0)',
            description: 'Por padrão o card aplica theme.shadows.sm. Passar elevation: 0 remove as sombras mantendo a borda.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const TrCard(
                  title: Text('Elevação padrão'),
                  subtitle: Text(
                    'Exibe sombra sutil definida em TrCardStyle.shadows.',
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                const TrCard(
                  elevation: 0,
                  title: Text('Elevação 0 (Flat)'),
                  subtitle: Text(
                    'Suprime sombras; ideal para superfícies densas ou aninhadas.',
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Card Interativo (onTap) e Mídia (image)',
            description: 'Fornecer onTap envolve a superfície com TrTappable (hover, press, foco por teclado). O slot image ocupa toda a largura superior sem padding.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TrCard(
                  onTap: () {},
                  semanticsLabel: 'Abrir detalhes do relatório mensal',
                  title: const Text('Card Interativo'),
                  subtitle: const Text(
                    'Clique ou navegue com Tab + Enter/Espaço.',
                  ),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          'Ver relatório completo',
                          style: ds.typography.labelLarge.copyWith(
                            color: ds.colors.primary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      TrIcon(
                        TrIcons.arrowRight,
                        size: 18,
                        color: ds.colors.primary,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  image: Container(
                    height: 96,
                    color: ds.colors.primaryContainer,
                    alignment: Alignment.center,
                    child: TrIcon(
                      TrIcons.image,
                      size: 32,
                      color: ds.colors.onPrimaryContainer,
                    ),
                  ),
                  title: const Text('Card com Mídia'),
                  subtitle: const Text(
                    'A imagem é recortada automaticamente pelo borderRadius do card.',
                  ),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Estilos Customizados (TrCardStyle)',
            description: 'Personalize cores, borda, raio, padding e tipografia via TrCardStyle.inherit(theme).copyWith(...).',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                TrCard(
                  style: TrCardStyle.inherit(
                    ds,
                  ).copyWith(borderColor: ds.colors.primary, borderWidth: 1.5),
                  title: const Text('Destaque Primário'),
                  subtitle: const Text(
                    'Borda primária de 1.5px para plano recomendado.',
                  ),
                ),
                SizedBox(height: ds.spacing.md),
                TrCard(
                  elevation: 0,
                  style: TrCardStyle.inherit(ds).copyWith(
                    backgroundColor: ds.colors.surfaceVariant,
                    borderRadius: ds.borderRadius.lg,
                    padding: EdgeInsets.all(ds.spacing.sm),
                  ),
                  title: const Text('Superfície Tonal Compacta'),
                  subtitle: const Text(
                    'Fundo surfaceVariant, borda arredondada lg e padding sm.',
                  ),
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description:
                'Construtores e modos de apresentação disponíveis em TrCard.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrCard(...)',
                  description: 'Construtor estruturado com slots opcionais image, title, subtitle e child.',
                ),
                VariantItem(
                  name: 'TrCard.raw(child: ...)',
                  description: 'Construtor não estruturado que envolve apenas child com superfície, borda e padding.',
                ),
                VariantItem(
                  name: 'Interativo (onTap != null)',
                  description: 'Habilita estados de hover, press e foco por teclado via TrTappable.',
                ),
                VariantItem(
                  name: 'Flat (elevation: 0)',
                  description: 'Suprime boxShadow mantendo cor de fundo e borda do estilo.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Estados de Interação',
            description: 'Estados visuais aplicados quando onTap é fornecido.',
            child: StateList(
              states: <StateItem>[
                StateItem(
                  name: 'Default',
                  description: 'Superfície com backgroundColor, borderColor e shadows do estilo.',
                ),
                StateItem(
                  name: 'Hover',
                  description: 'Mistura overlayColor de hover sobre backgroundColor via Color.alphaBlend.',
                ),
                StateItem(
                  name: 'Pressed',
                  description: 'Aplica overlayColor de pressionado durante o toque ou clique.',
                ),
                StateItem(
                  name: 'Focused',
                  description: 'Exibe anel de foco acessível gerenciado por TrTappable ao navegar por teclado.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
