import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants and fallback states showcase for [TrAvatar].
class AvatarVariantsPage extends StatelessWidget {
  /// Creates an [AvatarVariantsPage].
  const AvatarVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrAvatar â€” Variantes',
      description:
          'Exemplos de tamanhos, iniciais, Ã­cones customizados via TrAvatar.raw e placeholder automÃ¡tico.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'ComposiÃ§Ã£o de ConteÃºdo',
            description:
                'Suporta iniciais, widgets arbitrÃ¡rios via TrAvatar.raw e placeholder sem crash quando vazio.',
            child: TrCard(
              child: Wrap(
                spacing: ds.spacing.md,
                runSpacing: ds.spacing.md,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  const TrAvatar(fallback: Text('JD')),
                  const TrAvatar(size: 48, fallback: Text('AB')),
                  TrAvatar.raw(
                    size: 48,
                    child: TrIcon(TrIcons.storefront, size: 22),
                  ),
                  const TrAvatar(size: 48),
                  TrAvatar(
                    size: 48,
                    style: TrAvatarStyle.inherit(ds).copyWith(
                      backgroundColor: ds.colors.primaryContainer,
                      foregroundColor: ds.colors.onPrimaryContainer,
                      borderRadius: ds.borderRadius.md,
                    ),
                    fallback: const Text('TR'),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Modos de Fallback',
            description: 'Hierarquia determinÃ­stica de renderizaÃ§Ã£o.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'ImageProvider vÃ¡lido',
                  description: 'Exibe imagem recortada com BoxFit.cover.',
                ),
                VariantItem(
                  name: 'Fallback widget',
                  description: 'Renderizado se image == null, durante carregamento ou em erro de decode.',
                ),
                VariantItem(
                  name: 'Placeholder seguro',
                  description: 'Ãcone TrIcons.user centralizado quando image e fallback sÃ£o null.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
