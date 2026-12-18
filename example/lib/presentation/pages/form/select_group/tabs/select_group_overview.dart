import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

const _channelItems = <TrSelectGroupItem<String>>[
  TrSelectGroupItem(
    value: 'email',
    label: Text('E-mail'),
    description: Text('Resumo diário às 08:00'),
  ),
  TrSelectGroupItem(
    value: 'push',
    label: Text('Push mobile'),
    description: Text('Alertas imediatos no aparelho'),
  ),
  TrSelectGroupItem(
    value: 'sms',
    label: Text('SMS'),
    description: Text('Somente alertas críticos'),
  ),
];

/// Aba Visão Geral da documentação de `TrSelectGroup`.
final class SelectGroupOverview
    extends ComponentOverviewTab<TrSelectGroup<String>> {
  /// Cria uma [SelectGroupOverview].
  const SelectGroupOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _SelectGroupPlayground();

  @override
  List<DocumentationDoAndDont<TrSelectGroup<String>>> get usageDoAndDont => [
    DocumentationDoAndDont<TrSelectGroup<String>>(
      type: DoAndDontType.do_,
      title: 'Use TrSelectGroup.radio para escolhas únicas validadas em Form',
      description:
          'Agrupa opções TrRadio sob um único rótulo, descrição e validator.',
      example: DocumentationExample<TrSelectGroup<String>>(
        title: 'Escolha única de entrega',
        description: 'Modo rádio com valor inicial.',
        componentBuilder: (context) => TrSelectGroup<String>.radio(
          label: const Text('Tipo de entrega'),
          initialValue: 'express',
          items: const [
            TrSelectGroupItem(
              value: 'standard',
              label: Text('Padrão (5 dias)'),
            ),
            TrSelectGroupItem(
              value: 'express',
              label: Text('Expressa (2 dias)'),
            ),
          ],
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSelectGroup<String>>(
      type: DoAndDontType.do_,
      title: 'Use TrSelectGroup.checkbox para múltiplas preferências',
      description: 'Permite marcar vários itens e aplicar limites min/max via controller.',
      example: DocumentationExample<TrSelectGroup<String>>(
        title: 'Canais de notificação',
        description: 'Múltipla seleção com TrCheckbox.',
        componentBuilder: (context) => TrSelectGroup<String>.checkbox(
          label: const Text('Canais ativos'),
          initialValue: const {'email', 'push'},
          items: _channelItems,
          onChanged: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSelectGroup<String>>(
      type: DoAndDontType.do_,
      title: 'Configure min e max no TrSelectGroupController.checkbox',
      description:
          'Garante regras de negócio como "escolha de 1 a 3 interesses" '
          'diretamente no controlador.',
      code: '''
final controller = TrSelectGroupController<String>.checkbox(
  value: {'design'},
  min: 1,
  max: 3,
);''',
    ),
    DocumentationDoAndDont<TrSelectGroup<String>>(
      type: DoAndDontType.dont_,
      title: 'Não passe controller e initialValue ao mesmo tempo',
      description: 'TrSelectGroup dispara assert quando ambos são fornecidos.',
      code: '''
// Incorreto: dispara assert
TrSelectGroup<String>.checkbox(
  controller: _controller,
  initialValue: const {'email'},
  items: _channelItems,
)''',
    ),
    DocumentationDoAndDont<TrSelectGroup<String>>(
      type: DoAndDontType.dont_,
      title: 'Não coloque dezenas de opções em TrSelectGroup',
      description:
          'Para listas extensas, prefira TrSelect ou TrMultiSelect com busca.',
      code: '''
// Para 10+ opções, prefira TrMultiSelect ou TrSelect.search.''',
    ),
    DocumentationDoAndDont<TrSelectGroup<String>>(
      type: DoAndDontType.dont_,
      title: 'Não omita o label do grupo',
      description:
          'Sem um título de grupo, o usuário perde o contexto da pergunta '
          'que as opções respondem.',
      code: '''
// Sempre informe label: const Text('Qual plano deseja?')''',
    ),
  ];

  @override
  List<DocumentationExample<TrSelectGroup<String>>> get realExamples => [
    DocumentationExample<TrSelectGroup<String>>(
      title: 'Preferências — Canais de Notificação',
      description: 'Múltipla escolha com descrição em cada opção.',
      componentBuilder: (context) => TrSelectGroup<String>.checkbox(
        label: const Text('Onde deseja receber alertas?'),
        initialValue: const {'email', 'push'},
        items: _channelItems,
        onChanged: (_) {},
      ),
    ),
    DocumentationExample<TrSelectGroup<String>>(
      title: 'Onboarding — Porte da Empresa',
      description: 'Seleção única via TrSelectGroup.radio.',
      componentBuilder: (context) => TrSelectGroup<String>.radio(
        label: const Text('Tamanho da equipe'),
        initialValue: 'small',
        items: const [
          TrSelectGroupItem(value: 'solo', label: Text('1 a 5 pessoas')),
          TrSelectGroupItem(value: 'small', label: Text('6 a 25 pessoas')),
          TrSelectGroupItem(value: 'mid', label: Text('26 a 100 pessoas')),
        ],
        onChanged: (_) {},
      ),
    ),
    DocumentationExample<TrSelectGroup<String>>(
      title: 'Validação — Seleção Obrigatória',
      description: 'Exibe mensagem de erro abaixo do grupo.',
      componentBuilder: (context) => TrSelectGroup<String>.checkbox(
        label: const Text('Permissões da chave de API'),
        error: const Text('Selecione ao menos uma permissão'),
        items: const [
          TrSelectGroupItem(value: 'read', label: Text('Leitura')),
          TrSelectGroupItem(value: 'write', label: Text('Escrita')),
        ],
        onChanged: (_) {},
      ),
    ),
  ];
}

class _SelectGroupPlayground extends StatefulWidget {
  const _SelectGroupPlayground();

  @override
  State<_SelectGroupPlayground> createState() => _SelectGroupPlaygroundState();
}

class _SelectGroupPlaygroundState extends State<_SelectGroupPlayground> {
  Set<String> _selected = {'email'};

  @override
  Widget build(BuildContext context) {
    return TrSelectGroup<String>.checkbox(
      label: const Text('Canais de comunicação'),
      description: Text(
        'Ativos: ${_selected.isEmpty ? 'nenhum' : _selected.join(', ')}',
      ),
      initialValue: _selected,
      items: _channelItems,
      onChanged: (next) => setState(() => _selected = next),
    );
  }
}
