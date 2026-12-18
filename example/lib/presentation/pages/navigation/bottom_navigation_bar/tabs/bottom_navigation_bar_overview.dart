import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

Widget _framedNav(BuildContext context, TrBottomNavigationBar bar) {
  final ds = TrTheme.of(context);
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color: ds.colors.outlineVariant),
      borderRadius: ds.borderRadius.md,
    ),
    clipBehavior: Clip.antiAlias,
    child: bar,
  );
}

/// Aba Visão Geral da documentação de `TrBottomNavigationBar`.
final class BottomNavigationBarOverview
    extends ComponentOverviewTab<TrBottomNavigationBar> {
  /// Cria uma [BottomNavigationBarOverview].
  const BottomNavigationBarOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _BottomNavigationBarPlayground();

  @override
  List<DocumentationDoAndDont<TrBottomNavigationBar>> get usageDoAndDont => [
    DocumentationDoAndDont<TrBottomNavigationBar>(
      type: DoAndDontType.do_,
      title: 'Mantenha entre 3 e 5 destinos principais na barra',
      description:
          'O componente exige ao menos 2 itens (assert) e funciona melhor com '
          '3 a 5 destinos de nível superior.',
      example: DocumentationExample<TrBottomNavigationBar>(
        title: '4 destinos equilibrados',
        description: 'Rótulos curtos e ícones reconhecíveis.',
        componentBuilder: (_) => TrBottomNavigationBar(
          index: 0,
          safeAreaBottom: false,
          onChange: (_) {},
          children: const [
            TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
            TrBottomNavigationBarItem(icon: TrIcons.search, label: 'Buscar'),
            TrBottomNavigationBarItem(icon: TrIcons.bell, label: 'Alertas'),
            TrBottomNavigationBarItem(icon: TrIcons.user, label: 'Perfil'),
          ],
        ),
        contextBuilder: _framedNav,
      ),
    ),
    DocumentationDoAndDont<TrBottomNavigationBar>(
      type: DoAndDontType.do_,
      title: 'Use rótulos curtos de uma única palavra',
      description:
          'Cada item usa maxLines: 1 com ellipsis; rótulos concisos evitam '
          'cortes em telas compactas.',
      example: DocumentationExample<TrBottomNavigationBar>(
        title: 'Rótulos concisos',
        description: 'Fácil leitura sem truncamento.',
        componentBuilder: (_) => TrBottomNavigationBar(
          index: 1,
          safeAreaBottom: false,
          onChange: (_) {},
          children: const [
            TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
            TrBottomNavigationBarItem(icon: TrIcons.fileText, label: 'Pedidos'),
            TrBottomNavigationBarItem(
              icon: TrIcons.moreVertical,
              label: 'Ajustes',
            ),
          ],
        ),
        contextBuilder: _framedNav,
      ),
    ),
    DocumentationDoAndDont<TrBottomNavigationBar>(
      type: DoAndDontType.do_,
      title:
          'Desative safeAreaBottom ao renderizar dentro de cards ou previews',
      description:
          'Por padrão safeAreaBottom é true para uso no rodapé da tela; em '
          'contêineres internos, passe false.',
      code: '''
TrBottomNavigationBar(
  index: _currentIndex,
  safeAreaBottom: false,
  onChange: (i) => setState(() => _currentIndex = i),
  children: const [
    TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
    TrBottomNavigationBarItem(icon: TrIcons.user, label: 'Perfil'),
  ],
)''',
    ),
    DocumentationDoAndDont<TrBottomNavigationBar>(
      type: DoAndDontType.dont_,
      title: 'Não passe menos de 2 destinos em children',
      description:
          'O construtor dispara assert se children.length < 2 ou se index '
          'estiver fora dos limites.',
      code: '''
// Incorreto: dispara assert
TrBottomNavigationBar(
  index: 0,
  children: const [
    TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
  ],
)''',
    ),
    DocumentationDoAndDont<TrBottomNavigationBar>(
      type: DoAndDontType.dont_,
      title: 'Não use TrBottomNavigationBar para ações de formulário',
      description:
          'Para botões Salvar/Cancelar no rodapé, utilize TrFixedBottomBar.',
      code: '''
// Para ações de formulário no rodapé, use TrFixedBottomBar.''',
    ),
    DocumentationDoAndDont<TrBottomNavigationBar>(
      type: DoAndDontType.dont_,
      title: 'Não adicione 6 ou mais destinos na barra inferior',
      description:
          'Muitos itens comprimem o espaço horizontal e prejudicam o toque; '
          'prefira TrSidebar em desktop ou agrupe em "Mais".',
      code: '''
// Limite a barra inferior a no máximo 5 destinos.''',
    ),
  ];

  @override
  List<DocumentationExample<TrBottomNavigationBar>> get realExamples => [
    DocumentationExample<TrBottomNavigationBar>(
      title: 'App Corporativo — 4 Destinos Principais',
      description: 'Navegação raiz entre Início, Pedidos, Alertas e Perfil.',
      componentBuilder: (_) => TrBottomNavigationBar(
        index: 0,
        safeAreaBottom: false,
        onChange: (_) {},
        children: const [
          TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
          TrBottomNavigationBarItem(icon: TrIcons.fileText, label: 'Pedidos'),
          TrBottomNavigationBarItem(icon: TrIcons.bell, label: 'Alertas'),
          TrBottomNavigationBarItem(icon: TrIcons.user, label: 'Perfil'),
        ],
      ),
      contextBuilder: _framedNav,
    ),
    DocumentationExample<TrBottomNavigationBar>(
      title: 'App com Destino Desabilitado',
      description: 'Recurso indisponível marcado com enabled: false.',
      componentBuilder: (_) => TrBottomNavigationBar(
        index: 0,
        safeAreaBottom: false,
        onChange: (_) {},
        children: const [
          TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
          TrBottomNavigationBarItem(icon: TrIcons.search, label: 'Buscar'),
          TrBottomNavigationBarItem(
            icon: TrIcons.moreVertical,
            label: 'Admin',
            enabled: false,
          ),
        ],
      ),
      contextBuilder: _framedNav,
    ),
    DocumentationExample<TrBottomNavigationBar>(
      title: 'Navegação Compacta — 3 Destinos',
      description: 'Ideal para aplicativos focados em poucas seções.',
      componentBuilder: (_) => TrBottomNavigationBar(
        index: 1,
        safeAreaBottom: false,
        onChange: (_) {},
        children: const [
          TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Resumo'),
          TrBottomNavigationBarItem(icon: TrIcons.calendar, label: 'Agenda'),
          TrBottomNavigationBarItem(icon: TrIcons.user, label: 'Conta'),
        ],
      ),
      contextBuilder: _framedNav,
    ),
  ];
}

class _BottomNavigationBarPlayground extends StatefulWidget {
  const _BottomNavigationBarPlayground();

  @override
  State<_BottomNavigationBarPlayground> createState() =>
      _BottomNavigationBarPlaygroundState();
}

class _BottomNavigationBarPlaygroundState
    extends State<_BottomNavigationBarPlayground> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    const labels = ['Início', 'Buscar', 'Alertas', 'Perfil'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Destino ativo: ${labels[_index]}',
          style: ds.typography.labelLarge.copyWith(color: ds.colors.onSurface),
        ),
        SizedBox(height: ds.spacing.sm),
        _framedNav(
          context,
          TrBottomNavigationBar(
            index: _index,
            safeAreaBottom: false,
            onChange: (value) => setState(() => _index = value),
            children: const [
              TrBottomNavigationBarItem(icon: TrIcons.home, label: 'Início'),
              TrBottomNavigationBarItem(icon: TrIcons.search, label: 'Buscar'),
              TrBottomNavigationBarItem(icon: TrIcons.bell, label: 'Alertas'),
              TrBottomNavigationBarItem(icon: TrIcons.user, label: 'Perfil'),
            ],
          ),
        ),
      ],
    );
  }
}
