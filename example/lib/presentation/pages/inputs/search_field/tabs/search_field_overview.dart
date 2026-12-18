import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';

/// Aba Visão Geral da documentação de `TrSearchField`.
final class SearchFieldOverview extends ComponentOverviewTab<TrSearchField> {
  /// Cria uma [SearchFieldOverview].
  const SearchFieldOverview({super.key, required super.info});

  @override
  Widget buildPlayground(BuildContext context) =>
      const _SearchFieldPlayground();

  @override
  List<DocumentationDoAndDont<TrSearchField>> get usageDoAndDont => [
    DocumentationDoAndDont<TrSearchField>(
      type: DoAndDontType.do_,
      title: 'Personalize o hintText para o domínio da tela',
      description:
          'Substitua o texto padrão ("Buscar produtos...") por uma instrução '
          'específica do catálogo, como pedidos, clientes ou artigos.',
      example: DocumentationExample<TrSearchField>(
        title: 'Hint contextualizado',
        description: 'Deixa claro o escopo da pesquisa.',
        componentBuilder: (_) => const TrSearchField(
          hintText: 'Buscar por número do pedido ou cliente...',
        ),
      ),
    ),
    DocumentationDoAndDont<TrSearchField>(
      type: DoAndDontType.do_,
      title:
          'Use readOnly + onTap como gatilho para uma tela dedicada de busca',
      description:
          'Em telas iniciais densas, combine readOnly: true com onTap para '
          'navegar até uma rota de pesquisa com histórico e sugestões.',
      example: DocumentationExample<TrSearchField>(
        title: 'Gatilho de navegação',
        description: 'Mantém a aparência de busca sem abrir o teclado na home.',
        componentBuilder: (_) => TrSearchField(
          hintText: 'Pesquisar no catálogo...',
          readOnly: true,
          onTap: () {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSearchField>(
      type: DoAndDontType.do_,
      title: 'Use onChanged para filtro local e onSubmitted para busca remota',
      description:
          'Separe o feedback instantâneo (com debounce quando remoto) da '
          'confirmação explícita pelo botão de busca do teclado.',
      example: DocumentationExample<TrSearchField>(
        title: 'Busca interativa',
        description: 'Reage tanto à digitação quanto à confirmação.',
        componentBuilder: (_) => TrSearchField(
          hintText: 'Filtrar fornecedores...',
          onChanged: (_) {},
          onSubmitted: (_) {},
        ),
      ),
    ),
    DocumentationDoAndDont<TrSearchField>(
      type: DoAndDontType.dont_,
      title: 'Não use TrSearchField como campo de formulário de cadastro',
      description:
          'Ele não possui rótulo (TrLabel), estado de erro nem validação. Para '
          'entradas de formulário, utilize TrTextField ou TrTextFormField.',
      code: '''
// Evite usar TrSearchField para coletar dados cadastrais:
const TrSearchField(hintText: 'Digite seu e-mail')

// Use TrTextField.email para formulários:
TrTextField.email(label: const Text('E-mail'))''',
    ),
    DocumentationDoAndDont<TrSearchField>(
      type: DoAndDontType.dont_,
      title: 'Não ative autofocus em telas onde a busca não é a ação principal',
      description:
          'Abrir o teclado automaticamente em dashboards ou vitrines cobre '
          'parte do conteúdo e atrapalha a leitura inicial.',
      code: '''
// Evite autofocus: true em telas de vitrine/home:
const TrSearchField(autofocus: true)''',
    ),
    DocumentationDoAndDont<TrSearchField>(
      type: DoAndDontType.dont_,
      title: 'Não esqueça de liberar controller e focusNode externos',
      description:
          'Sempre chame dispose() no State pai quando passar controller ou '
          'focusNode para o TrSearchField.',
      code: '''
@override
void dispose() {
  _searchController.dispose();
  _searchFocusNode.dispose();
  super.dispose();
}''',
    ),
  ];

  @override
  List<DocumentationExample<TrSearchField>> get realExamples => [
    DocumentationExample<TrSearchField>(
      title: 'Vitrine de E-commerce — Busca de Produtos',
      description:
          'Campo posicionado no topo da vitrine com texto de dica voltado ao '
          'catálogo de itens.',
      componentBuilder: (_) =>
          const TrSearchField(hintText: 'Buscar produtos, marcas ou SKU...'),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Catálogo de produtos',
              style: ds.typography.titleSmall.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
            SizedBox(height: ds.spacing.sm),
            component,
          ],
        );
      },
    ),
    DocumentationExample<TrSearchField>(
      title: 'Central de Pedidos — Filtro Rápido',
      description:
          'Uso em barra superior de listagem para localizar pedidos por código '
          'ou nome do comprador.',
      componentBuilder: (_) => TrSearchField(
        hintText: 'Filtrar pedidos por #ID ou cliente...',
        onChanged: (_) {},
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Pedidos recentes',
                    style: ds.typography.titleSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  '42 itens',
                  style: ds.typography.labelSmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            SizedBox(height: ds.spacing.sm),
            component,
          ],
        );
      },
    ),
    DocumentationExample<TrSearchField>(
      title: 'Tela Inicial — Gatilho para Pesquisa Dedicada',
      description:
          'Modo readOnly: true atuando como botão de entrada para a tela '
          'completa de busca com histórico.',
      componentBuilder: (_) => TrSearchField(
        hintText: 'O que você procura hoje?',
        readOnly: true,
        onTap: () {},
      ),
      contextBuilder: (context, component) {
        final ds = TrTheme.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Acesso rápido (somente leitura)',
              style: ds.typography.labelMedium.copyWith(
                color: ds.colors.onSurfaceVariant,
              ),
            ),
            SizedBox(height: ds.spacing.xs),
            component,
          ],
        );
      },
    ),
  ];
}

class _SearchFieldPlayground extends StatefulWidget {
  const _SearchFieldPlayground();

  @override
  State<_SearchFieldPlayground> createState() => _SearchFieldPlaygroundState();
}

class _SearchFieldPlaygroundState extends State<_SearchFieldPlayground> {
  final TextEditingController _controller = TextEditingController();
  bool _readOnly = false;
  String _lastSubmitted = '';
  String _currentQuery = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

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
            Text(
              'Somente leitura (gatilho)',
              style: ds.typography.labelMedium.copyWith(
                color: ds.colors.onSurface,
              ),
            ),
            TrSwitch(
              value: _readOnly,
              onChanged: (v) => setState(() => _readOnly = v),
            ),
          ],
        ),
        SizedBox(height: ds.spacing.md),
        TrSearchField(
          controller: _controller,
          readOnly: _readOnly,
          hintText: _readOnly
              ? 'Toque para abrir a busca...'
              : 'Buscar produtos...',
          onChanged: (value) => setState(() => _currentQuery = value),
          onSubmitted: (value) => setState(() => _lastSubmitted = value),
          onTap: _readOnly
              ? () => setState(() => _lastSubmitted = 'Toque no gatilho')
              : null,
        ),
        SizedBox(height: ds.spacing.sm),
        Text(
          'Digitado: "${_currentQuery.isEmpty ? '—' : _currentQuery}" • '
          'Último envio: "${_lastSubmitted.isEmpty ? '—' : _lastSubmitted}"',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
