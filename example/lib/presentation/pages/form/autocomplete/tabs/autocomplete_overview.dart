import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

const _cities = <String>[
  'Belo Horizonte',
  'Brasília',
  'Curitiba',
  'Florianópolis',
  'Fortaleza',
  'Porto Alegre',
  'Recife',
  'Rio de Janeiro',
  'Salvador',
  'São Paulo',
];

const _countries = <String>[
  'Argentina',
  'Brasil',
  'Canadá',
  'Chile',
  'Estados Unidos',
  'Portugal',
  'Uruguai',
];

const _departments = <String>[
  'Engenharia',
  'Financeiro',
  'Marketing',
  'Operações',
  'Produto',
  'Recursos Humanos',
  'Suporte ao Cliente',
];

/// Aba Visão Geral da documentação de `TrAutocomplete`.
final class AutocompleteOverview extends ComponentOverviewTab<TrAutocomplete> {
  /// Cria uma [AutocompleteOverview].
  const AutocompleteOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _AutocompletePlayground();

  @override
  List<DocumentationDoAndDont<TrAutocomplete>> get usageDoAndDont => [
    DocumentationDoAndDont<TrAutocomplete>(
      type: DoAndDontType.do_,
      title: 'Use clearable em campos de busca e filtros recorrentes',
      description:
          'Permite limpar rapidamente o termo digitado sem precisar selecionar '
          'e apagar manualmente todo o texto.',
      example: DocumentationExample<TrAutocomplete>(
        title: 'Busca de cidade com botão limpar',
        description: 'Exibe ação de limpeza assim que há texto no campo.',
        componentBuilder: (context) => const TrAutocomplete(
          options: _cities,
          label: Text('Cidade'),
          hint: 'Digite o nome da cidade',
          clearable: true,
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationDoAndDont<TrAutocomplete>(
      type: DoAndDontType.do_,
      title: 'Ative openOnFocus quando a lista for curta e explorável',
      description:
          'Para listas pequenas (até ~15 itens), abrir as sugestões ao focar '
          'ajuda o usuário a descobrir as opções disponíveis.',
      example: DocumentationExample<TrAutocomplete>(
        title: 'Departamento com abertura no foco',
        description: 'Mostra imediatamente os departamentos ao focar.',
        componentBuilder: (context) => const TrAutocomplete(
          options: _departments,
          label: Text('Departamento'),
          hint: 'Selecione ou digite',
          openOnFocus: true,
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 320, child: component),
      ),
    ),
    DocumentationDoAndDont<TrAutocomplete>(
      type: DoAndDontType.do_,
      title:
          'Forneça emptyText contextual quando nenhuma sugestão corresponder',
      description:
          'Mensagens específicas orientam o usuário sobre o que fazer quando '
          'a busca não encontra resultados.',
      code: '''
TrAutocomplete(
  options: cidades,
  hint: 'Digite a cidade',
  emptyText: 'Nenhuma cidade encontrada com esse termo',
)''',
    ),
    DocumentationDoAndDont<TrAutocomplete>(
      type: DoAndDontType.dont_,
      title: 'Não use TrAutocomplete para escolhas fixas com 2 ou 3 opções',
      description:
          'Para poucas opções fixas sem digitação livre, prefira TrRadio, '
          'TrSelect ou TrSelectGroup.',
      code: '''
// Evite para opções binárias ou triviais:
TrAutocomplete(options: const ['Sim', 'Não'])''',
    ),
    DocumentationDoAndDont<TrAutocomplete>(
      type: DoAndDontType.dont_,
      title:
          'Não esqueça de chamar dispose em controller ou focusNode externos',
      description:
          'Quando criados fora do componente, controller e focusNode são de '
          'responsabilidade do chamador.',
      code: '''
@override
void dispose() {
  _autocompleteController.dispose();
  _focusNode.dispose();
  super.dispose();
}''',
    ),
    DocumentationDoAndDont<TrAutocomplete>(
      type: DoAndDontType.dont_,
      title: 'Não omita label ou hint em formulários com múltiplos campos',
      description:
          'Sem rótulo ou placeholder, o usuário não identifica qual conjunto '
          'de dados será sugerido ao digitar.',
      code: '''
// Evite campo sem contexto visual:
const TrAutocomplete(options: _cities)''',
    ),
  ];

  @override
  List<DocumentationExample<TrAutocomplete>> get realExamples => [
    DocumentationExample<TrAutocomplete>(
      title: 'Cadastro de Endereço — Cidade de Entrega',
      description: 'Sugestão de cidades brasileiras com filtro por prefixo e botão limpar.',
      componentBuilder: (context) => const TrAutocomplete(
        options: _cities,
        label: Text('Cidade de entrega'),
        description: Text('Digite as iniciais para filtrar as capitais.'),
        hint: 'Ex.: São Paulo',
        clearable: true,
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 340, child: component),
    ),
    DocumentationExample<TrAutocomplete>(
      title: 'Alocação Interna — Filtro por Departamento',
      description:
          'Abertura imediata ao focar com filtro por substring (contains).',
      componentBuilder: (context) => TrAutocomplete(
        options: _departments,
        label: const Text('Departamento responsável'),
        hint: 'Escolha ou pesquise',
        openOnFocus: true,
        filter: (query, options) {
          final q = query.trim().toLowerCase();
          if (q.isEmpty) return options;
          return options
              .where((item) => item.toLowerCase().contains(q))
              .toList(growable: false);
        },
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 340, child: component),
    ),
    DocumentationExample<TrAutocomplete>(
      title: 'Checkout Internacional — País de Faturamento',
      description: 'Validação inline exibindo estado de erro quando nenhum país válido é escolhido.',
      componentBuilder: (context) => const TrAutocomplete(
        options: _countries,
        label: Text('País de faturamento'),
        hint: 'Digite o país',
        error: Text('Selecione um país atendido para continuar.'),
        clearable: true,
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 340, child: component),
    ),
  ];
}

class _AutocompletePlayground extends StatefulWidget {
  const _AutocompletePlayground();

  @override
  State<_AutocompletePlayground> createState() =>
      _AutocompletePlaygroundState();
}

class _AutocompletePlaygroundState extends State<_AutocompletePlayground> {
  bool _openOnFocus = true;
  bool _clearable = true;
  bool _enabled = true;
  String? _selected;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: [
            FilterChip(
              label: const Text('openOnFocus'),
              selected: _openOnFocus,
              onSelected: (v) => setState(() => _openOnFocus = v),
            ),
            FilterChip(
              label: const Text('clearable'),
              selected: _clearable,
              onSelected: (v) => setState(() => _clearable = v),
            ),
            FilterChip(
              label: const Text('enabled'),
              selected: _enabled,
              onSelected: (v) => setState(() => _enabled = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        SizedBox(
          width: 340,
          child: TrAutocomplete(
            options: _cities,
            label: const Text('Cidade'),
            hint: 'Digite para filtrar sugestões',
            openOnFocus: _openOnFocus,
            clearable: _clearable,
            enabled: _enabled,
            onSelected: (value) => setState(() => _selected = value),
          ),
        ),
        if (_selected != null) ...[
          SizedBox(height: ds.spacing.sm),
          Text(
            'Selecionado: $_selected',
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}
