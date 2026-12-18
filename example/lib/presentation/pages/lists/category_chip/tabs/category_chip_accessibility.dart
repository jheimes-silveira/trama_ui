import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Acessibilidade da documentação de `TrCategoryItemChip`.
final class CategoryChipAccessibility
    extends ComponentAccessibilityTab<TrCategoryItemChip> {
  /// Cria uma [CategoryChipAccessibility].
  const CategoryChipAccessibility({super.key, required super.info});

  @override
  List<DocumentationWcagRule> get wcagRules => const [
    DocumentationWcagRule(
      criterion: '2.5.5',
      title: 'Tamanho do Alvo',
      description:
          'O círculo de 56x56px somado ao rótulo inferior ultrapassa o '
          'mínimo recomendado de 48x48dp para interação por toque.',
    ),
    DocumentationWcagRule(
      criterion: '1.4.3',
      title: 'Contraste (Mínimo)',
      description:
          'Combina tokens semânticos do TrTheme (primary/onPrimary no estado '
          'selecionado e surface/onSurfaceVariant no padrão).',
    ),
  ];

  @override
  List<DocumentationDoAndDont<TrCategoryItemChip>> get accessibilityDoAndDont =>
      [
        DocumentationDoAndDont<TrCategoryItemChip>(
          type: DoAndDontType.do_,
          title: 'Envolva com Semantics(button: true, selected: isSelected)',
          description:
              'Como o componente usa GestureDetector internamente, expor '
              'selected e button garante que leitores de tela anunciem o '
              'estado ativo da categoria.',
          code: '''
Semantics(
  button: true,
  selected: isSelected,
  label: 'Categoria \$label',
  child: TrCategoryItemChip(
    label: label,
    icon: icon,
    isSelected: isSelected,
    onTap: onTap,
  ),
)''',
        ),
        DocumentationDoAndDont<TrCategoryItemChip>(
          type: DoAndDontType.do_,
          title: 'Mantenha rótulos claros que descrevam o destino do filtro',
          description:
              'Evite abreviações ambíguas para que usuários de leitor de tela '
              'compreendam a categoria sem depender apenas do ícone.',
          example: DocumentationExample<TrCategoryItemChip>(
            title: 'Rótulo descritivo',
            description: 'Texto legível acompanhando o ícone.',
            componentBuilder: (context) => TrCategoryItemChip(
              label: 'Favoritos',
              icon: TrIcons.favorite,
              isSelected: true,
              onTap: () {},
            ),
          ),
        ),
        DocumentationDoAndDont<TrCategoryItemChip>(
          type: DoAndDontType.dont_,
          title: 'Não passe string vazia em label para exibir só o ícone',
          description:
              'Sem rótulo textual, usuários perdem a pista verbal e o '
              'alinhamento vertical fica inconsistente.',
          code: '''
// Evite label vazio:
TrCategoryItemChip(label: '', icon: TrIcons.star)''',
        ),
        DocumentationDoAndDont<TrCategoryItemChip>(
          type: DoAndDontType.dont_,
          title: 'Não omita onTap em chips que parecem interativos',
          description:
              'Um chip visualmente destacável sem resposta ao toque gera '
              'frustração e confusão na navegação assistiva.',
          code: '''
// Sempre conecte onTap ao estado de seleção da tela.''',
        ),
      ];
}
