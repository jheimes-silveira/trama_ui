import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrFadingNetworkProductImage].
class FadingNetworkProductImageCodePage extends StatelessWidget {
  /// Creates a [FadingNetworkProductImageCodePage].
  const FadingNetworkProductImageCodePage({super.key});

  static const String _basicSnippet = '''
TrFadingNetworkProductImage(
  imageUrl: produto.imageUrl,
  width: 200,
  height: 200,
  fit: BoxFit.cover,
  cacheWidth: 400,
  cacheHeight: 400,
)''';

  static const String _cardSnippet = '''
// Dentro do card do produto, com fallback explícito
ClipRRect(
  borderRadius: ds.borderRadius.md,
  child: SizedBox(
    height: 180,
    child: produto.imageUrl.isEmpty
        ? const TrProductImageEmpty()
        : TrFadingNetworkProductImage(imageUrl: produto.imageUrl),
  ),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrFadingNetworkProductImage — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Imagem de produto com cache e fade-in.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Com Fallback Explícito',
            description: 'Combine com TrProductImageEmpty quando não há URL.',
            child: _CopyableSnippet(code: _cardSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrFadingNetworkProductImage',
            description: 'Contrato público do componente.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'imageUrl',
                  type: 'String',
                  isRequired: true,
                  description: 'URL da imagem; vazia cai no empty state.',
                ),
                ParamRow(
                  param: 'width',
                  type: 'double',
                  defaultValue: 'double.infinity',
                  description: 'Largura da área da imagem.',
                ),
                ParamRow(
                  param: 'height',
                  type: 'double',
                  defaultValue: 'double.infinity',
                  description: 'Altura da área da imagem.',
                ),
                ParamRow(
                  param: 'fit',
                  type: 'BoxFit',
                  defaultValue: 'BoxFit.contain',
                  description: 'Encaixe da imagem na área.',
                ),
                ParamRow(
                  param: 'cacheWidth',
                  type: 'int?',
                  description: 'Largura de cache em pixels lógicos.',
                ),
                ParamRow(
                  param: 'cacheHeight',
                  type: 'int?',
                  description: 'Altura de cache em pixels lógicos.',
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
