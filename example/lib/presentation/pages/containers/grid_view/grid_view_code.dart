import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrGridView].
class GridViewCodePage extends StatelessWidget {
  /// Creates a [GridViewCodePage].
  const GridViewCodePage({super.key});

  static const String _quickStartSnippet = '''
TrGridView.builder(
  columns: const TrGridColumns.minExtent(180, maxCount: 4),
  crossAxisSpacing: 12,
  mainAxisSpacing: 12,
  padding: const EdgeInsets.all(16),
  itemCount: products.length,
  itemBuilder: (context, i) => ProductCard(products[i]),
)''';

  static const String _layoutsSnippet = '''
// 1. Linhas alinhadas (padrão) — cada linha cresce até o card mais alto
TrGridView.builder(
  layout: const TrGridLayout.rows(fit: TrGridRowFit.stretch),
  columns: const TrGridColumns.minExtent(180, maxCount: 4),
  crossAxisSpacing: 12,
  mainAxisSpacing: 12,
  itemCount: products.length,
  itemBuilder: (context, i) => ProductCard(products[i]),
)

// 2. Masonry (estilo Pinterest) — cada tile mantém sua altura natural
TrGridView.builder(
  layout: const TrGridLayout.masonry(),
  columns: const TrGridColumns.minExtent(160, maxCount: 5),
  crossAxisSpacing: 12,
  mainAxisSpacing: 12,
  itemCount: notes.length,
  itemBuilder: (context, i) => NoteCard(notes[i]),
)''';

  static const String _spanningSnippet = '''
TrGridView.builder(
  columns: const TrGridColumns.minExtent(180, maxCount: 4),
  crossAxisSpacing: 12,
  mainAxisSpacing: 12,
  // Span >= total de colunas ocupa a linha inteira (ex.: banner no índice 0)
  columnSpan: (i) => i == 0 ? 99 : (products[i].featured ? 2 : 1),
  itemCount: products.length,
  itemBuilder: (context, i) => ProductCard(products[i]),
)''';

  static const String _pagingAndJumpSnippet = '''
final gridController = TrGridController();

TrGridView.builder(
  gridController: gridController,
  columns: const TrGridColumns.minExtent(180, maxCount: 4),
  crossAxisSpacing: 12,
  mainAxisSpacing: 12,
  itemCount: products.length,
  itemBuilder: (context, i) => ProductCard(products[i]),
  header: const CatalogBanner(),
  footer: hasMore ? const LoadingRow() : const EndOfList(),
  onEndReached: loadNextPage,
  endReachedThreshold: 400,
  endReachedKey: searchQuery, // re-arma onEndReached ao trocar o filtro/busca
)

// Saltar ou animar exatamente para qualquer item (mesmo fora da tela):
await gridController.jumpToIndex(120);
await gridController.animateToIndex(
  120,
  duration: const Duration(milliseconds: 600),
  curve: Curves.easeInOutCubic,
  alignment: 0.5, // 0 = início, 0.5 = centro, 1 = fim
);''';

