import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrTile`.
final class TileOverview extends ComponentOverviewTab<TrTile> {
  /// Cria uma [TileOverview].
  const TileOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _TilePlayground();

  @override
  List<DocumentationDoAndDont<TrTile>> get usageDoAndDont => [
    DocumentationDoAndDont<TrTile>(
      type: DoAndDontType.do_,
      title: 'Use prefix e suffix para dar contexto rápido à ação',
      description:
          'Um ícone inicial identifica a categoria e o chevron ou controle no '
          'final sinaliza navegação ou ação direta.',
      example: DocumentationExample<TrTile>(
        title: 'Linha de configuração clara',
        description: 'Ícone de domínio, título, subtítulo e chevron.',
        componentBuilder: (context) => TrTile(
          prefix: const TrIcon(TrIcons.account),
          title: const Text('Autenticação em dois fatores'),
          subtitle: const Text('Proteja o acesso com código TOTP'),
          details: const Text('Ativo'),
          suffix: const TrIcon(TrIcons.chevronRight),
          onPress: () {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrTile>(
      type: DoAndDontType.do_,
      title: 'Use details para metadados curtos antes do suffix',
      description:
          'Valores como idioma atual, contagem ou status ficam alinhados à '
          'direita sem poluir o subtítulo.',
      example: DocumentationExample<TrTile>(
        title: 'Metadado curto à direita',
        description: 'Valor atual exibido em details.',
        componentBuilder: (context) => TrTile(
          prefix: const TrIcon(TrIcons.tune),
          title: const Text('Idioma da interface'),
          details: const Text('Português (BR)'),
          suffix: const TrIcon(TrIcons.chevronRight),
          onPress: () {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrTile>(
      type: DoAndDontType.do_,
      title: 'Omita onPress quando a linha for apenas informativa',
      description:
          'Sem onPress e onLongPress, o TrTile não envolve o conteúdo em '
          'TrTappable, evitando feedback de clique enganoso.',
      example: DocumentationExample<TrTile>(
        title: 'Tile informativo somente leitura',
        description: 'Exibe a versão do aplicativo sem ação de toque.',
        componentBuilder: (context) => const TrTile(
          prefix: TrIcon(TrIcons.info),
          title: Text('Versão do sistema'),
          details: Text('2.14.0'),
        ),
      ),
    ),
    DocumentationDoAndDont<TrTile>(
      type: DoAndDontType.dont_,
      title: 'Não sobrecarregue o tile com múltiplos parágrafos',
      description:
          'Mantenha title conciso e subtitle em uma ou duas linhas curtas; '
          'conteúdos extensos pertencem a um TrCard ou página de detalhe.',
      code: '''
// Evite textos longos dentro de TrTile:
TrTile(
  title: const Text('Política completa de privacidade e retenção de dados...'),
  subtitle: const Text('Parágrafo extenso com múltiplas cláusulas...'),
)''',
    ),
    DocumentationDoAndDont<TrTile>(
      type: DoAndDontType.dont_,
      title: 'Não empilhe vários TrTile isolados sem TrTileGroup',
      description:
          'Quando itens pertencem à mesma seção, agrupe-os em TrTileGroup '
          'para compartilhar borda externa e divisores consistentes.',
      code: '''
// Prefira TrTileGroup em vez de Column com vários TrTile soltos:
TrTileGroup(
  children: [
    TrTile(title: const Text('Perfil'), onPress: () {}),
    TrTile(title: const Text('Segurança'), onPress: () {}),
  ],
)''',
    ),
    DocumentationDoAndDont<TrTile>(
      type: DoAndDontType.dont_,
      title: 'Não use enabled: false para ocultar informações sensíveis',
      description:
          'O estado desabilitado apenas bloqueia interação e reduz contraste; '
          'se o usuário não deve ver a opção, não renderize o tile.',
      code: '''
// Em vez de desabilitar ação restrita, omita-a condicionalmente:
if (canManageBilling)
  TrTile(title: const Text('Faturamento'), onPress: openBilling),''',
    ),
  ];

  @override
  List<DocumentationExample<TrTile>> get realExamples => [
    DocumentationExample<TrTile>(
      title: 'Configurações — Acesso e Segurança',
      description:
          'Linha de navegação com ícone, descrição e status atual à direita.',
      componentBuilder: (context) => TrTile(
        prefix: const TrIcon(TrIcons.visibility),
        title: const Text('Chaves de API'),
        subtitle: const Text('Gerencie tokens de integração do workspace'),
        details: const Text('3 ativas'),
        suffix: const TrIcon(TrIcons.chevronRight),
        onPress: () {},
      ),
    ),
    DocumentationExample<TrTile>(
      title: 'Seleção de Plano — Item Selecionado',
      description:
          'Tile com selected: true destacando a opção ativa com borda e fundo '
          'de seleção.',
      componentBuilder: (context) => TrTile(
        prefix: const TrIcon(TrIcons.checkCircle),
        title: const Text('Plano Equipe'),
        subtitle: const Text('Até 25 membros • Suporte prioritário'),
        details: const Text('R\$ 149/mês'),
        selected: true,
        onPress: () {},
      ),
    ),
    DocumentationExample<TrTile>(
      title: 'Conta — Ação Temporariamente Indisponível',
      description:
          'Tile desabilitado mantendo contexto visível enquanto aguarda '
          'pré-requisito.',
      componentBuilder: (context) => TrTile(
        prefix: const TrIcon(TrIcons.download),
        title: const Text('Exportar relatório fiscal'),
        subtitle: const Text('Disponível após o fechamento do mês'),
        enabled: false,
        suffix: const TrIcon(TrIcons.chevronRight),
        onPress: () {},
      ),
    ),
  ];
}

class _TilePlayground extends StatefulWidget {
  const _TilePlayground();

  @override
  State<_TilePlayground> createState() => _TilePlaygroundState();
}

class _TilePlaygroundState extends State<_TilePlayground> {
  bool _selected = false;
  bool _enabled = true;
  bool _showSubtitle = true;
  bool _showDetails = true;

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
              label: const Text('Selecionado'),
              selected: _selected,
              onSelected: (v) => setState(() => _selected = v),
            ),
            FilterChip(
              label: const Text('Habilitado'),
              selected: _enabled,
              onSelected: (v) => setState(() => _enabled = v),
            ),
            FilterChip(
              label: const Text('Subtítulo'),
              selected: _showSubtitle,
              onSelected: (v) => setState(() => _showSubtitle = v),
            ),
            FilterChip(
              label: const Text('Detalhes'),
              selected: _showDetails,
              onSelected: (v) => setState(() => _showDetails = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrTile(
          prefix: const TrIcon(TrIcons.bell),
          title: const Text('Notificações por e-mail'),
          subtitle: _showSubtitle
              ? const Text('Receba alertas de aprovação e menções')
              : null,
          details: _showDetails ? const Text('Diário') : null,
          suffix: const TrIcon(TrIcons.chevronRight),
          selected: _selected,
          enabled: _enabled,
          onPress: () => setState(() => _selected = !_selected),
        ),
      ],
    );
  }
}
