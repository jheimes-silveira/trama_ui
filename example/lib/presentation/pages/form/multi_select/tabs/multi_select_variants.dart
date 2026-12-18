import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

const _variantTags = <TrSelectOption<String>>[
  TrSelectOption<String>(value: 'backend', label: 'Backend'),
  TrSelectOption<String>(value: 'frontend', label: 'Frontend'),
  TrSelectOption<String>(value: 'mobile', label: 'Mobile'),
  TrSelectOption<String>(value: 'design', label: 'Design System'),
];

/// Aba Variantes da documentação de `TrMultiSelect`.
final class MultiSelectVariants
    extends ComponentVariantsTab<TrMultiSelect<String>> {
  /// Cria uma [MultiSelectVariants].
  const MultiSelectVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrMultiSelect<String>>> get variants => [
    DocumentationVariant<TrMultiSelect<String>>(
      name: 'Padrão (TrMultiSelect)',
      description: 'Lista simples de opções com chips removíveis no gatilho.',
      example: DocumentationExample<TrMultiSelect<String>>(
        title: 'Multi-select padrão',
        description: 'Exibe chips para cada valor selecionado.',
        componentBuilder: (context) => const TrMultiSelect<String>(
          options: _variantTags,
          initialValue: {'mobile'},
          label: Text('Áreas'),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 340, child: component),
      ),
    ),
    DocumentationVariant<TrMultiSelect<String>>(
      name: 'Pesquisável (TrMultiSelect.search)',
      description:
          'Ativa campo de busca no topo do popover para filtrar opções.',
      example: DocumentationExample<TrMultiSelect<String>>(
        title: 'Multi-select com busca',
        description: 'Usa o construtor nomeado TrMultiSelect.search.',
        componentBuilder: (context) => const TrMultiSelect<String>.search(
          options: _variantTags,
          initialValue: {'backend', 'frontend'},
          label: Text('Competências'),
          clearable: true,
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 340, child: component),
      ),
    ),
    DocumentationVariant<TrMultiSelect<String>>(
      name: 'Com erro e desabilitado',
      description: 'Destaca falha de validação via error ou bloqueia interação com enabled: false.',
      example: DocumentationExample<TrMultiSelect<String>>(
        title: 'Multi-select com erro',
        description: 'Borda e mensagem de erro integradas via TrLabel.',
        componentBuilder: (context) => const TrMultiSelect<String>(
          options: _variantTags,
          label: Text('Categorias obrigatórias'),
          error: Text('Selecione ao menos uma categoria.'),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 340, child: component),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Vazio',
      description:
          'Exibe placeholder localizado quando nenhum item está selecionado.',
    ),
    StateItem(
      name: 'Com seleção',
      description: 'Renderiza chips removíveis e botão clearable opcional.',
    ),
    StateItem(
      name: 'Popover aberto',
      description:
          'Mostra opções marcáveis e campo de busca quando searchable é true.',
    ),
    StateItem(
      name: 'Erro / Desabilitado',
      description:
          'Aplica errorBorderColor ou cores desabilitadas sem interação.',
    ),
  ];
}