  static const String _sliverSnippet = '''
CustomScrollView(
  slivers: [
    const SliverAppBar.large(title: Text('Catálogo')),
    SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: TrSliverGridView.builder(
        columns: const TrGridColumns.minExtent(180),
        columnGap: 12,
        rowGap: 12,
        controller: gridController, // funciona aqui também
        itemCount: products.length,
        itemBuilder: (context, i) => ProductCard(products[i]),
      ),
    ),
  ],
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrGridView — Código',
      description: 'Exemplos copiáveis de início rápido, layouts (rows e masonry), multi-column span, paginação, TrGridController, TrSliverGridView e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Início Rápido (Lazy + Responsivo)',
            description: 'Grade construída sob demanda: quantas colunas couberem com no mínimo 180px (até 4) e cada linha com a altura do seu card mais alto.',
            child: _CopyableSnippet(code: _quickStartSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Layouts: Linhas Alinhadas e Masonry',
            description: 'Escolha entre TrGridLayout.rows(fit: ...) e TrGridLayout.masonry().',
            child: _CopyableSnippet(code: _layoutsSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Tiles com Múltiplas Colunas (columnSpan)',
            description: 'Defina quantas colunas cada índice ocupa a partir dos seus dados, antes mesmo de o tile ser construído.',
            child: _CopyableSnippet(code: _spanningSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Paginação, Header/Footer e Salto para Item',
            description: 'Use header, footer, onEndReached, endReachedKey e TrGridController.jumpToIndex / animateToIndex.',
            child: _CopyableSnippet(code: _pagingAndJumpSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Dentro de um CustomScrollView (TrSliverGridView)',
            description: 'Combine a grade com SliverAppBar, listas e outros slivers mantendo suporte a TrGridController.',
            child: _CopyableSnippet(code: _sliverSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros de TrGridView',
            description:
                'Contrato público completo de TrGridView e TrGridView.builder.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'itemCount',
                  type: 'int',
                  description: 'Obrigatório (construtor padrão e .builder). Quantidade total de itens na grade.',
                ),
                ParamRow(
                  param: 'itemBuilder',
                  type: 'IndexedWidgetBuilder',
                  description: 'Obrigatório (construtor padrão e .builder). Constrói o tile para cada índice.',
                ),
                ParamRow(
                  param: 'columns',
                  type: 'TrGridColumns?',
                  defaultValue: 'TrGridColumns.count(crossAxisCount)',
                  description: 'Estratégia de colunas: count(n), minExtent(e, maxCount: m) ou maxExtent(e). Quando definido, prevalece sobre crossAxisCount.',
                ),
                ParamRow(
                  param: 'crossAxisCount',
                  type: 'int',
                  defaultValue: '2',
                  description: 'Número fixo de colunas quando columns não é informado (compatibilidade retroativa).',
                ),
                ParamRow(
                  param: 'layout',
                  type: 'TrGridLayout',
                  defaultValue: 'TrGridLayout.rows()',
                  description: 'Organização no eixo principal: TrGridLayout.rows(fit: TrGridRowFit.stretch|start|center|end) ou TrGridLayout.masonry().',
                ),
                ParamRow(
                  param: 'crossAxisSpacing',
                  type: 'double',
                  defaultValue: '0',
                  description: 'Espaçamento entre colunas vizinhas.',
                ),
                ParamRow(
                  param: 'mainAxisSpacing',
                  type: 'double',
                  defaultValue: '0',
                  description:
                      'Espaçamento entre tiles ao longo do eixo de rolagem.',
                ),
                ParamRow(
                  param: 'columnSpan',
                  type: 'TrGridSpanCallback?',
                  defaultValue: 'null (1 por item)',
                  description: 'Função int Function(int index) que define quantas colunas cada item ocupa.',
                ),
                ParamRow(
                  param: 'header / footer',
                  type: 'Widget?',
                  defaultValue: 'null',
                  description: 'Widgets full-width antes e depois dos tiles, rolando junto com a grade.',
                ),
                ParamRow(
                  param: 'onEndReached',
                  type: 'VoidCallback?',
                  defaultValue: 'null',
                  description: 'Disparado uma vez por aproximação quando a rolagem entra em endReachedThreshold do fim (ou quando a página não preenche a viewport).',
                ),
                ParamRow(
                  param: 'endReachedThreshold',
                  type: 'double',
                  defaultValue: '400.0',
                  description: 'Distância do fim, em pixels lógicos, que dispara onEndReached.',
                ),
                ParamRow(
                  param: 'endReachedKey',
                  type: 'Object?',
                  defaultValue: 'null',
                  description: 'Identificador do conjunto de dados (ex.: termo de busca). Quando muda, re-arma onEndReached mesmo com o mesmo itemCount.',
                ),
                ParamRow(
                  param: 'gridController',
                  type: 'TrGridController?',
                  defaultValue: 'null',
                  description: 'Controlador para jumpToIndex / animateToIndex exatos mesmo para itens nunca renderizados.',
                ),
                ParamRow(
                  param: 'findItemIndexCallback',
                  type: 'ChildIndexGetter?',
                  defaultValue: 'null',
                  description: 'Preserva o estado dos tiles quando a lista é reordenada ou filtrada (usando Keys).',
                ),
                ParamRow(
                  param: 'controller',
                  type: 'ScrollController?',
                  defaultValue: 'null',
                  description: 'Controla a posição de rolagem da grade.',
                ),
                ParamRow(
                  param: 'scrollDirection',
                  type: 'Axis',
                  defaultValue: 'Axis.vertical',
                  description: 'Eixo de rolagem (vertical ou horizontal).',
                ),
                ParamRow(
                  param: 'shrinkWrap',
                  type: 'bool',
                  defaultValue: 'true (padrão) / false (.builder)',
                  description: 'Ajusta a grade ao conteúdo no eixo principal. Mantenha false (.builder) para listas longas.',
                ),
                ParamRow(
                  param: 'padding',
                  type: 'EdgeInsetsGeometry?',
                  defaultValue: 'null',
                  description:
                      'Espaçamento ao redor do header, tiles e footer.',
                ),
                ParamRow(
                  param: 'enableStaggerAnimation',
                  type: 'bool',
                  defaultValue: 'true (padrão) / false (.builder)',
                  description:
                      'Ativa a animação escalonada de entrada dos tiles.',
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
        color: ds.colors.background,
        borderRadius: ds.borderRadius.md,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: Stack(
        children: <Widget>[
          Padding(
            padding: EdgeInsets.only(right: ds.spacing.xl),
            child: SelectableText(
              code,
              style: ds.typography.bodySmall.copyWith(
                fontFamily: 'monospace',
                color: ds.colors.onSurface,
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: TrIconButton(
              icon: TrIcons.copy,
              tooltip: 'Copiar código',
              onPressed: () {
                Clipboard.setData(ClipboardData(text: code));
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Código copiado para a área de transferência.',
                    ),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
