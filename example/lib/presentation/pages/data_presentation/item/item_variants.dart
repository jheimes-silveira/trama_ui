import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants and states showcase for [TrItem].
class ItemVariantsPage extends StatelessWidget {
  /// Creates an [ItemVariantsPage].
  const ItemVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrItem â€” Variantes',
      description: 'Estados visuais e combinaÃ§Ãµes de slots suportados.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Estados & Slots',
            description: 'PadrÃ£o, selecionado, desabilitado e estÃ¡tico.',
            child: TrCard(
              child: Column(
                children: <Widget>[
                  TrItem(
                    prefix: TrIcon(TrIcons.user),
                    title: const Text('Item PadrÃ£o Interativo'),
                    subtitle: const Text('Com subtÃ­tulo e detalhe Ã  direita'),
                    details: const Text('Ativo'),
                    suffix: TrIcon(TrIcons.chevronRight),
                    onPress: () {},
                  ),
                  SizedBox(height: ds.spacing.xs),
                  TrItem(
                    selected: true,
                    prefix: TrIcon(TrIcons.checkCircle),
                    title: const Text('Item Selecionado'),
                    details: const Text('Atual'),
                    onPress: () {},
                  ),
                  SizedBox(height: ds.spacing.xs),
                  TrItem(
                    enabled: false,
                    prefix: TrIcon(TrIcons.gear),
                    title: const Text('Item Desabilitado'),
                    subtitle: const Text('InteraÃ§Ã£o bloqueada'),
                    onPress: () {},
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Estados Resolvidos',
            description: 'PrecedÃªncia determinÃ­stica de estados.',
            child: StateList(
              states: <StateItem>[
                StateItem(
                  name: 'default',
                  description: 'Fundo transparente e texto onSurface.',
                ),
                StateItem(
                  name: 'hovered / pressed',
                  description: 'Fundo surfaceVariant / surfaceContainerHighest.',
                ),
                StateItem(
                  name: 'selected',
                  description: 'Fundo primaryContainer e conteÃºdo onPrimaryContainer.',
                ),
                StateItem(
                  name: 'disabled',
                  description: 'Texto/Ã­cones em TrColors.disabled com cliques ignorados.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
