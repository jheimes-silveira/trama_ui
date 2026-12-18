import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrEmptyState`.
final class EmptyStateOverview extends ComponentOverviewTab<TrEmptyState> {
  /// Cria uma [EmptyStateOverview].
  const EmptyStateOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) => const _EmptyStatePlayground();

  @override
  List<DocumentationDoAndDont<TrEmptyState>> get usageDoAndDont => [
    DocumentationDoAndDont<TrEmptyState>(
      type: DoAndDontType.do_,
      title: 'Explique o motivo da ausência de dados e o próximo passo',
      description:
          'Combine um título direto com uma descrição que ajude o usuário a '
          'entender como preencher a tela ou ajustar filtros.',
      example: DocumentationExample<TrEmptyState>(
        title: 'Orientação clara em busca vazia',
        description: 'Sugere revisar os filtros ou limpar o termo buscado.',
        componentBuilder: (_) => const TrEmptyState(
          icon: TrIcons.search,
          iconSize: 48,
          title: 'Nenhum pedido encontrado',
          description: 'Tente ajustar o período selecionado ou buscar por outro número de pedido.',
        ),
      ),
    ),
    DocumentationDoAndDont<TrEmptyState>(
      type: DoAndDontType.do_,
      title: 'Ajuste iconSize conforme a altura disponível do contêiner',
      description:
          'O padrão de 120px funciona em telas inteiras; em cards ou seções '
          'compactas, reduza iconSize (ex.: 48 a 64px).',
      example: DocumentationExample<TrEmptyState>(
        title: 'Escala compacta em card',
        description: 'Ícone de 48px mantém proporção equilibrada em painéis.',
        componentBuilder: (_) => const TrEmptyState(
          icon: TrIcons.checkCircle,
          iconSize: 48,
          title: 'Caixa de entrada zerada',
          description: 'Todas as notificações operacionais foram lidas.',
        ),
      ),
    ),
    DocumentationDoAndDont<TrEmptyState>(
      type: DoAndDontType.do_,
      title: 'Use ícones de TrIcons que representem o domínio da tela',
      description:
          'Escolha ícones reconhecíveis (ex.: search, inbox, inventory) para '
          'reforçar visualmente o contexto vazio.',
      code: '''
const TrEmptyState(
  icon: TrIcons.inventory2,
  iconSize: 64,
  title: 'Catálogo sem produtos',
  description: 'Cadastre o primeiro item para começar a vender.',
)''',
    ),
    DocumentationDoAndDont<TrEmptyState>(
      type: DoAndDontType.dont_,
      title: 'Não use TrEmptyState para erros de rede ou falhas críticas',
      description:
          'Estados de erro exigem feedback semântico de erro e ação de '
          'tentativa; use TrAlert.destructive ou uma tela de erro dedicada.',
      code: '''
// Evite usar TrEmptyState para comunicar erro 500:
const TrAlert.destructive(
  title: Text('Não foi possível carregar os pedidos'),
  subtitle: Text('Verifique sua conexão e tente novamente.'),
)''',
    ),
    DocumentationDoAndDont<TrEmptyState>(
      type: DoAndDontType.dont_,
      title: 'Não deixe mensagens vagas como "Nada aqui"',
      description:
          'Textos genéricos não informam se a lista está vazia por falta de '
          'cadastro ou por um filtro restritivo.',
      example: DocumentationExample<TrEmptyState>(
        title: 'Mensagem genérica',
        description: 'Não explica o contexto nem orienta o usuário.',
        componentBuilder: (_) => const TrEmptyState(
          icon: TrIcons.info,
          iconSize: 48,
          title: 'Vazio',
          description: 'Sem itens.',
        ),
      ),
    ),
    DocumentationDoAndDont<TrEmptyState>(
      type: DoAndDontType.dont_,
      title: 'Não mantenha iconSize padrão (120) dentro de áreas muito baixas',
      description:
          'Em painéis menores que 320px de altura, um ícone de 120px com '
          'padding interno pode gerar overflow vertical.',
      code: '''
// Em cards compactos, prefira iconSize entre 40 e 64:
const TrEmptyState(
  icon: TrIcons.search,
  iconSize: 48,
  title: 'Sem resultados',
  description: 'Nenhum registro corresponde ao filtro atual.',
)''',
    ),
  ];

  @override
  List<DocumentationExample<TrEmptyState>> get realExamples => [
    DocumentationExample<TrEmptyState>(
      title: 'Busca de Pedidos — Nenhum resultado',
      description: 'Exibido quando a consulta não encontra registros.',
      componentBuilder: (_) => const TrEmptyState(
        icon: TrIcons.search,
        iconSize: 56,
        title: 'Nenhum pedido encontrado',
        description: 'Não encontramos pedidos para "#9942". Verifique o código ou limpe os filtros.',
      ),
    ),
    DocumentationExample<TrEmptyState>(
      title: 'Central de Notificações — Tudo lido',
      description: 'Estado vazio positivo indicando que não há pendências.',
      componentBuilder: (_) => const TrEmptyState(
        icon: TrIcons.info,
        iconSize: 56,
        title: 'Nenhuma notificação pendente',
        description:
            'Avisos sobre faturamento, entregas e integrações aparecerão aqui.',
      ),
    ),
    DocumentationExample<TrEmptyState>(
      title: 'Catálogo de Produtos — Primeiro acesso',
      description: 'Tela inicial antes do cadastro do primeiro item.',
      componentBuilder: (_) => const TrEmptyState(
        icon: TrIcons.warning,
        iconSize: 56,
        title: 'Nenhum produto cadastrado',
        description: 'Adicione produtos manualmente ou importe uma planilha CSV para começar.',
      ),
    ),
  ];
}

class _EmptyStatePlayground extends StatefulWidget {
  const _EmptyStatePlayground();

  @override
  State<_EmptyStatePlayground> createState() => _EmptyStatePlaygroundState();
}

class _EmptyStatePlaygroundState extends State<_EmptyStatePlayground> {
  double _iconSize = 56;
  int _presetIndex = 0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final (
      TrIconData icon,
      String title,
      String description,
    ) = switch (_presetIndex) {
      0 => (
        TrIcons.search,
        'Nenhum resultado encontrado',
        'Revise os termos digitados ou remova filtros ativos.',
      ),
      1 => (
        TrIcons.checkCircle,
        'Caixa de entrada vazia',
        'Novas mensagens de clientes aparecerão nesta lista.',
      ),
      _ => (
        TrIcons.info,
        'Sem produtos no catálogo',
        'Cadastre seu primeiro item para habilitar as vendas.',
      ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: [
            ChoiceChip(
              label: const Text('Busca'),
              selected: _presetIndex == 0,
              onSelected: (_) => setState(() => _presetIndex = 0),
            ),
            ChoiceChip(
              label: const Text('Caixa de entrada'),
              selected: _presetIndex == 1,
              onSelected: (_) => setState(() => _presetIndex = 1),
            ),
            ChoiceChip(
              label: const Text('Catálogo'),
              selected: _presetIndex == 2,
              onSelected: (_) => setState(() => _presetIndex = 2),
            ),
            ChoiceChip(
              label: const Text('Ícone 48px'),
              selected: _iconSize == 48,
              onSelected: (_) => setState(() => _iconSize = 48),
            ),
            ChoiceChip(
              label: const Text('Ícone 72px'),
              selected: _iconSize == 72,
              onSelected: (_) => setState(() => _iconSize = 72),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrEmptyState(
          icon: icon,
          iconSize: _iconSize,
          title: title,
          description: description,
        ),
      ],
    );
  }
}
