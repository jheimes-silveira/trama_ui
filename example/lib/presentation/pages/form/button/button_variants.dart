import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Variants showcase for [TrButton].
///
/// Incorpora o conteúdo das antigas páginas de `buttons/` (variantes,
/// tamanhos e estados) em um único guia de variantes.
class ButtonVariantsPage extends StatelessWidget {
  /// Creates a [ButtonVariantsPage].
  const ButtonVariantsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrButton — Variantes',
      description:
          'Variantes semânticas, tamanhos, estados e combinações com ícone.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Variantes Semânticas',
            description:
                'primary, secondary, destructive, outline, ghost e text.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              children: <Widget>[
                for (final variant in TrButtonVariant.values)
                  TrButton(
                    label: variant.name,
                    variant: variant,
                    onPressed: () {},
                  ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Tamanhos (height)',
            description: 'Padrão 48px; use 36px para linhas e 56px para CTAs.',
            child: TrCard(
              child: Wrap(
                spacing: ds.spacing.lg,
                runSpacing: ds.spacing.md,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  TrButton(label: '36px', height: 36, onPressed: () {}),
                  TrButton(label: '48px (padrão)', onPressed: () {}),
                  TrButton(label: '56px', height: 56, onPressed: () {}),
                ],
              ),
            ),
          ),
          ComponentSection(
            title: 'Com Ícone e Somente Ícone',
            description: 'Prefix icon no botão com rótulo e TrButton.icon.',
            child: Wrap(
              spacing: ds.spacing.md,
              runSpacing: ds.spacing.md,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                TrButton(
                  label: 'Adicionar',
                  icon: TrIcon(
                    TrIcons.add,
                    size: 18,
                    color: ds.colors.onPrimary,
                  ),
                  onPressed: () {},
                ),
                TrButton.icon(
                  variant: TrButtonVariant.secondary,
                  semanticsLabel: 'Favoritar',
                  onPressed: () {},
                  child: const Icon(Icons.favorite),
                ),
                TrButton.icon(
                  variant: TrButtonVariant.outline,
                  semanticsLabel: 'Compartilhar',
                  onPressed: () {},
                  child: const Icon(Icons.share),
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Estados',
            description: 'Normal, carregando (isLoading) e desabilitado.',
            child: TrCard(
              child: Wrap(
                spacing: ds.spacing.md,
                runSpacing: ds.spacing.md,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  TrButton(label: 'Normal', onPressed: () {}),
                  TrButton(
                    label: 'Salvando...',
                    isLoading: true,
                    onPressed: () {},
                  ),
                  const TrButton(label: 'Desabilitado', onPressed: null),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Catálogo de Variantes',
            description: 'Enum TrButtonVariant e construtores disponíveis.',
            child: VariantList(
              variants: <VariantItem>[
                VariantItem(
                  name: 'TrButtonVariant.primary',
                  description: 'Ação principal — um destaque por tela.',
                ),
                VariantItem(
                  name: 'TrButtonVariant.secondary',
                  description: 'Ações de mesma importância.',
                ),
                VariantItem(
                  name: 'TrButtonVariant.destructive',
                  description: 'Ações destrutivas (excluir, remover).',
                ),
                VariantItem(
                  name: 'TrButtonVariant.outline',
                  description: 'Ações alternativas com contorno.',
                ),
                VariantItem(
                  name: 'TrButtonVariant.ghost',
                  description: 'Ações discretas sem fundo.',
                ),
                VariantItem(
                  name: 'TrButtonVariant.text',
                  description: 'Ações terciárias e links inline.',
                ),
                VariantItem(
                  name: 'TrButton.icon()',
                  description:
                      'Botão apenas com ícone (requer semanticsLabel).',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Onde usar e onde não usar',
            description: 'Diretrizes de aplicação por variante.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Reserve primary para a ação principal',
                  description: 'Use uma única ação primary por tela para não competir por atenção.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use isLoading em ações demoradas',
                  description: 'Troque para isLoading imediatamente após o clique para evitar clique duplo.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não aninhe botões com o mesmo peso',
                  description: 'Evite múltiplos botões primary competindo pela mesma hierarquia visual.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
