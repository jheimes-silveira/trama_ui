import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrPagedGridView].
class PagedGridViewCodePage extends StatelessWidget {
  /// Creates a [PagedGridViewCodePage].
  const PagedGridViewCodePage({super.key});

  static const String _basicSnippet = '''
TrPagedGridView(
  itemCount: produtos.length,
  perPage: 20,
  hasMore: temProximaPagina,
  crossAxisCount: 2,
  mainAxisSpacing: 12,
  crossAxisSpacing: 12,
  onLoadMore: (request) async {
    final page = await api.produtos(
      page: request.page,
      perPage: request.perPage,
    );
    setState(() => produtos.addAll(page));
  },
  itemBuilder: (context, index) => ProductCard(produto: produtos[index]),
)''';

  static const String _dropSnippet = '''
// Descarta o resultado quando o filtro mudou durante o request
onLoadMore: (request) async {
  if (request.page != estadoAtual.pagina) {
    throw const TrPaginationLoadDropped();
  }
  // ... carrega e mescla
}''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrPagedGridView — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Grade com paginação incremental por scroll.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Descartando Requisições Obsoletas',
            description:
                'TrPaginationLoadDropped evita avançar a página errada.',
            child: _CopyableSnippet(code: _dropSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrPagedGridView',
            description: 'Contrato público da grade paginada.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'itemCount',
                  type: 'int',
                  isRequired: true,
                  description: 'Total de itens já carregados.',
                ),
                ParamRow(
                  param: 'itemBuilder',
                  type: 'IndexedWidgetBuilder',
                  isRequired: true,
                  description: 'Constrói o item de cada posição.',
                ),
                ParamRow(
                  param: 'perPage',
                  type: 'int',
                  isRequired: true,
                  description: 'Itens por página (per_page da API).',
                ),
                ParamRow(
                  param: 'hasMore',
                  type: 'bool',
                  isRequired: true,
                  description: 'Habilita o disparo de onLoadMore.',
                ),
                ParamRow(
                  param: 'onLoadMore',
                  type: 'Future<void> Function(TrPaginationLoadRequest)',
                  isRequired: true,
                  description: 'Carrega a próxima página.',
                ),
                ParamRow(
                  param: 'crossAxisCount',
                  type: 'int',
                  defaultValue: '2',
                  description: 'Número de colunas da grade.',
                ),
                ParamRow(
                  param: 'showLoadingOverlay',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Esqueletos durante o carregamento.',
                ),
                ParamRow(
                  param: 'hostScrollController',
                  type: 'ScrollController?',
                  description: 'Scroll pai para detectar o fim.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Estado de Paginação',
            description: 'TrPaginationState reflete o estado da lista.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'page',
                  type: 'int',
                  isRequired: true,
                  description: 'Última página carregada (base 1).',
                ),
                ParamRow(
                  param: 'perPage',
                  type: 'int',
                  isRequired: true,
                  description: 'Tamanho de página usado.',
                ),
                ParamRow(
                  param: 'hasNextPage',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Se existe próxima página.',
                ),
                ParamRow(
                  param: 'totalCount',
                  type: 'int?',
                  description: 'Valor de x-total-count, quando disponível.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CopyableSnippet extends StatelessWidget {
  const _CopyableSnippet({required this.code, required this.ds});

  final String code;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        borderRadius: ds.borderRadius.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Align(
            alignment: Alignment.centerRight,
            child: TrIconButton(
              icon: TrIcons.copy,
              tooltip: 'Copiar snippet',
              size: 18,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: code));
                ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                  const SnackBar(content: Text('Código copiado!')),
                );
              },
            ),
          ),
          SelectableText(
            code,
            style: ds.typography.bodySmall.copyWith(fontFamily: 'monospace'),
          ),
        ],
      ),
    );
  }
}
