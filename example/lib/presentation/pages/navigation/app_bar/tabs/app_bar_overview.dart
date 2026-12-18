import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _screenFrame(BuildContext context, TrHeader header, String bodyText) {
  final ds = TrTheme.of(context);
  return Container(
    decoration: BoxDecoration(
      borderRadius: ds.borderRadius.md,
      border: Border.all(color: ds.colors.outlineVariant),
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
            bodyText,
            style: ds.typography.bodySmall.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    ),
  );
}

/// Aba Visão Geral da documentação de `TrHeader` (App Bar).
final class AppBarOverview extends ComponentOverviewTab<TrHeader> {
  /// Cria uma [AppBarOverview].
  const AppBarOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _AppBarPlayground();

  @override
  List<DocumentationDoAndDont<TrHeader>> get usageDoAndDont => [
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.do_,
      title: 'Use TrHeader para telas raiz e TrHeader.nested para subtelas',
      description:
          'O construtor padrão alinha o título à esquerda para navegação raiz; '
          'TrHeader.nested centraliza o título com botão de voltar.',
      example: DocumentationExample<TrHeader>(
        title: 'Cabeçalho aninhado com voltar',
        description: 'Padrão para telas de edição ou detalhe.',
        componentBuilder: (_) => TrHeader.nested(
          title: const Text('Editar cliente'),
          prefixes: [TrHeaderAction.back(onPress: () {})],
          suffixes: [
            TrHeaderAction(
              icon: TrIcons.check,
              onPress: () {},
              semanticsLabel: 'Salvar',
            ),
          ],
        ),
        contextBuilder: (context, component) =>
            _screenFrame(context, component, 'Formulário de dados cadastrais'),
      ),
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.do_,
      title: 'Mantenha títulos curtos e objetivos',
      description:
          'O título usa ellipsis em uma linha; títulos concisos evitam '
          'truncamento prematuro em telas estreitas.',
      example: DocumentationExample<TrHeader>(
        title: 'Título conciso',
        description: 'Fácil leitura em mobile e desktop.',
        componentBuilder: (_) => TrHeader(
          title: const Text('Pedidos'),
          suffixes: [
            TrHeaderAction(
              icon: TrIcons.search,
              onPress: () {},
              semanticsLabel: 'Buscar pedidos',
            ),
          ],
        ),
        contextBuilder: (context, component) =>
            _screenFrame(context, component, 'Lista de pedidos recentes'),
      ),
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.do_,
      title: 'Ative safeAreaTop quando o cabeçalho encostar no topo da tela',
      description:
          'Em telas mobile sem Scaffold gerenciando a status bar, safeAreaTop '
          'evita sobreposição com o entalhe do dispositivo.',
      code: '''
TrHeader(
  title: const Text('Relatórios'),
  safeAreaTop: true,
  suffixes: [
    TrHeaderAction(icon: TrIcons.download, onPress: _export, semanticsLabel: 'Exportar'),
  ],
)''',
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.dont_,
      title: 'Não sobrecarregue suffixes com mais de 3 ações simultâneas',
      description:
          'Excesso de ícones comprime o título. Agrupe ações secundárias em '
          'um menu de mais opções.',
      code: '''
// Evite 5 ícones diretos no header:
suffixes: [
  TrHeaderAction(icon: TrIcons.search, onPress: _search, semanticsLabel: 'Buscar'),
  TrHeaderAction(icon: TrIcons.moreVertical, onPress: _openMenu, semanticsLabel: 'Mais opções'),
]''',
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.dont_,
      title: 'Não use TrHeader.nested sem ação de retorno quando houver pilha',
      description:
          'Telas aninhadas precisam de um caminho explícito de volta via '
          'TrHeaderAction.back.',
      code: '''
// Prefira sempre incluir o prefixo de voltar em telas filhas:
TrHeader.nested(
  title: const Text('Detalhes da fatura'),
  prefixes: [TrHeaderAction.back(onPress: () => Navigator.pop(context))],
)''',
    ),
    DocumentationDoAndDont<TrHeader>(
      type: DoAndDontType.dont_,
      title: 'Não coloque cores fixas ignorando TrHeaderStyle',
      description:
          'Personalize via TrHeaderStyle.inherit(theme).copyWith(...) para '
          'manter consistência nos temas claro e escuro.',
      code: '''
final ds = TrTheme.of(context);
TrHeader(
  title: const Text('Painel'),
  style: TrHeaderStyle.inherit(ds).copyWith(backgroundColor: ds.colors.surface),
)''',
    ),
  ];

  @override
  List<DocumentationExample<TrHeader>> get realExamples => [
    DocumentationExample<TrHeader>(
      title: 'Listagem de Clientes — Cabeçalho Raiz',
      description: 'Título à esquerda com ações de busca e menu de opções.',
      componentBuilder: (_) => TrHeader(
        title: const Text('Clientes'),
        suffixes: [
          TrHeaderAction(
            icon: TrIcons.search,
            onPress: () {},
            semanticsLabel: 'Buscar clientes',
          ),
          TrHeaderAction(
            icon: TrIcons.moreVertical,
            onPress: () {},
            semanticsLabel: 'Mais opções',
          ),
        ],
      ),
      contextBuilder: (context, component) =>
          _screenFrame(context, component, '128 clientes ativos na carteira'),
    ),
    DocumentationExample<TrHeader>(
      title: 'Edição de Registro — Cabeçalho Aninhado',
      description: 'Botão voltar à esquerda, título central e ação de salvar.',
      componentBuilder: (_) => TrHeader.nested(
        title: const Text('Editar cliente'),
        prefixes: [TrHeaderAction.back(onPress: () {})],
        suffixes: [
          TrHeaderAction(
            icon: TrIcons.check,
            onPress: () {},
            semanticsLabel: 'Salvar alterações',
          ),
        ],
      ),
      contextBuilder: (context, component) => _screenFrame(
        context,
        component,
        'Campos de nome, documento e e-mail',
      ),
    ),
    DocumentationExample<TrHeader>(
      title: 'Configurações — Cabeçalho Minimalista',
      description: 'Apenas título, sem ações auxiliares.',
      componentBuilder: (_) => TrHeader(title: const Text('Configurações')),
      contextBuilder: (context, component) => _screenFrame(
        context,
        component,
        'Preferências de tema e notificações',
      ),
    ),
  ];
}

class _AppBarPlayground extends StatefulWidget {
  const _AppBarPlayground();

  @override
  State<_AppBarPlayground> createState() => _AppBarPlaygroundState();
}

class _AppBarPlaygroundState extends State<_AppBarPlayground> {
  bool _nested = false;
  bool _showSuffixes = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final suffixes = _showSuffixes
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
            title: const Text('Detalhes do Pedido'),
            prefixes: [TrHeaderAction.back(onPress: () {})],
            suffixes: suffixes,
          )
        : TrHeader(title: const Text('Pedidos'), suffixes: suffixes);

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
              label: const Text('Ações de sufixo'),
              selected: _showSuffixes,
              onSelected: (v) => setState(() => _showSuffixes = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        _screenFrame(context, header, 'Pré-visualização do corpo da tela'),
      ],
    );
  }
}
