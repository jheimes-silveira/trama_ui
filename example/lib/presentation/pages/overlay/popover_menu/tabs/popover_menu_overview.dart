import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

List<Widget> _buildMenuGroups({ValueChanged<String>? onSelect}) => [
  TrItemGroup(
    children: [
      TrItem(
        prefix: const TrIcon(TrIcons.fileText, size: 16),
        title: const Text('Editar'),
        onPress: () => onSelect?.call('Editar'),
      ),
      TrItem(
        prefix: const TrIcon(TrIcons.copy, size: 16),
        title: const Text('Duplicar'),
        onPress: () => onSelect?.call('Duplicar'),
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

/// Aba Visão Geral da documentação de `TrPopoverMenu`.
final class PopoverMenuOverview extends ComponentOverviewTab<TrPopoverMenu> {
  /// Cria uma [PopoverMenuOverview].
  const PopoverMenuOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _PopoverMenuPlayground();

  @override
  List<DocumentationDoAndDont<TrPopoverMenu>> get usageDoAndDont => [
    DocumentationDoAndDont<TrPopoverMenu>(
      type: DoAndDontType.do_,
      title: 'Use TrItemGroup para separar grupos lógicos de ações',
      description:
          'Agrupar ações comuns separadas das destrutivas melhora a escaneabilidade '
          'e previne cliques acidentais.',
      example: DocumentationExample<TrPopoverMenu>(
        title: 'Menu com grupos semânticos',
        description: 'Clique no botão para abrir as ações agrupadas.',
        componentBuilder: (context) => TrPopoverMenu(
          menu: _buildMenuGroups(),
          builder: (ctx, ctrl, _) => TrButton(
            variant: TrButtonVariant.outline,
            onPressed: ctrl.toggle,
            child: const Text('Ações'),
          ),
        ),
        contextBuilder: (context, component) => component,
      ),
    ),
    DocumentationDoAndDont<TrPopoverMenu>(
      type: DoAndDontType.do_,
      title: 'Use builder para acionar controller.toggle() diretamente',
      description:
          'Evita criar um TrPopoverController manual quando o gatilho apenas '
          'alterna a abertura do menu.',
      code: '''
TrPopoverMenu(
  menu: actionGroups,
  builder: (ctx, ctrl, _) => TrButton(variant: TrButtonVariant.outline, 
    onPressed: ctrl.toggle,
    child: const Text('Mais opções'),
  ),
)''',
    ),
    DocumentationDoAndDont<TrPopoverMenu>(
      type: DoAndDontType.do_,
      title: 'Alinhe o menu à borda direita em botões de cabeçalho',
      description:
          'Use targetAnchor: bottomEnd e followerAnchor: topEnd para manter '
          'o menu alinhado ao canto do botão.',
      code: '''
TrPopoverMenu(
  targetAnchor: AlignmentDirectional.bottomEnd,
  followerAnchor: AlignmentDirectional.topEnd,
  menu: profileMenuGroups,
  builder: _buildAvatarButton,
)''',
    ),
    DocumentationDoAndDont<TrPopoverMenu>(
      type: DoAndDontType.dont_,
      title: 'Não omita tanto builder quanto child',
      description:
          'O construtor exige ao menos builder ou child como gatilho (assert).',
      code: '''
// Incorreto: dispara assert
TrPopoverMenu(menu: groups)''',
    ),
    DocumentationDoAndDont<TrPopoverMenu>(
      type: DoAndDontType.dont_,
      title: 'Não use TrPopoverMenu para conteúdo livre (prefira TrPopover)',
      description:
          'TrPopoverMenu é otimizado para listas de TrItemGroup/TrItem; para '
          'formulários ou cards, use TrPopover.',
      code: '''
// Para formulários ou cards flutuantes, use TrPopover.''',
    ),
    DocumentationDoAndDont<TrPopoverMenu>(
      type: DoAndDontType.dont_,
      title: 'Não crie menus muito extensos sem maxHeight',
      description:
          'Configure TrPopoverMenuStyle.maxHeight quando a lista puder crescer '
          'além da altura visível da tela.',
      code: '''
TrPopoverMenu(
  style: TrPopoverMenuStyle.inherit(ds).copyWith(maxHeight: 280),
  menu: manyGroups,
  builder: _buildTrigger,
)''',
    ),
  ];

  @override
  List<DocumentationExample<TrPopoverMenu>> get realExamples => [
    DocumentationExample<TrPopoverMenu>(
      title: 'Cabeçalho — Menu da conta do usuário',
      description: 'Acesso rápido a perfil, preferências e encerrar sessão.',
      componentBuilder: (context) => TrPopoverMenu(
        targetAnchor: AlignmentDirectional.bottomEnd,
        followerAnchor: AlignmentDirectional.topEnd,
        menu: [
          TrItemGroup(
            children: [
              TrItem(
                prefix: const TrIcon(TrIcons.user, size: 16),
                title: const Text('Meu perfil'),
                onPress: () {},
              ),
              TrItem(
                prefix: const TrIcon(TrIcons.fileText, size: 16),
                title: const Text('Preferências'),
                onPress: () {},
              ),
            ],
          ),
          TrItemGroup(
            children: [
              TrItem(
                prefix: const TrIcon(TrIcons.close, size: 16),
                title: const Text('Sair'),
                onPress: () {},
              ),
            ],
          ),
        ],
        builder: (ctx, ctrl, _) => TrButton(
          variant: TrButtonVariant.outline,
          onPressed: ctrl.toggle,
          child: const Text('Conta'),
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrPopoverMenu>(
      title: 'Linha de tabela — Menu de overflow',
      description: 'Agrupa ações secundárias da linha sem poluir a coluna.',
      componentBuilder: (context) => TrPopoverMenu(
        menu: _buildMenuGroups(),
        builder: (ctx, ctrl, _) => TrButton(
          variant: TrButtonVariant.ghost,
          onPressed: ctrl.toggle,
          child: const Text('Opções'),
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
    DocumentationExample<TrPopoverMenu>(
      title: 'Barra de ferramentas — Exportar relatório',
      description: 'Seleciona formato de exportação em um único clique.',
      componentBuilder: (context) => TrPopoverMenu(
        menu: [
          TrItemGroup(
            children: [
              TrItem(
                prefix: const TrIcon(TrIcons.fileText, size: 16),
                title: const Text('Exportar PDF'),
                onPress: () {},
              ),
              TrItem(
                prefix: const TrIcon(TrIcons.download, size: 16),
                title: const Text('Exportar CSV'),
                onPress: () {},
              ),
            ],
          ),
        ],
        builder: (ctx, ctrl, _) => TrButton(
          variant: TrButtonVariant.primary,
          onPressed: ctrl.toggle,
          child: const Text('Exportar'),
        ),
      ),
      contextBuilder: (context, component) => component,
    ),
  ];
}

class _PopoverMenuPlayground extends StatefulWidget {
  const _PopoverMenuPlayground();

  @override
  State<_PopoverMenuPlayground> createState() => _PopoverMenuPlaygroundState();
}

class _PopoverMenuPlaygroundState extends State<_PopoverMenuPlayground> {
  bool _closeOnSelect = true;
  String _lastAction = 'Nenhuma ação';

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
            TrPopoverMenu(
              closeOnSelect: _closeOnSelect,
              menu: _buildMenuGroups(
                onSelect: (action) => setState(() => _lastAction = action),
              ),
              builder: (ctx, ctrl, _) => TrButton(
                variant: TrButtonVariant.primary,
                onPressed: ctrl.toggle,
                child: const Text('Abrir menu'),
              ),
            ),
            ChoiceChip(
              label: const Text('closeOnSelect'),
              selected: _closeOnSelect,
              onSelected: (v) => setState(() => _closeOnSelect = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Última seleção: $_lastAction',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
