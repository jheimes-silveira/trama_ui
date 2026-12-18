import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _headerPreviewFrame(
  BuildContext context,
  TrHeader header,
  String subtitle,
) {
  final ds = TrTheme.of(context);
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: ds.colors.outlineVariant),
      borderRadius: ds.borderRadius.md,
    ),
    clipBehavior: Clip.antiAlias,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        header,
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(ds.spacing.md),
          color: ds.colors.surfaceVariant,
          child: Text(
            subtitle,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    ),
  );
}

/// Aba Visão Geral da documentação de `TrHeader`.
final class HeaderOverview extends ComponentOverviewTab<TrHeader> {
  /// Cria uma [HeaderOverview].
  const HeaderOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _HeaderPlayground();

  @override
  List<DocumentationDoAndDont<TrHeader>> get usageDoAndDont => [
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.do_,
      title: 'Use TrHeader para telas raiz e TrHeader.nested para subtelas',
      description:
          'Mantém consistência hierárquica: título à esquerda no primeiro '
          'nível e título centralizado com ação de voltar em subtelas.',
      example: DocumentationExample<TrHeader>(
        title: 'Cabeçalho aninhado',
        description: 'Inclui TrHeaderAction.back no prefixo.',
        componentBuilder: (_) => TrHeader.nested(
          title: const Text('Detalhes do contrato'),
          prefixes: [TrHeaderAction.back(onPress: () {})],
          suffixes: [
            TrHeaderAction(
              icon: TrIcons.download,
              onPress: () {},
              semanticsLabel: 'Baixar PDF',
            ),
          ],
        ),
        contextBuilder: (context, component) => _headerPreviewFrame(
          context,
          component,
          'Visualização do contrato #9042',
        ),
      ),
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.do_,
      title: 'Use TrHeaderAction para ações padronizadas de prefixo e sufixo',
      description:
          'TrHeaderAction aplica TrTappable, espaçamento consistente e '
          'Semantics de botão automaticamente.',
      example: DocumentationExample<TrHeader>(
        title: 'Ações padronizadas',
        description: 'Busca e filtro com TrHeaderAction.',
        componentBuilder: (_) => TrHeader(
          title: const Text('Faturas'),
          suffixes: [
            TrHeaderAction(
              icon: TrIcons.search,
              onPress: () {},
              semanticsLabel: 'Buscar faturas',
            ),
            TrHeaderAction(
              icon: TrIcons.moreVertical,
              onPress: () {},
              semanticsLabel: 'Filtrar faturas',
            ),
          ],
        ),
        contextBuilder: (context, component) =>
            _headerPreviewFrame(context, component, '42 faturas em aberto'),
      ),
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.do_,
      title: 'Use TrHeader diretamente em Scaffold.appBar',
      description:
          'TrHeader implementa PreferredSizeWidget com altura baseada em '
          'style?.minHeight ?? 56.',
      code: '''
Scaffold(
  appBar: TrHeader(
    title: const Text('Dashboard'),
    safeAreaTop: true,
    suffixes: [
      TrHeaderAction(icon: TrIcons.bell, onPress: _openAlerts, semanticsLabel: 'Alertas'),
    ],
  ),
  body: const DashboardBody(),
)''',
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.dont_,
      title: 'Não adicione excesso de ações em suffixes',
      description:
          'Mais de 3 ícones comprimem o título em dispositivos móveis. Agrupe '
          'ações extras em um menu.',
      code: '''
// Prefira até 2-3 ações diretas + menu de opções.''',
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.dont_,
      title: 'Não use textos multi-linha no parâmetro title',
      description:
          'O cabeçalho aplica maxLines: 1 e TextOverflow.ellipsis; mantenha '
          'o título curto e objetivo.',
      code: '''
// Correto:
TrHeader(title: const Text('Relatórios'))''',
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.dont_,
      title: 'Não ignore safeAreaTop em telas mobile sem gerenciador superior',
      description:
          'Sem safeAreaTop: true, o cabeçalho pode colidir com a barra de '
          'status do sistema operacional.',
      code: '''
TrHeader(
  title: const Text('Perfil'),
  safeAreaTop: true,
)''',
    ),
  ];

  @override
  List<DocumentationExample<TrHeader>> get realExamples => [
    DocumentationExample<TrHeader>(
      title: 'Tela Raiz — Painel de Pedidos',
      description: 'Título alinhado à esquerda com busca e notificações.',
      componentBuilder: (_) => TrHeader(
        title: const Text('Pedidos'),
        suffixes: [
          TrHeaderAction(
            icon: TrIcons.search,
            onPress: () {},
            semanticsLabel: 'Buscar pedidos',
          ),
          TrHeaderAction(
            icon: TrIcons.bell,
            onPress: () {},
            semanticsLabel: 'Notificações',
          ),
        ],
      ),
      contextBuilder: (context, component) =>
          _headerPreviewFrame(context, component, 'Resumo de pedidos do dia'),
    ),
    DocumentationExample<TrHeader>(
      title: 'Subtela — Edição de Perfil',
      description: 'Voltar no prefixo, título central e salvar no sufixo.',
      componentBuilder: (_) => TrHeader.nested(
        title: const Text('Editar Perfil'),
        prefixes: [TrHeaderAction.back(onPress: () {})],
        suffixes: [
          TrHeaderAction(
            icon: TrIcons.check,
            onPress: () {},
            semanticsLabel: 'Salvar perfil',
          ),
        ],
      ),
      contextBuilder: (context, component) => _headerPreviewFrame(
        context,
        component,
        'Dados pessoais e preferências',
      ),
    ),
    DocumentationExample<TrHeader>(
      title: 'Tela Limpa — Apenas Título',
      description: 'Cabeçalho sem botões para telas informativas.',
      componentBuilder: (_) => TrHeader(title: const Text('Sobre o Sistema')),
      contextBuilder: (context, component) =>
          _headerPreviewFrame(context, component, 'Versão 2.4.0 • Licença MIT'),
    ),
  ];
}

class _HeaderPlayground extends StatefulWidget {
  const _HeaderPlayground();

  @override
  State<_HeaderPlayground> createState() => _HeaderPlaygroundState();
}

class _HeaderPlaygroundState extends State<_HeaderPlayground> {
  bool _nested = false;
  bool _withActions = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final suffixes = _withActions
        ? <Widget>[
            TrHeaderAction(
              icon: TrIcons.search,
              onPress: () {},
              semanticsLabel: 'Buscar',
            ),
            TrHeaderAction(
              icon: TrIcons.moreVertical,
              onPress: () {},
              semanticsLabel: 'Mais opções',
            ),
          ]
        : const <Widget>[];

    final header = _nested
        ? TrHeader.nested(
            title: const Text('Subtela'),
            prefixes: [TrHeaderAction.back(onPress: () {})],
            suffixes: suffixes,
          )
        : TrHeader(title: const Text('Tela Raiz'), suffixes: suffixes);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: [
            ChoiceChip(
              label: const Text('Raiz'),
              selected: !_nested,
              onSelected: (_) => setState(() => _nested = false),
            ),
            ChoiceChip(
              label: const Text('Aninhado'),
              selected: _nested,
              onSelected: (_) => setState(() => _nested = true),
            ),
            FilterChip(
              label: const Text('Ações'),
              selected: _withActions,
              onSelected: (v) => setState(() => _withActions = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        _headerPreviewFrame(context, header, 'Área de conteúdo da página'),
      ],
    );
  }
}
