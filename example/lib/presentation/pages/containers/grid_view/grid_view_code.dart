import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrGridView].
class GridViewCodePage extends StatelessWidget {
  /// Creates a [GridViewCodePage].
  const GridViewCodePage({super.key});

  static const String _basicSnippet = '''
TrGridView(
  crossAxisCount: 2,
  crossAxisSpacing: ds.spacing.sm,
  mainAxisSpacing: ds.spacing.sm,
  itemCount: products.length,
  itemBuilder: (context, index) {
    final product = products[index];
    return TrCard(
      child: Text(product.name),
    );
  },
)''';

  static const String _responsiveSnippet = '''
LayoutBuilder(
  builder: (context, constraints) {
    final columns = constraints.maxWidth >= 720
        ? 4
        : constraints.maxWidth >= 480
            ? 3
            : 2;

    return TrGridView(
      crossAxisCount: columns,
      crossAxisSpacing: ds.spacing.md,
      mainAxisSpacing: ds.spacing.md,
      padding: EdgeInsets.all(ds.spacing.md),
      itemCount: shortcuts.length,
      itemBuilder: (context, index) => ShortcutTile(shortcuts[index]),
    );
  },
)''';

  static const String _advancedSnippet = '''
TrGridView(
  crossAxisCount: 3,
  crossAxisSpacing: 12,
  mainAxisSpacing: 12,
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  reverse: true,
  clipBehavior: Clip.antiAlias,
  physics: const NeverScrollableScrollPhysics(),
  itemCount: items.length,
  itemBuilder: (context, index) => Semantics(
    label: 'Item \${index + 1} de \${items.length}',
    child: MetricCard(metric: items[index]),
  ),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrGridView — Código',
      description: 'Exemplos copiáveis e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description:
                'Grade de 2 colunas com espaçamento derivado dos tokens de TrTheme.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Grade Responsiva com LayoutBuilder',
            description:
                'Adapte crossAxisCount conforme a largura disponível do container.',
            child: _CopyableSnippet(code: _responsiveSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Configuração Avançada e Semântica',
            description:
                'Personalize padding, reverse, clipBehavior e rótulos semânticos nos itens.',
            child: _CopyableSnippet(code: _advancedSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros de TrGridView',
            description: 'Contrato público completo de TrGridView.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'itemCount',
                  type: 'int',
                  description:
                      'Obrigatório. Quantidade total de itens renderizados na grade.',
                ),
                ParamRow(
                  param: 'itemBuilder',
                  type: 'IndexedWidgetBuilder',
                  description:
                      'Obrigatório. Construtor chamado para cada índice da grade.',
                ),
                ParamRow(
                  param: 'padding',
                  type: 'EdgeInsetsGeometry?',
                  defaultValue: 'null',
                  description: 'Espaçamento interno aplicado ao redor da grade.',
                ),
                ParamRow(
                  param: 'crossAxisCount',
                  type: 'int',
                  defaultValue: '2',
                  description: 'Número de colunas no eixo transversal.',
                ),
                ParamRow(
                  param: 'crossAxisSpacing',
                  type: 'double',
                  defaultValue: '0',
                  description: 'Espaçamento horizontal entre colunas.',
                ),
                ParamRow(
                  param: 'mainAxisSpacing',
                  type: 'double',
                  defaultValue: '0',
                  description: 'Espaçamento vertical entre linhas.',
                ),
                ParamRow(
                  param: 'controller',
                  type: 'ScrollController?',
                  defaultValue: 'null',
                  description:
                      'Controlador de rolagem opcional repassado ao AlignedGridView.',
                ),
                ParamRow(
                  param: 'physics',
                  type: 'ScrollPhysics?',
                  defaultValue: 'NeverScrollableScrollPhysics()',
                  description:
                      'Física de rolagem; quando null, desabilita rolagem própria para compor com o pai.',
                ),
                ParamRow(
                  param: 'shrinkWrap',
                  type: 'bool',
                  defaultValue: 'false (interno: true)',
                  description:
                      'Parâmetro exposto na API; internamente o AlignedGridView usa shrinkWrap: true.',
                ),
                ParamRow(
                  param: 'primary',
                  type: 'bool?',
                  defaultValue: 'null (interno: false)',
                  description:
                      'Parâmetro exposto na API; internamente o AlignedGridView usa primary: false.',
                ),
                ParamRow(
                  param: 'reverse',
                  type: 'bool',
                  defaultValue: 'false',
                  description:
                      'Inverte a ordem de exibição das linhas no eixo principal.',
                ),
                ParamRow(
                  param: 'clipBehavior',
                  type: 'Clip',
                  defaultValue: 'Clip.hardEdge',
                  description:
                      'Comportamento de recorte para conteúdo que ultrapasse os limites da grade.',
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
                    content: Text('Código copiado para a área de transferência.'),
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
