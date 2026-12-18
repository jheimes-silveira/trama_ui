import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Código da documentação de `TrCategoryItemChip`.
final class CategoryChipCode extends ComponentCodeTab<TrCategoryItemChip> {
  /// Cria uma [CategoryChipCode].
  const CategoryChipCode({super.key, required super.info});

  @override
  List<DocumentationCodeSnippet> get snippets => const [
    DocumentationCodeSnippet(
      title: 'Importação e uso básico',
      kind: DocumentationSnippetKind.basicUsage,
      code: '''
import 'package:trama_ui/trama_ui.dart';

TrCategoryItemChip(
  label: 'Ofertas',
  icon: TrIcons.localOffer,
  isSelected: true,
  onTap: () => selectCategory('ofertas'),
)''',
    ),
    DocumentationCodeSnippet(
      title: 'Situação real — Barra horizontal de categorias do catálogo',
      kind: DocumentationSnippetKind.realScenario,
      code: '''
SizedBox(
  height: 88,
  child: ListView.separated(
    scrollDirection: Axis.horizontal,
    padding: EdgeInsets.symmetric(horizontal: ds.spacing.md),
    itemCount: categories.length,
    separatorBuilder: (_, _) => SizedBox(width: ds.spacing.md),
    itemBuilder: (context, index) {
      final category = categories[index];
      return TrCategoryItemChip(
        label: category.label,
        icon: category.icon ?? TrIcons.apps,
        isSelected: selectedId == category.id,
        onTap: () => onSelectCategory(category.id),
      );
    },
  ),
)''',
    ),
  ];

  @override
  List<DocumentationConstructor> get constructors => const [
    DocumentationConstructor(
      isDefault: true,
      signature: 'TrCategoryItemChip({required label, required icon, isSelected, onTap})',
      whenToUse: 'Exibe um item circular de categoria com ícone, rótulo e estado selecionado.',
      requiredParameters: ['label', 'icon'],
      differencesFromDefault: 'Construtor padrão.',
    ),
  ];

  @override
  List<DocumentationParameter> get parameters => const [
    DocumentationParameter(
      name: 'label',
      type: 'String',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Texto exibido centralizado abaixo do círculo do ícone.',
    ),
    DocumentationParameter(
      name: 'icon',
      type: 'TrIconData',
      isRequired: true,
      acceptsNull: false,
      defaultValue: '—',
      description: 'Ícone do Design System renderizado em 24px no centro.',
    ),
    DocumentationParameter(
      name: 'isSelected',
      type: 'bool',
      isRequired: false,
      acceptsNull: false,
      defaultValue: 'false',
      description:
          'Define o destaque visual selecionado com cor primária, sombra e '
          'peso tipográfico w700.',
    ),
    DocumentationParameter(
      name: 'onTap',
      type: 'VoidCallback?',
      isRequired: false,
      acceptsNull: true,
      defaultValue: 'null',
      description: 'Callback disparado ao tocar no chip.',
    ),
  ];
}
