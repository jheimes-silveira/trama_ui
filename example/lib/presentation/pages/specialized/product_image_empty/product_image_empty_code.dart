import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrProductImageEmpty].
class ProductImageEmptyCodePage extends StatelessWidget {
  /// Creates a [ProductImageEmptyCodePage].
  const ProductImageEmptyCodePage({super.key});

  static const String _basicSnippet = '''
SizedBox(
  width: 160,
  height: 160,
  child: const TrProductImageEmpty(),
)''';

  static const String _cardSnippet = '''
// Fallback dentro de um card de produto
ClipRRect(
  borderRadius: ds.borderRadius.md,
  child: SizedBox(
    height: 180,
    child: produto.imageUrl == null
        ? const TrProductImageEmpty()
        : TrFadingNetworkProductImage(imageUrl: produto.imageUrl!),
  ),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrProductImageEmpty — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Reserve a área da imagem com as dimensões do card.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Como Fallback de Rede',
            description:
                'Combine com TrFadingNetworkProductImage quando não há URL.',
            child: _CopyableSnippet(code: _cardSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrProductImageEmpty',
            description: 'Contrato público do componente.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'width',
                  type: 'double',
                  defaultValue: 'double.infinity',
                  description: 'Largura da área reservada.',
                ),
                ParamRow(
                  param: 'height',
                  type: 'double',
                  defaultValue: 'double.infinity',
                  description: 'Altura da área reservada.',
                ),
              ],
            ),
          ),
          const ComponentSection(
            title: 'Propriedades Estáticas',
            description: 'Recursos expostos pela classe.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'assetPath',
                  type: 'String',
                  defaultValue: "'assets/ds/product_image_empty_state.png'",
                  description:
                      'Asset da ilustração, reutilizado do TrProductCard.',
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
