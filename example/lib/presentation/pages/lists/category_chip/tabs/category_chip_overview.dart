import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrCategoryItemChip`.
final class CategoryChipOverview
    extends ComponentOverviewTab<TrCategoryItemChip> {
  /// Cria uma [CategoryChipOverview].
  const CategoryChipOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _CategoryChipPlayground();

  @override
  List<DocumentationDoAndDont<TrCategoryItemChip>> get usageDoAndDont => [
    DocumentationDoAndDont<TrCategoryItemChip>(
      type: DoAndDontType.do_,
      title: 'Use rótulos curtos de 1 a 2 palavras abaixo do círculo',
      description:
          'O chip tem largura centrada no ícone de 56px; rótulos concisos '
          'evitam quebras irregulares em faixas horizontais de categorias.',
      example: DocumentationExample<TrCategoryItemChip>(
        title: 'Rótulo objetivo',
        description: 'Categoria identificável de relance.',
        componentBuilder: (context) => TrCategoryItemChip(
          label: 'Ofertas',
          icon: TrIcons.star,
          isSelected: true,
          onTap: () {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrCategoryItemChip>(
      type: DoAndDontType.do_,
      title: 'Use em barras horizontais para filtrar catálogos ou vitrines',
      description:
          'Combine vários TrCategoryItemChip com espaçamento uniforme '
          '(ds.spacing.md) para navegação rápida entre departamentos.',
      code: '''
SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: Row(
    children: [
      TrCategoryItemChip(
        label: 'Todos',
        icon: TrIcons.apps,
        isSelected: selectedId == 'all',
        onTap: () => select('all'),
      ),
      SizedBox(width: ds.spacing.md),
      TrCategoryItemChip(
        label: 'Casa',
        icon: TrIcons.home,
        isSelected: selectedId == 'home',
        onTap: () => select('home'),
      ),
    ],
  ),
)''',
    ),
    DocumentationDoAndDont<TrCategoryItemChip>(
      type: DoAndDontType.do_,
      title: 'Escolha ícones imediatamente reconhecíveis para cada categoria',
      description:
          'O ícone é o ponto focal dentro do círculo de 56x56px; ícones '
          'distintos aceleram a varredura visual da lista.',
      example: DocumentationExample<TrCategoryItemChip>(
        title: 'Ícone semântico',
        description: 'Estado padrão com ícone bem definido.',
        componentBuilder: (context) => TrCategoryItemChip(
          label: 'Entrega',
          icon: TrIcons.home,
          onTap: () {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrCategoryItemChip>(
      type: DoAndDontType.dont_,
      title: 'Não use rótulos longos ou frases inteiras no label',
      description:
          'Textos extensos alargam demais o item e quebram o ritmo visual '
          'entre os círculos vizinhos.',
      code: '''
// Evite rótulos longos:
TrCategoryItemChip(
  label: 'Produtos com desconto acima de 50%',
  icon: TrIcons.localOffer,
)''',
    ),
    DocumentationDoAndDont<TrCategoryItemChip>(
      type: DoAndDontType.dont_,
      title: 'Não use TrCategoryItemChip para ações destrutivas ou formulários',
      description:
          'O componente representa seleção de categoria/filtro visual. Para '
          'ações de comando, utilize TrButton.',
      code: '''
// Incorreto para ação destrutiva:
TrCategoryItemChip(label: 'Excluir', icon: TrIcons.delete)''',
    ),
    DocumentationDoAndDont<TrCategoryItemChip>(
      type: DoAndDontType.dont_,
      title: 'Não selecione múltiplos chips quando o filtro for exclusivo',
      description:
          'Mantenha apenas um item com isSelected: true quando a tela exibe '
          'uma categoria por vez.',
      code: '''
// Garanta estado único no filtro exclusivo:
isSelected: currentCategory == category.id''',
    ),
  ];

  @override
  List<DocumentationExample<TrCategoryItemChip>> get realExamples => [
    DocumentationExample<TrCategoryItemChip>(
      title: 'Filtro de departamento — Categoria ativa',
      description: 'Item selecionado destacado com cor primária e sombra.',
      componentBuilder: (context) => TrCategoryItemChip(
        label: 'Destaques',
        icon: TrIcons.star,
        isSelected: true,
        onTap: () {},
      ),
    ),
    DocumentationExample<TrCategoryItemChip>(
      title: 'Departamento secundário — Não selecionado',
      description: 'Superfície neutra com borda sutil aguardando toque.',
      componentBuilder: (context) => TrCategoryItemChip(
        label: 'Moda',
        icon: TrIcons.categories,
        onTap: () {},
      ),
    ),
    DocumentationExample<TrCategoryItemChip>(
      title: 'Atalho de seção — Favoritos do cliente',
      description: 'Uso em faixa de acesso rápido no topo do catálogo.',
      componentBuilder: (context) => TrCategoryItemChip(
        label: 'Favoritos',
        icon: TrIcons.favorite,
        onTap: () {},
      ),
    ),
  ];
}

class _CategoryChipPlayground extends StatefulWidget {
  const _CategoryChipPlayground();

  @override
  State<_CategoryChipPlayground> createState() =>
      _CategoryChipPlaygroundState();
}

class _CategoryChipPlaygroundState extends State<_CategoryChipPlayground> {
  int _selectedIndex = 0;

  static const _categories = <(String, TrIconData)>[
    ('Todos', TrIcons.categories),
    ('Ofertas', TrIcons.star),
    ('Casa', TrIcons.home),
    ('Favoritos', TrIcons.favorite),
    ('Estilo', TrIcons.palette),
  ];

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Wrap(
      spacing: ds.spacing.md,
      runSpacing: ds.spacing.md,
      children: [
        for (var i = 0; i < _categories.length; i++)
          TrCategoryItemChip(
            label: _categories[i].$1,
            icon: _categories[i].$2,
            isSelected: _selectedIndex == i,
            onTap: () => setState(() => _selectedIndex = i),
          ),
      ],
    );
  }
}
