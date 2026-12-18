import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _targetCard(
  BuildContext context, {
  required String title,
  required String subtitle,
  TrIconData icon = TrIcons.fileText,
}) {
  final ds = TrTheme.of(context);
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(ds.spacing.md),
    decoration: BoxDecoration(
      color: ds.colors.surface,
      border: Border.all(color: ds.colors.outlineVariant),
      borderRadius: ds.borderRadius.md,
    ),
    child: Row(
      children: [
        TrIcon(icon, size: 20, color: ds.colors.primary),
        SizedBox(width: ds.spacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: ds.typography.labelLarge.copyWith(
                  color: ds.colors.onSurface,
                ),
              ),
              SizedBox(height: ds.spacing.xxs),
              Text(
                subtitle,
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

List<Widget> _sampleMenu({ValueChanged<String>? onSelect}) {
  return [
    TrItemGroup(
      children: [
        TrItem(
          prefix: const TrIcon(TrIcons.copy, size: 16),
          title: const Text('Duplicar'),
          onPress: () => onSelect?.call('Duplicar'),
        ),
        TrItem(
          prefix: const TrIcon(TrIcons.fileText, size: 16),
          title: const Text('Renomear'),
          onPress: () => onSelect?.call('Renomear'),
        ),
      ],
    ),
    TrItemGroup(
      children: [
        TrItem(
          prefix: const TrIcon(TrIcons.error, size: 16),
          title: const Text('Excluir'),
          onPress: () => onSelect?.call('Excluir'),
        ),
      ],
    ),
  ];
}

/// Aba Visão Geral da documentação de `TrContextMenu`.
final class ContextMenuOverview extends ComponentOverviewTab<TrContextMenu> {
  /// Cria uma [ContextMenuOverview].
  const ContextMenuOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _ContextMenuPlayground();

  @override
  List<DocumentationDoAndDont<TrContextMenu>> get usageDoAndDont => [
    DocumentationDoAndDont<TrContextMenu>(
      type: DoAndDontType.do_,
      title: 'Agrupe ações relacionadas com TrItemGroup',
      description:
          'Separar ações de edição das ações destrutivas em grupos distintos '
          'reduz cliques acidentais e facilita a varredura visual.',
      example: DocumentationExample<TrContextMenu>(
        title: 'Menu com grupos semânticos',
        description: 'Clique com o botão direito ou pressione e segure o card.',
        componentBuilder: (context) => TrContextMenu(
          menu: _sampleMenu(),
          child: _targetCard(
            context,
            title: 'Relatório_Q4.pdf',
            subtitle: 'Clique direito ou toque longo para ações',
          ),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrContextMenu>(
      type: DoAndDontType.do_,
      title: 'Mantenha closeOnSelect habilitado para ações diretas',
      description:
          'Ao executar uma ação como Copiar ou Renomear, fechar o menu '
          'automaticamente devolve o foco ao conteúdo.',
      code: '''
TrContextMenu(
  closeOnSelect: true,
  menu: [
    TrItemGroup(
      children: [
        TrItem(title: const Text('Copiar link'), onPress: _copyLink),
      ],
    ),
  ],
  child: FileRow(file: file),
)''',
    ),
    DocumentationDoAndDont<TrContextMenu>(
      type: DoAndDontType.do_,
      title: 'Ofereça também um gatilho visível para ações críticas',
      description:
          'Menus de contexto são aceleradores; usuários em touch ou iniciantes '
          'podem não descobrir o clique direito sem um botão de ações.',
      code: '''
// Combine TrContextMenu na linha com um TrPopoverMenu no botão "⋮"
TrContextMenu(
  menu: rowActions,
  child: Row(
    children: [Expanded(child: rowContent), OverflowMenuButton(menu: rowActions)],
  ),
)''',
    ),
    DocumentationDoAndDont<TrContextMenu>(
      type: DoAndDontType.dont_,
      title: 'Não esconda ações primárias exclusivamente no menu de contexto',
      description:
          'Ações essenciais do fluxo (como Salvar ou Enviar) devem estar '
          'visíveis na interface, não apenas sob clique secundário.',
      code: '''
// Evite deixar a única forma de enviar um formulário no menu de contexto.''',
    ),
    DocumentationDoAndDont<TrContextMenu>(
      type: DoAndDontType.dont_,
      title: 'Não coloque listas extensas sem definir maxHeight no estilo',
      description:
          'Menus muito longos podem extrapolar a altura da viewport; limite '
          'a quantidade de itens ou configure TrContextMenuStyle.maxHeight.',
      code: '''
TrContextMenu(
  style: TrContextMenuStyle.inherit(ds).copyWith(maxHeight: 280),
  menu: manyGroups,
  child: targetWidget,
)''',
    ),
    DocumentationDoAndDont<TrContextMenu>(
      type: DoAndDontType.dont_,
      title: 'Não desative dismissOnEscape nem dismissOnTapOutside sem motivo',
      description:
          'Bloquear os fechamentos padrão prende o usuário em uma superfície '
          'flutuante inesperada.',
      code: '''
// Incorreto: dificulta sair do menu
TrContextMenu(
  dismissOnEscape: false,
  dismissOnTapOutside: false,
  menu: items,
  child: target,
)''',
    ),
  ];

  @override
  List<DocumentationExample<TrContextMenu>> get realExamples => [
    DocumentationExample<TrContextMenu>(
      title: 'Gerenciador de Arquivos — Ações sobre documento',
      description: 'Clique direito ou toque longo no item para duplicar, renomear ou excluir.',
      componentBuilder: (context) => TrContextMenu(
        menu: _sampleMenu(),
        child: _targetCard(
          context,
          title: 'Proposta_Comercial_2026.pdf',
          subtitle: '2,4 MB • Atualizado há 12 min',
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrContextMenu>(
      title: 'Quadro Kanban — Card de tarefa',
      description:
          'Acelera movimentação e atribuição de responsável direto no card.',
      componentBuilder: (context) => TrContextMenu(
        menu: [
          TrItemGroup(
            children: [
              TrItem(
                prefix: const TrIcon(TrIcons.user, size: 16),
                title: const Text('Atribuir a mim'),
                onPress: () {},
              ),
              TrItem(
                prefix: const TrIcon(TrIcons.tag, size: 16),
                title: const Text('Alterar prioridade'),
                onPress: () {},
              ),
            ],
          ),
        ],
        child: _targetCard(
          context,
          title: 'TR-418 • Revisar tokens de overlay',
          subtitle: 'Em andamento • Sprint 14',
          icon: TrIcons.checkCircle,
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrContextMenu>(
      title: 'Editor de Canvas — Camada selecionada',
      description:
          'Ações de ordenação e bloqueio de camadas via clique secundário.',
      componentBuilder: (context) => TrContextMenu(
        menu: [
          TrItemGroup(
            children: [
              TrItem(
                prefix: const TrIcon(TrIcons.copy, size: 16),
                title: const Text('Copiar estilo'),
                onPress: () {},
              ),
              TrItem(
                prefix: const TrIcon(TrIcons.warning, size: 16),
                title: const Text('Bloquear camada'),
                onPress: () {},
              ),
            ],
          ),
        ],
        child: _targetCard(
          context,
          title: 'Frame / Header Desktop',
          subtitle: '1440 × 72 • Visível',
          icon: TrIcons.palette,
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
  ];
}

class _ContextMenuPlayground extends StatefulWidget {
  const _ContextMenuPlayground();

  @override
  State<_ContextMenuPlayground> createState() => _ContextMenuPlaygroundState();
}

class _ContextMenuPlaygroundState extends State<_ContextMenuPlayground> {
  String _lastAction = 'Nenhuma ação executada';
  bool _closeOnSelect = true;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.sm,
          runSpacing: ds.spacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            ChoiceChip(
              label: const Text('Fechar ao selecionar'),
              selected: _closeOnSelect,
              onSelected: (v) => setState(() => _closeOnSelect = v),
            ),
            Text(
              'Última ação: $_lastAction',
              style: ds.typography.bodySmall.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrContextMenu(
          closeOnSelect: _closeOnSelect,
          menu: _sampleMenu(
            onSelect: (action) => setState(() => _lastAction = action),
          ),
          child: _targetCard(
            context,
            title: 'Área interativa',
            subtitle: 'Clique com o botão direito (desktop/web) ou pressione e segure (touch).',
          ),
        ),
      ],
    );
  }
}
