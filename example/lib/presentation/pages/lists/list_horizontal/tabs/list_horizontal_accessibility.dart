import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrListHorizontal`.
final class ListHorizontalAccessibility
    extends ComponentAccessibilityTab<TrListHorizontal> {
  /// Cria uma [ListHorizontalAccessibility].
  const ListHorizontalAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '1.3.1',
      title: 'Informações e Relações',
      description:
          'Estrutura cada seção com cabeçalho tipográfico (titleLarge) '
          'associado diretamente à sua faixa de rolagem horizontal.',
    ),
    DocumentationWcagRule(
      criterion: '2.4.4',
      title: 'Finalidade do Link (Em Contexto)',
      description:
          'O botão nativo TextButton ("Ver tudo") possui papel semântico de '
          'botão e foco por teclado herdados do Flutter.',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrListHorizontal>> get accessibilityDoAndDont => [
    DocumentationDoAndDont<TrListHorizontal>(
      type: DoAndDontType.do_,
      title: 'Forneça title descritivo sempre que usar onPressedShowAll',
      description:
          'O título dá contexto ao botão "Ver tudo" para usuários de leitor '
          'de tela que navegam por botões ou cabeçalhos.',
      example: DocumentationExample<TrListHorizontal>(
        title: 'Cabeçalho com contexto claro',
        description: 'Título explícito acompanhando o botão Ver tudo.',
        componentBuilder: (context) {
          final ds = TrTheme.of(context);
          return TrListHorizontal(
            title: 'Ofertas de Iluminação',
            onPressedShowAll: () {},
            size: CardSize.small,
            items: [
              TrCard(
                child: Text(
                  'Luminária LED',
                  style: ds.typography.labelLarge.copyWith(
                    color: ds.colors.onSurface,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
    DocumentationDoAndDont<TrListHorizontal>(
      type: DoAndDontType.do_,
      title: 'Garanta rótulos semânticos nos cards clicáveis de items',
      description:
          'Cada card interativo deve anunciar nome, preço ou destino ao '
          'receber foco do TalkBack ou VoiceOver.',
      code: '''
Semantics(
  button: true,
  label: 'Abrir produto Cadeira Trama, R\$ 649,00',
  child: ProductCard(product: product),
)''',
    ),
    DocumentationDoAndDont<TrListHorizontal>(
      type: DoAndDontType.dont_,
      title: 'Não deixe o texto do item estourar em fontes ampliadas',
      description:
          'Como os slots têm altura fixa (ex.: 96px em small), defina '
          'maxLines e TextOverflow.ellipsis nos textos internos.',
      code: '''
// Sempre limite linhas dentro de slots de altura fixa:
Text(title, maxLines: 2, overflow: TextOverflow.ellipsis)''',
    ),
    DocumentationDoAndDont<TrListHorizontal>(
      type: DoAndDontType.dont_,
      title: 'Não use onPressedShowAll sem title na seção',
      description:
          'Um botão "Ver tudo" isolado sem título impede o usuário de saber '
          'qual coleção será aberta.',
      code: '''
// Evite omitir title quando onPressedShowAll está definido:
TrListHorizontal(onPressedShowAll: openAll, items: items)''',
    ),
  ];
}
