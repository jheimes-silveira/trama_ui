import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrListHorizontal].
class ListHorizontalCodePage extends StatelessWidget {
  /// Creates a [ListHorizontalCodePage].
  const ListHorizontalCodePage({super.key});

  static const String _basicSnippet = '''
TrListHorizontal(
  title: 'Produtos em destaque',
  size: CardSize.medium,
  onPressedShowAll: () => context.go('/produtos'),
  items: products.map((p) => ProductCard(product: p)).toList(),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrListHorizontal — Código',
      description: 'Exemplo copiável e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Lista horizontal com título e ação "Ver tudo".',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrListHorizontal.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'items',
                  type: 'List<Widget>',
                  isRequired: true,
                  description: 'Widgets exibidos horizontalmente.',
                ),
                ParamRow(
                  param: 'title',
                  type: 'String?',
                  description: 'Título da seção (nulo = sem cabeçalho).',
                ),
                ParamRow(
                  param: 'onPressedShowAll',
                  type: 'VoidCallback?',
                  description: 'Ação do botão "Ver tudo".',
                ),
                ParamRow(
                  param: 'size',
                  type: 'CardSize',
                  defaultValue: 'CardSize.small',
                  description: 'small, medium, large ou productTile.',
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
