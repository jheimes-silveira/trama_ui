import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

const _variantCities = <String>[
  'Belo Horizonte',
  'Curitiba',
  'Florianópolis',
  'Porto Alegre',
  'Rio de Janeiro',
  'São Paulo',
];

/// Aba Variantes da documentação de `TrAutocomplete`.
final class AutocompleteVariants extends ComponentVariantsTab<TrAutocomplete> {
  /// Cria uma [AutocompleteVariants].
  const AutocompleteVariants({super.key, required super.info});

  @override
  List<DocumentationVariant<TrAutocomplete>> get variants => [
    DocumentationVariant<TrAutocomplete>(
      name: 'Padrão (filtro por prefixo)',
      description:
          'Filtra sugestões que começam com o termo digitado, sem diferenciar '
          'maiúsculas e minúsculas.',
      example: DocumentationExample<TrAutocomplete>(
        title: 'Autocomplete padrão',
        description: 'Abre o popover ao digitar.',
        componentBuilder: (context) => const TrAutocomplete(
          options: _variantCities,
          label: Text('Cidade'),
          hint: 'Digite o início do nome',
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationVariant<TrAutocomplete>(
      name: 'Com abertura no foco e botão limpar',
      description:
          'Combina openOnFocus: true e clearable: true para descoberta rápida '
          'e limpeza com um clique.',
      example: DocumentationExample<TrAutocomplete>(
        title: 'Abertura no foco + clearable',
        description: 'Ideal para filtros de listagens e formulários rápidos.',
        componentBuilder: (context) => const TrAutocomplete(
          options: _variantCities,
          label: Text('Cidade'),
          hint: 'Clique para ver todas as opções',
          openOnFocus: true,
          clearable: true,
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationVariant<TrAutocomplete>(
      name: 'Com filtro customizado (substring)',
      description:
          'Sobrescreve filter para corresponder a qualquer trecho do texto, '
          'não apenas ao prefixo.',
      example: DocumentationExample<TrAutocomplete>(
        title: 'Filtro por trecho',
        description: 'Buscar "Paulo" encontra "São Paulo".',
        componentBuilder: (context) => TrAutocomplete(
          options: _variantCities,
          label: const Text('Cidade (busca ampla)'),
          hint: 'Ex.: Paulo, Alegre',
          filter: (query, options) {
            final q = query.trim().toLowerCase();
            if (q.isEmpty) return options;
            return options
                .where((o) => o.toLowerCase().contains(q))
                .toList(growable: false);
          },
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationVariant<TrAutocomplete>(
      name: 'Estado de erro e desabilitado',
      description:
          'Comunica falha de validação via error ou bloqueio de edição via '
          'enabled: false.',
      example: DocumentationExample<TrAutocomplete>(
        title: 'Autocomplete com erro',
        description: 'Exibe mensagem de validação abaixo do campo.',
        componentBuilder: (context) => const TrAutocomplete(
          options: _variantCities,
          label: Text('Cidade'),
          hint: 'Selecione uma cidade',
          error: Text('Informe uma cidade válida para calcular o frete.'),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
  ];

  @override
  List<StateItem> get states => const [
    StateItem(
      name: 'Repouso',
      description: 'Campo fechado exibindo label e hint padrão do TrTextField.',
    ),
    StateItem(
      name: 'Focado / Popover aberto',
      description: 'Exibe o TrPopover ancorado com sugestões filtradas e destaque de foco.',
    ),
    StateItem(
      name: 'Item destacado por teclado',
      description:
          'Setas Cima/Baixo aplicam highlightedOptionBackgroundColor e '
          'highlightedOptionTextStyle.',
    ),
    StateItem(
      name: 'Erro / Desabilitado',
      description:
          'Aplica tokens de erro via TrLabel ou desativa interação quando '
          'enabled é false.',
    ),
  ];
}
