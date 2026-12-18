import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrTileGroup`.
final class TileGroupOverview extends ComponentOverviewTab<TrTileGroup> {
  /// Cria uma [TileGroupOverview].
  const TileGroupOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _TileGroupPlayground();

  @override
  List<DocumentationDoAndDont<TrTileGroup>> get usageDoAndDont => [
    DocumentationDoAndDont<TrTileGroup>(
      type: DoAndDontType.do_,
      title: 'Agrupe itens da mesma categoria com label e description',
      description:
          'Dar um título de seção claro reduz a carga cognitiva em telas de '
          'configurações extensas.',
      example: DocumentationExample<TrTileGroup>(
        title: 'Seção de segurança',
        description: 'Label acima e descrição explicativa abaixo.',
        componentBuilder: (context) => TrTileGroup(
          label: const Text('Segurança'),
          description: const Text('Alterações entram em vigor imediatamente.'),
          children: [
            TrTile(
              prefix: const TrIcon(TrIcons.visibility),
              title: const Text('Alterar senha'),
              suffix: const TrIcon(TrIcons.chevronRight),
              onPress: () {},
            ),
            TrTile(
              prefix: const TrIcon(TrIcons.account),
              title: const Text('Verificação em 2 etapas'),
              details: const Text('Ativo'),
              suffix: const TrIcon(TrIcons.chevronRight),
              onPress: () {},
            ),
          ],
        ),
      ),
    ),
    DocumentationDoAndDont<TrTileGroup>(
      type: DoAndDontType.do_,
      title: 'Use maxHeight para listas longas dentro de modais ou painéis',
      description:
          'Quando maxHeight é informado, o grupo alterna automaticamente para '
          'ListView.separated com rolagem contida.',
      example: DocumentationExample<TrTileGroup>(
        title: 'Grupo rolável com maxHeight',
        description: 'Limita a altura a 140px sem estourar o contêiner.',
        componentBuilder: (context) => TrTileGroup(
          label: const Text('Membros do workspace'),
          maxHeight: 140,
          children: [
            TrTile(
              title: const Text('Ana Souza'),
              details: const Text('Admin'),
              onPress: () {},
            ),
            TrTile(
              title: const Text('Bruno Lima'),
              details: const Text('Editor'),
              onPress: () {},
            ),
            TrTile(
              title: const Text('Carla Dias'),
              details: const Text('Viewer'),
              onPress: () {},
            ),
            TrTile(
              title: const Text('Diego Melo'),
              details: const Text('Editor'),
              onPress: () {},
            ),
          ],
        ),
      ),
    ),
    DocumentationDoAndDont<TrTileGroup>(
      type: DoAndDontType.do_,
      title: 'Use error para destacar falhas de validação do grupo',
      description:
          'O parâmetro error substitui description e altera a borda externa '
          'para errorBorderColor automaticamente.',
      example: DocumentationExample<TrTileGroup>(
        title: 'Grupo com mensagem de erro',
        description: 'Borda vermelha e texto de orientação.',
        componentBuilder: (context) => TrTileGroup(
          label: const Text('Documentos obrigatórios'),
          error: const Text(
            'Envie o comprovante de residência para continuar.',
          ),
          children: [
            TrTile(
              title: const Text('RG ou CNH'),
              details: const Text('Enviado'),
              onPress: () {},
            ),
            TrTile(
              title: const Text('Comprovante de residência'),
              details: const Text('Pendente'),
              onPress: () {},
            ),
          ],
        ),
      ),
    ),
    DocumentationDoAndDont<TrTileGroup>(
      type: DoAndDontType.dont_,
      title: 'Não insira TrDivider manualmente dentro de children',
      description:
          'TrTileGroup já insere N - 1 divisores automaticamente quando '
          'showDividers é true; adicionar manualmente duplica linhas.',
      code: '''
// Incorreto:
TrTileGroup(
  children: [
    TrTile(title: const Text('Item A')),
    const TrDivider(), // Duplicado!
    TrTile(title: const Text('Item B')),
  ],
)''',
    ),
    DocumentationDoAndDont<TrTileGroup>(
      type: DoAndDontType.dont_,
      title: 'Não passe maxHeight <= 0',
      description:
          'maxHeight possui assert exigindo valor estritamente positivo '
          'quando especificado.',
      code: '''
// Incorreto: dispara assert
TrTileGroup(
  maxHeight: 0,
  children: [...],
)''',
    ),
    DocumentationDoAndDont<TrTileGroup>(
      type: DoAndDontType.dont_,
      title: 'Não use TrTileGroup para seleção exclusiva ou múltipla',
      description:
          'Para listas selecionáveis com estado gerenciado, use '
          'TrSelectTileGroup em vez de controlar seleção manual em TrTileGroup.',
      code: '''
// Prefira TrSelectTileGroup<T> para grupos de seleção:
TrSelectTileGroup<String>(
  values: selected,
  onChanged: (v) => setState(() => selected = v),
  children: [...],
)''',
    ),
  ];

  @override
  List<DocumentationExample<TrTileGroup>> get realExamples => [
    DocumentationExample<TrTileGroup>(
      title: 'Preferências da Conta — Seção de Configurações',
      description: 'Agrupamento padrão com divisores entre itens de navegação.',
      componentBuilder: (context) => TrTileGroup(
        label: const Text('Conta'),
        children: [
          TrTile(
            prefix: const TrIcon(TrIcons.user),
            title: const Text('Informações pessoais'),
            subtitle: const Text('Nome, e-mail e telefone'),
            suffix: const TrIcon(TrIcons.chevronRight),
            onPress: () {},
          ),
          TrTile(
            prefix: const TrIcon(TrIcons.tune),
            title: const Text('Idioma e região'),
            details: const Text('pt-BR'),
            suffix: const TrIcon(TrIcons.chevronRight),
            onPress: () {},
          ),
          TrTile(
            prefix: const TrIcon(TrIcons.bell),
            title: const Text('Notificações'),
            details: const Text('Personalizado'),
            suffix: const TrIcon(TrIcons.chevronRight),
            onPress: () {},
          ),
        ],
      ),
    ),
    DocumentationExample<TrTileGroup>(
      title: 'Logs Recentes — Lista com Altura Limitada',
      description:
          'Usa maxHeight para manter o painel compacto com rolagem interna.',
      componentBuilder: (context) => TrTileGroup(
        label: const Text('Últimos acessos'),
        maxHeight: 150,
        children: [
          const TrTile(title: Text('Chrome • macOS'), details: Text('Agora')),
          const TrTile(title: Text('Safari • iOS'), details: Text('Há 2h')),
          const TrTile(title: Text('Edge • Windows'), details: Text('Ontem')),
          const TrTile(title: Text('Firefox • Linux'), details: Text('Há 4d')),
        ],
      ),
    ),
    DocumentationExample<TrTileGroup>(
      title: 'Checklist de Onboarding — Sem Divisores',
      description: 'showDividers: false cria uma lista visualmente mais leve.',
      componentBuilder: (context) => TrTileGroup(
        label: const Text('Primeiros passos'),
        showDividers: false,
        children: [
          TrTile(
            prefix: const TrIcon(TrIcons.checkCircle),
            title: const Text('Criar organização'),
            onPress: () {},
          ),
          TrTile(
            prefix: const TrIcon(TrIcons.add),
            title: const Text('Convidar equipe'),
            onPress: () {},
          ),
        ],
      ),
    ),
  ];
}

class _TileGroupPlayground extends StatefulWidget {
  const _TileGroupPlayground();

  @override
  State<_TileGroupPlayground> createState() => _TileGroupPlaygroundState();
}

class _TileGroupPlaygroundState extends State<_TileGroupPlayground> {
  bool _showDividers = true;
  bool _showError = false;
  bool _limitHeight = false;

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
              label: const Text('Divisores'),
              selected: _showDividers,
              onSelected: (v) => setState(() => _showDividers = v),
            ),
            FilterChip(
              label: const Text('Erro'),
              selected: _showError,
              onSelected: (v) => setState(() => _showError = v),
            ),
            FilterChip(
              label: const Text('maxHeight: 130'),
              selected: _limitHeight,
              onSelected: (v) => setState(() => _limitHeight = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrTileGroup(
          label: const Text('Configurações do workspace'),
          description: const Text('Aplicado a todos os membros da equipe.'),
          error: _showError
              ? const Text('Complete os campos pendentes antes de salvar.')
              : null,
          showDividers: _showDividers,
          maxHeight: _limitHeight ? 130 : null,
          children: [
            TrTile(
              prefix: const TrIcon(TrIcons.user),
              title: const Text('Perfil da empresa'),
              suffix: const TrIcon(TrIcons.chevronRight),
              onPress: () {},
            ),
            TrTile(
              prefix: const TrIcon(TrIcons.account),
              title: const Text('Permissões e papéis'),
              suffix: const TrIcon(TrIcons.chevronRight),
              onPress: () {},
            ),
            TrTile(
              prefix: const TrIcon(TrIcons.bell),
              title: const Text('Webhooks e alertas'),
              suffix: const TrIcon(TrIcons.chevronRight),
              onPress: () {},
            ),
          ],
        ),
      ],
    );
  }
}
