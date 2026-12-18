import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

const _tagOptions = <TrSelectOption<String>>[
  TrSelectOption<String>(value: 'backend', label: 'Backend'),
  TrSelectOption<String>(value: 'frontend', label: 'Frontend'),
  TrSelectOption<String>(value: 'mobile', label: 'Mobile'),
  TrSelectOption<String>(value: 'design', label: 'Design System'),
  TrSelectOption<String>(value: 'devops', label: 'DevOps'),
  TrSelectOption<String>(value: 'qa', label: 'QA & Testes'),
];

const _permissionSections = <TrSelectSection<String>>[
  TrSelectSection<String>(
    label: 'Faturamento',
    options: [
      TrSelectOption<String>(
        value: 'billing.read',
        label: 'Visualizar faturas',
      ),
      TrSelectOption<String>(value: 'billing.pay', label: 'Aprovar pagamentos'),
    ],
  ),
  TrSelectSection<String>(
    label: 'Equipe',
    options: [
      TrSelectOption<String>(value: 'team.invite', label: 'Convidar membros'),
      TrSelectOption<String>(value: 'team.remove', label: 'Remover membros'),
    ],
  ),
];

/// Aba Visão Geral da documentação de `TrMultiSelect`.
final class MultiSelectOverview
    extends ComponentOverviewTab<TrMultiSelect<String>> {
  /// Cria uma [MultiSelectOverview].
  const MultiSelectOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _MultiSelectPlayground();

  @override
  List<DocumentationDoAndDont<TrMultiSelect<String>>> get usageDoAndDont => [
    DocumentationDoAndDont<TrMultiSelect<String>>(
      type: DoAndDontType.do_,
      title: 'Use TrMultiSelect.search quando a lista tiver muitas opções',
      description:
          'Acima de 8 itens, a busca integrada reduz drasticamente o tempo '
          'para encontrar e marcar tags ou permissões.',
      example: DocumentationExample<TrMultiSelect<String>>(
        title: 'Seleção múltipla pesquisável',
        description: 'Filtra opções em tempo real dentro do popover.',
        componentBuilder: (context) => const TrMultiSelect<String>.search(
          options: _tagOptions,
          initialValue: {'mobile', 'design'},
          label: Text('Especialidades'),
          clearable: true,
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 340, child: component),
      ),
    ),
    DocumentationDoAndDont<TrMultiSelect<String>>(
      type: DoAndDontType.do_,
      title: 'Agrupe opções extensas com sections (TrSelectSection)',
      description:
          'Cabeçalhos de seção organizam permissões, categorias ou módulos '
          'em blocos fáceis de escanear.',
      example: DocumentationExample<TrMultiSelect<String>>(
        title: 'Permissões agrupadas por módulo',
        description: 'Separa Faturamento e Equipe dentro do popover.',
        componentBuilder: (context) => const TrMultiSelect<String>(
          sections: _permissionSections,
          initialValue: {'billing.read'},
          label: Text('Permissões do papel'),
        ),
        contextBuilder: (context, component) =>
            SizedBox(width: 340, child: component),
      ),
    ),
    DocumentationDoAndDont<TrMultiSelect<String>>(
      type: DoAndDontType.do_,
      title: 'Use min e max para aplicar regras de negócio na seleção',
      description:
          'Impede que o usuário ultrapasse o limite de tags ou desmarque '
          'abaixo do mínimo exigido.',
      code: '''
TrMultiSelect<String>(
  options: tags,
  min: 1,
  max: 3,
  initialValue: const {'mobile'},
  label: const Text('Selecione entre 1 e 3 áreas'),
)''',
    ),
    DocumentationDoAndDont<TrMultiSelect<String>>(
      type: DoAndDontType.dont_,
      title: 'Não passe controller e initialValue simultaneamente',
      description:
          'Os dois parâmetros são mutuamente exclusivos (assert). Ao usar '
          'controller externo, defina o valor inicial no controller.',
      code: '''
// Incorreto: dispara assert em debug
TrMultiSelect<String>(
  controller: _controller,
  initialValue: const {'mobile'},
  options: _tagOptions,
)''',
    ),
    DocumentationDoAndDont<TrMultiSelect<String>>(
      type: DoAndDontType.dont_,
      title: 'Não use TrMultiSelect para escolha única',
      description:
          'Quando apenas um valor pode ser escolhido, utilize TrSelect ou '
          'TrRadio.',
      code: '''
// Para seleção única, prefira TrSelect<String>(options: ...).''',
    ),
    DocumentationDoAndDont<TrMultiSelect<String>>(
      type: DoAndDontType.dont_,
      title: 'Não esqueça de chamar dispose em TrMultiSelectController externo',
      description:
          'Quando criado fora do componente, o controller deve ser descartado '
          'no dispose do State.',
      code: '''
@override
void dispose() {
  _multiSelectController.dispose();
  super.dispose();
}''',
    ),
  ];

  @override
  List<DocumentationExample<TrMultiSelect<String>>> get realExamples => [
    DocumentationExample<TrMultiSelect<String>>(
      title: 'Gestão de Acesso — Permissões por Módulo',
      description:
          'Usa sections para agrupar permissões de Faturamento e Equipe.',
      componentBuilder: (context) => const TrMultiSelect<String>.search(
        sections: _permissionSections,
        initialValue: {'billing.read', 'team.invite'},
        label: Text('Permissões'),
        description: Text(
          'Defina o que este perfil pode visualizar ou editar.',
        ),
        clearable: true,
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 360, child: component),
    ),
    DocumentationExample<TrMultiSelect<String>>(
      title: 'Criação de Chamado — Etiquetas (máx. 3)',
      description:
          'Limita a seleção a no máximo 3 áreas técnicas com chips removíveis.',
      componentBuilder: (context) => const TrMultiSelect<String>(
        options: _tagOptions,
        initialValue: {'frontend', 'design'},
        max: 3,
        label: Text('Áreas impactadas'),
        description: Text('Escolha até 3 etiquetas para rotear o chamado.'),
        clearable: true,
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 360, child: component),
    ),
    DocumentationExample<TrMultiSelect<String>>(
      title: 'Filtro de Relatório — Estado de Validação',
      description:
          'Exibe erro inline quando nenhum item obrigatório foi selecionado.',
      componentBuilder: (context) => const TrMultiSelect<String>(
        options: _tagOptions,
        label: Text('Times incluídos'),
        error: Text('Selecione ao menos um time para gerar o relatório.'),
      ),
      contextBuilder: (context, component) =>
          SizedBox(width: 360, child: component),
    ),
  ];
}

class _MultiSelectPlayground extends StatefulWidget {
  const _MultiSelectPlayground();

  @override
  State<_MultiSelectPlayground> createState() => _MultiSelectPlaygroundState();
}

class _MultiSelectPlaygroundState extends State<_MultiSelectPlayground> {
  bool _searchable = true;
  bool _clearable = true;
  bool _enabled = true;
  Set<String> _selected = const {'mobile', 'design'};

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
              label: const Text('searchable'),
              selected: _searchable,
              onSelected: (v) => setState(() => _searchable = v),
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
          width: 360,
          child: TrMultiSelect<String>(
            options: _tagOptions,
            initialValue: _selected,
            label: const Text('Especialidades'),
            searchable: _searchable,
            clearable: _clearable,
            enabled: _enabled,
            onChanged: (value) => setState(() => _selected = value),
          ),
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Selecionados (${_selected.length}): ${_selected.join(', ')}',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
