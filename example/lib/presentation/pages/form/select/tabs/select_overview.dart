import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

const _roleOptions = <TrSelectOption<String>>[
  TrSelectOption(
    value: 'admin',
    label: 'Administrador',
    subtitle: 'Acesso total',
  ),
  TrSelectOption(
    value: 'editor',
    label: 'Editor',
    subtitle: 'Cria e edita conteúdo',
  ),
  TrSelectOption(
    value: 'viewer',
    label: 'Visualizador',
    subtitle: 'Somente leitura',
  ),
];

/// Aba Visão Geral da documentação de `TrSelect`.
final class SelectOverview extends ComponentOverviewTab<TrSelect<String>> {
  /// Cria uma [SelectOverview].
  const SelectOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _SelectPlayground();

  @override
  List<DocumentationDoAndDont<TrSelect<String>>> get usageDoAndDont => [
    DocumentationDoAndDont<TrSelect<String>>(
      type: DoAndDontType.do_,
      title: 'Use TrSelect.search quando a lista tiver mais de 8 opções',
      description:
          'O campo de busca interno acelera a localização de países, cidades '
          'ou categorias extensas.',
      example: DocumentationExample<TrSelect<String>>(
        title: 'Seletor pesquisável',
        description: 'Permite filtrar opções por texto.',
        componentBuilder: (context) => TrSelect<String>.search(
          label: const Text('Cargo'),
          placeholder: 'Selecione um cargo',
          options: _roleOptions,
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSelect<String>>(
      type: DoAndDontType.do_,
      title: 'Agrupe opções relacionadas com TrSelectSection',
      description:
          'Cabeçalhos de seção organizam menus longos por categoria ou região.',
      example: DocumentationExample<TrSelect<String>>(
        title: 'Opções agrupadas por região',
        description: 'Seções facilitam a varredura visual.',
        componentBuilder: (context) => TrSelect<String>(
          label: const Text('Fuso horário'),
          placeholder: 'Escolha um fuso',
          sections: const [
            TrSelectSection(
              label: 'América do Sul',
              options: [
                TrSelectOption(value: 'sp', label: 'São Paulo (UTC-3)'),
                TrSelectOption(value: 'manaus', label: 'Manaus (UTC-4)'),
              ],
            ),
            TrSelectSection(
              label: 'Europa',
              options: [
                TrSelectOption(value: 'lisbon', label: 'Lisboa (UTC+0)'),
              ],
            ),
          ],
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSelect<String>>(
      type: DoAndDontType.do_,
      title: 'Habilite clearable em filtros opcionais',
      description: 'Permite ao usuário remover a seleção atual com um clique.',
      code: '''
TrSelect<String>(
  label: const Text('Status do pedido'),
  clearable: true,
  options: statusOptions,
  onChanged: (value) => setState(() => _status = value),
)''',
    ),
    DocumentationDoAndDont<TrSelect<String>>(
      type: DoAndDontType.dont_,
      title: 'Não passe controller e initialValue simultaneamente',
      description:
          'TrSelect dispara assert quando ambos são fornecidos ao mesmo tempo.',
      code: '''
// Incorreto: dispara assert
TrSelect<String>(
  controller: _controller,
  initialValue: 'admin',
  options: _roleOptions,
)''',
    ),
    DocumentationDoAndDont<TrSelect<String>>(
      type: DoAndDontType.dont_,
      title: 'Não use TrSelect para apenas 2 ou 3 opções sempre visíveis',
      description:
          'Para poucas alternativas mutuamente exclusivas, TrRadio evita o '
          'clique extra de abrir o dropdown.',
      code: '''
// Para 2-3 opções simples (ex.: PF / PJ), prefira TrRadio.''',
    ),
    DocumentationDoAndDont<TrSelect<String>>(
      type: DoAndDontType.dont_,
      title:
          'Não use TrSelect quando o usuário precisa selecionar vários itens',
      description: 'Para múltipla escolha com chips, utilize TrMultiSelect.',
      code: '''
// Para seleção múltipla, prefira TrMultiSelect.''',
    ),
  ];

  @override
  List<DocumentationExample<TrSelect<String>>> get realExamples => [
    DocumentationExample<TrSelect<String>>(
      title: 'Convite de Membro — Seleção de Papel',
      description:
          'Dropdown com subtítulos explicando cada nível de permissão.',
      componentBuilder: (context) => TrSelect<String>(
        label: const Text('Nível de acesso'),
        initialValue: 'editor',
        options: _roleOptions,
        onChanged: (_) {},
      ),
    ),
    DocumentationExample<TrSelect<String>>(
      title: 'Filtro de Relatório — Busca com Limpeza',
      description:
          'TrSelect.search com clearable para filtrar por departamento.',
      componentBuilder: (context) => TrSelect<String>.search(
        label: const Text('Departamento'),
        placeholder: 'Todos os departamentos',
        clearable: true,
        options: const [
          TrSelectOption(value: 'eng', label: 'Engenharia'),
          TrSelectOption(value: 'design', label: 'Design'),
          TrSelectOption(value: 'sales', label: 'Comercial'),
          TrSelectOption(value: 'finance', label: 'Financeiro'),
        ],
        onChanged: (_) {},
      ),
    ),
    DocumentationExample<TrSelect<String>>(
      title: 'Validação — Campo Obrigatório',
      description: 'Exibe borda de erro e mensagem inline abaixo do gatilho.',
      componentBuilder: (context) => TrSelect<String>(
        label: const Text('Categoria da despesa'),
        placeholder: 'Selecione uma categoria',
        error: const Text('Escolha uma categoria antes de enviar'),
        options: const [
          TrSelectOption(value: 'travel', label: 'Viagem'),
          TrSelectOption(value: 'software', label: 'Software'),
        ],
        onChanged: (_) {},
      ),
    ),
  ];
}

class _SelectPlayground extends StatefulWidget {
  const _SelectPlayground();

  @override
  State<_SelectPlayground> createState() => _SelectPlaygroundState();
}

class _SelectPlaygroundState extends State<_SelectPlayground> {
  String? _selected = 'editor';

  @override
  Widget build(BuildContext context) {
    return TrSelect<String>.search(
      label: const Text('Perfil do usuário'),
      description: Text('Selecionado: ${_selected ?? 'nenhum'}'),
      placeholder: 'Escolha um perfil',
      initialValue: _selected,
      clearable: true,
      options: _roleOptions,
      onChanged: (v) => setState(() => _selected = v),
    );
  }
}
