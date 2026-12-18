import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrSelectTileGroup`.
final class SelectTileGroupOverview
    extends ComponentOverviewTab<TrSelectTileGroup<String>> {
  /// Cria uma [SelectTileGroupOverview].
  const SelectTileGroupOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _SelectTileGroupPlayground();

  @override
  List<DocumentationDoAndDont<TrSelectTileGroup<String>>> get usageDoAndDont =>
      [
        DocumentationDoAndDont<TrSelectTileGroup<String>>(
          type: DoAndDontType.do_,
          title: 'Use seleção única para escolhas mutuamente exclusivas',
          description:
              'Com multiSelect: false (padrão), apenas uma opção permanece '
              'marcada, ideal para planos, frequências ou modos de entrega.',
          example: DocumentationExample<TrSelectTileGroup<String>>(
            title: 'Escolha de frequência',
            description: 'Seleção única com valor inicial.',
            componentBuilder: (context) => const TrSelectTileGroup<String>(
              label: Text('Frequência do resumo'),
              initialValue: {'daily'},
              children: [
                TrSelectTile<String>(
                  value: 'daily',
                  title: Text('Diário'),
                  subtitle: Text('Enviado às 8h'),
                ),
                TrSelectTile<String>(
                  value: 'weekly',
                  title: Text('Semanal'),
                  subtitle: Text('Toda segunda-feira'),
                ),
              ],
            ),
          ),
        ),
        DocumentationDoAndDont<TrSelectTileGroup<String>>(
          type: DoAndDontType.do_,
          title: 'Use multiSelect: true quando múltiplas opções combinam',
          description:
              'Permite ativar ou desativar canais e filtros independentes '
              'dentro do mesmo grupo.',
          example: DocumentationExample<TrSelectTileGroup<String>>(
            title: 'Canais de notificação',
            description: 'Múltiplos canais ativos ao mesmo tempo.',
            componentBuilder: (context) => const TrSelectTileGroup<String>(
              label: Text('Canais ativos'),
              multiSelect: true,
              initialValue: {'email', 'push'},
              children: [
                TrSelectTile<String>(value: 'email', title: Text('E-mail')),
                TrSelectTile<String>(value: 'push', title: Text('Push mobile')),
                TrSelectTile<String>(value: 'sms', title: Text('SMS')),
              ],
            ),
          ),
        ),
        DocumentationDoAndDont<TrSelectTileGroup<String>>(
          type: DoAndDontType.do_,
          title: 'Use TrSelectTileGroupController para controle programático',
          description:
              'Permite ler, atualizar ou limpar seleções de fora do widget '
              '(como um botão "Limpar filtros").',
          code: '''
final controller = TrSelectTileGroupController<String>.multi(
  initialValue: {'email'},
);
// controller.select('sms');
// controller.clear();
// Lembre-se de chamar controller.dispose() no State.dispose().''',
        ),
        DocumentationDoAndDont<TrSelectTileGroup<String>>(
          type: DoAndDontType.dont_,
          title: 'Não misture valores duplicados em TrSelectTile.value',
          description:
              'Cada opção precisa de um valor único para que o Set<T> reflita '
              'com precisão qual tile está selecionado.',
          code: '''
// Incorreto: dois tiles com o mesmo value
const TrSelectTileGroup<String>(
  children: [
    TrSelectTile(value: 'a', title: Text('Opção 1')),
    TrSelectTile(value: 'a', title: Text('Opção 2')),
  ],
)''',
        ),
        DocumentationDoAndDont<TrSelectTileGroup<String>>(
          type: DoAndDontType.dont_,
          title: 'Não use TrSelectTileGroup para listas extensas de 20+ itens',
          description:
              'Para catálogos longos ou com busca, prefira TrSelect ou '
              'TrSelectMenuTile para não dominar a altura da tela.',
          code: '''
// Para muitas opções, prefira TrSelectMenuTile ou TrSelect.''',
        ),
        DocumentationDoAndDont<TrSelectTileGroup<String>>(
          type: DoAndDontType.dont_,
          title: 'Não esqueça de chamar dispose no controller externo',
          description:
              'Quando você instancia TrSelectTileGroupController manualmente, '
              'o ciclo de vida e o dispose são responsabilidade do chamador.',
          code: '''
@override
void dispose() {
  _controller.dispose();
  super.dispose();
}''',
        ),
      ];

  @override
  List<DocumentationExample<TrSelectTileGroup<String>>> get realExamples => [
    DocumentationExample<TrSelectTileGroup<String>>(
      title: 'Checkout — Seleção de Frete (Seleção Única)',
      description:
          'Permite escolher entre modalidades de entrega com prazo e valor.',
      componentBuilder: (context) => const TrSelectTileGroup<String>(
        label: Text('Modalidade de entrega'),
        initialValue: {'express'},
        children: [
          TrSelectTile<String>(
            value: 'standard',
            title: Text('Entrega Padrão'),
            subtitle: Text('5 a 7 dias úteis'),
            details: Text('Grátis'),
          ),
          TrSelectTile<String>(
            value: 'express',
            title: Text('Entrega Expressa'),
            subtitle: Text('1 a 2 dias úteis'),
            details: Text('R\$ 24,90'),
          ),
        ],
      ),
    ),
    DocumentationExample<TrSelectTileGroup<String>>(
      title: 'Permissões de Acesso — Seleção Múltipla',
      description: 'Seleciona múltiplos escopos de API ao criar um novo token.',
      componentBuilder: (context) => const TrSelectTileGroup<String>(
        label: Text('Escopos do token'),
        description: Text('Escolha apenas as permissões necessárias.'),
        multiSelect: true,
        initialValue: {'read_orders'},
        children: [
          TrSelectTile<String>(
            value: 'read_orders',
            title: Text('Ler pedidos'),
            subtitle: Text('GET /v1/orders'),
          ),
          TrSelectTile<String>(
            value: 'write_orders',
            title: Text('Criar e atualizar pedidos'),
            subtitle: Text('POST, PATCH /v1/orders'),
          ),
          TrSelectTile<String>(
            value: 'webhooks',
            title: Text('Gerenciar webhooks'),
            enabled: false,
            subtitle: Text('Requer perfil Administrador'),
          ),
        ],
      ),
    ),
    DocumentationExample<TrSelectTileGroup<String>>(
      title: 'Formulário — Grupo com Erro de Validação',
      description:
          'Exibe borda de erro e mensagem quando nenhuma opção foi escolhida.',
      componentBuilder: (context) => const TrSelectTileGroup<String>(
        label: Text('Regime tributário'),
        error: Text('Selecione uma opção para continuar.'),
        children: [
          TrSelectTile<String>(value: 'mei', title: Text('MEI')),
          TrSelectTile<String>(
            value: 'simples',
            title: Text('Simples Nacional'),
          ),
        ],
      ),
    ),
  ];
}

class _SelectTileGroupPlayground extends StatefulWidget {
  const _SelectTileGroupPlayground();

  @override
  State<_SelectTileGroupPlayground> createState() =>
      _SelectTileGroupPlaygroundState();
}

class _SelectTileGroupPlaygroundState
    extends State<_SelectTileGroupPlayground> {
  bool _multiSelect = false;
  bool _enabled = true;
  Set<String> _selected = {'pro'};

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
              label: const Text('multiSelect'),
              selected: _multiSelect,
              onSelected: (v) => setState(() {
                _multiSelect = v;
                _selected = v ? {'pro', 'starter'} : {'pro'};
              }),
            ),
            FilterChip(
              label: const Text('Habilitado'),
              selected: _enabled,
              onSelected: (v) => setState(() => _enabled = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrSelectTileGroup<String>(
          key: ValueKey<bool>(_multiSelect),
          label: Text(
            _multiSelect ? 'Módulos adicionais' : 'Plano do workspace',
          ),
          multiSelect: _multiSelect,
          enabled: _enabled,
          initialValue: _selected,
          onChange: (values) => setState(() => _selected = values),
          children: const [
            TrSelectTile<String>(
              value: 'starter',
              title: Text('Starter'),
              subtitle: Text('Até 5 usuários'),
              details: Text('Grátis'),
            ),
            TrSelectTile<String>(
              value: 'pro',
              title: Text('Profissional'),
              subtitle: Text('Usuários ilimitados e relatórios'),
              details: Text('R\$ 99/mês'),
            ),
            TrSelectTile<String>(
              value: 'enterprise',
              title: Text('Enterprise'),
              subtitle: Text('SSO, auditoria e SLA dedicado'),
              details: Text('Sob consulta'),
            ),
          ],
        ),
      ],
    );
  }
}
