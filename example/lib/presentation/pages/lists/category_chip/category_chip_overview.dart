import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

/// Overview and interactive playground for [TrCategoryItemChip].
class CategoryChipOverviewPage extends StatefulWidget {
  /// Creates a [CategoryChipOverviewPage].
  const CategoryChipOverviewPage({super.key});

  @override
  State<CategoryChipOverviewPage> createState() =>
      _CategoryChipOverviewPageState();
}

class _CategoryChipOverviewPageState extends State<CategoryChipOverviewPage> {
  String _selected = 'all';

  static const _categories = <({String id, String label, TrIconData icon})>[
    (id: 'all', label: 'Todos', icon: TrIcons.categories),
    (id: 'rural', label: 'Rural', icon: TrIcons.plant),
    (id: 'commercial', label: 'Comercial', icon: TrIcons.storefront),
    (id: 'industrial', label: 'Industrial', icon: TrIcons.factory),
    (id: 'services', label: 'Serviços', icon: TrIcons.briefcase),
  ];

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCategoryItemChip',
      description:
          'Chip de categoria circular e selecionável, com ícone e animação de '
          'destaque. Ideal para filtros de catálogo e navegação por segmento.',
      componentPath: 'lib/src/components/tr_category_chip.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Selecione uma categoria para ver o estado ativo.',
            child: TrCard(
              child: Wrap(
                spacing: ds.spacing.lg,
                runSpacing: ds.spacing.md,
                children: <Widget>[
                  for (final category in _categories)
                    TrCategoryItemChip(
                      label: category.label,
                      icon: category.icon,
                      isSelected: _selected == category.id,
                      onTap: () => setState(() => _selected = category.id),
                    ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para filtros de categoria claros e escaneáveis.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use em filtros de catálogo com poucas categorias',
                  description:
                      'Até cerca de 6 itens mantêm a barra escaneável; rótulos curtos facilitam a leitura sob o ícone.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Mantenha a seleção única quando o filtro for exclusivo',
                  description:
                      'Controle o estado selecionado no pai para refletir exatamente a categoria ativa.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use para seleção múltipla de tags densas',
                  description:
                      'Para muitas tags, prefira chips compactos ou um campo de seleção para não estourar a largura.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não oculte o rótulo em favor apenas do ícone',
                  description:
                      'Ícones ambíguos prejudicam a compreensão; mantenha sempre o texto da categoria.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description:
                'Filtro de categoria em uma barra de busca e em um catálogo.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                TrCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Filtrar por categoria',
                        style: ds.typography.titleMedium.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: ds.spacing.md),
                      Wrap(
                        spacing: ds.spacing.lg,
                        runSpacing: ds.spacing.md,
                        children: <Widget>[
                          for (final category in _categories)
                            TrCategoryItemChip(
                              label: category.label,
                              icon: category.icon,
                              isSelected: _selected == category.id,
                              onTap: () =>
                                  setState(() => _selected = category.id),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
