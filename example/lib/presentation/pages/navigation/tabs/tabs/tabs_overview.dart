import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _tabPanel(BuildContext context, String text) {
  final ds = TrTheme.of(context);
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(ds.spacing.md),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      borderRadius: ds.borderRadius.sm,
      border: Border.all(color: ds.colors.outlineVariant),
    ),
    child: Text(
      text,
      style: ds.typography.bodyMedium.copyWith(color: ds.colors.onSurface),
    ),
  );
}

/// Aba Visão Geral da documentação de `TrTabs`.
final class TabsOverview extends ComponentOverviewTab<TrTabs> {
  /// Cria uma [TabsOverview].
  const TabsOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _TabsPlayground();

  @override
  List<DocumentationDoAndDont<TrTabs>> get usageDoAndDont => [
    DocumentationDoAndDont<TrTabs>(
      type: DoAndDontType.do_,
      title: 'Mantenha entre 2 e 4 abas com rótulos curtos',
      description:
          'Cada aba usa Expanded dentro de Row; rótulos concisos evitam '
          'quebras ou compressão em telas estreitas.',
      example: DocumentationExample<TrTabs>(
        title: '3 abas equilibradas',
        description: 'Organiza seções relacionadas no mesmo contexto.',
        componentBuilder: (context) => TrTabs(
          children: [
            TrTabEntry(
              label: const Text('Resumo'),
              child: _tabPanel(context, 'Indicadores principais do mês.'),
            ),
            TrTabEntry(
              label: const Text('Histórico'),
              child: _tabPanel(context, 'Últimas movimentações registradas.'),
            ),
            TrTabEntry(
              label: const Text('Arquivos'),
              child: _tabPanel(context, 'Documentos anexados ao cadastro.'),
            ),
          ],
        ),
        contextBuilder: (_, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrTabs>(
      type: DoAndDontType.do_,
      title: 'Use enabled: false em TrTabEntry para seções temporariamente indisponíveis',
      description:
          'O componente ignora abas desabilitadas tanto no toque quanto na '
          'navegação por teclado.',
      example: DocumentationExample<TrTabs>(
        title: 'Aba desabilitada',
        description: 'A aba "Auditoria" permanece visível porém bloqueada.',
        componentBuilder: (context) => TrTabs(
          children: [
            TrTabEntry(
              label: const Text('Geral'),
              child: _tabPanel(context, 'Configurações gerais da conta.'),
            ),
            TrTabEntry(
              label: const Text('Auditoria'),
              enabled: false,
              child: _tabPanel(context, 'Indisponível neste plano.'),
            ),
          ],
        ),
        contextBuilder: (_, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrTabs>(
      type: DoAndDontType.do_,
      title: 'Use TrTabsController quando precisar trocar de aba programaticamente',
      description:
          'Permite sincronizar a aba ativa com query parameters ou botões '
          'externos (lembre-se do dispose).',
      code: '''
final controller = TrTabsController(length: 3, initialIndex: 0);

TrTabs(
  controller: controller,
  onChange: (index) => _syncUrl(index),
  children: entries,
)''',
    ),
    DocumentationDoAndDont<TrTabs>(
      type: DoAndDontType.dont_,
      title: 'Não passe lista vazia em children',
      description:
          'TrTabs exige ao menos 1 aba (assert children.length >= 1) e '
          'initialIndex dentro dos limites.',
      code: '''
// Incorreto: dispara assert
TrTabs(children: const [])''',
    ),
    DocumentationDoAndDont<TrTabs>(
      type: DoAndDontType.dont_,
      title: 'Não use TrTabs para fluxos sequenciais obrigatórios',
      description:
          'Para etapas que precisam ser concluídas em ordem, utilize '
          'TrStepIndicator.',
      code: '''
// Para wizards passo a passo, prefira TrStepIndicator.''',
    ),
    DocumentationDoAndDont<TrTabs>(
      type: DoAndDontType.dont_,
      title: 'Não coloque 6 ou mais abas lado a lado',
      description:
          'Como as abas dividem a largura igualmente, muitas entradas '
          'comprimem o texto; prefira TrSidebar para muitas seções.',
      code: '''
// Limite TrTabs a no máximo 4-5 abas horizontais.''',
    ),
  ];

  @override
  List<DocumentationExample<TrTabs>> get realExamples => [
    DocumentationExample<TrTabs>(
      title: 'Detalhe de Cliente — Dados, Pedidos e Notas',
      description: 'Alternância rápida entre visões do mesmo registro.',
      componentBuilder: (context) => TrTabs(
        children: [
          TrTabEntry(
            label: const Text('Dados'),
            child: _tabPanel(
              context,
              'Acme Ltda • CNPJ 12.345.678/0001-90 • Status: Ativo',
            ),
          ),
          TrTabEntry(
            label: const Text('Pedidos'),
            child: _tabPanel(
              context,
              '14 pedidos faturados nos últimos 90 dias.',
            ),
          ),
          TrTabEntry(
            label: const Text('Notas'),
            child: _tabPanel(
              context,
              'Preferência por entrega no período da manhã.',
            ),
          ),
        ],
      ),
      contextBuilder: (_, component) => component,
    ),
    DocumentationExample<TrTabs>(
      title: 'Configurações — Com Aba Restrita',
      description: 'Terceira aba desabilitada para usuários sem permissão.',
      componentBuilder: (context) => TrTabs(
        children: [
          TrTabEntry(
            label: const Text('Perfil'),
            child: _tabPanel(context, 'Nome, foto e idioma da interface.'),
          ),
          TrTabEntry(
            label: const Text('Segurança'),
            child: _tabPanel(context, 'Autenticação em duas etapas e sessões.'),
          ),
          TrTabEntry(
            label: const Text('Faturamento'),
            enabled: false,
            child: _tabPanel(context, 'Restrito a administradores.'),
          ),
        ],
      ),
      contextBuilder: (_, component) => component,
    ),
    DocumentationExample<TrTabs>(
      title: 'Pré-seleção com initialIndex',
      description: 'Inicia diretamente na segunda aba (índice 1).',
      componentBuilder: (context) => TrTabs(
        initialIndex: 1,
        children: [
          TrTabEntry(
            label: const Text('Pendentes'),
            child: _tabPanel(context, '3 tarefas aguardando aprovação.'),
          ),
          TrTabEntry(
            label: const Text('Aprovadas'),
            child: _tabPanel(context, '18 tarefas concluídas esta semana.'),
          ),
        ],
      ),
      contextBuilder: (_, component) => component,
    ),
  ];
}

class _TabsPlayground extends StatefulWidget {
  const _TabsPlayground();

  @override
  State<_TabsPlayground> createState() => _TabsPlaygroundState();
}

class _TabsPlaygroundState extends State<_TabsPlayground> {
  int _activeIndex = 0;
  bool _disableThird = false;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            FilterChip(
              label: const Text('Desabilitar 3ª aba'),
              selected: _disableThird,
              onSelected: (v) => setState(() {
                _disableThird = v;
                if (v && _activeIndex == 2) _activeIndex = 0;
              }),
            ),
            Text(
              'Índice ativo: $_activeIndex',
              style: ds.typography.labelMedium.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrTabs(
          key: ValueKey<bool>(_disableThird),
          initialIndex: _activeIndex,
          onChange: (i) => setState(() => _activeIndex = i),
          children: [
            TrTabEntry(
              label: const Text('Visão Geral'),
              child: _tabPanel(context, 'Conteúdo da aba Visão Geral.'),
            ),
            TrTabEntry(
              label: const Text('Métricas'),
              child: _tabPanel(
                context,
                'Gráficos e indicadores de desempenho.',
              ),
            ),
            TrTabEntry(
              label: const Text('Avançado'),
              enabled: !_disableThird,
              child: _tabPanel(context, 'Parâmetros avançados de integração.'),
            ),
          ],
        ),
      ],
    );
  }
}
