import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrCarouselSlider].
class CarouselCodePage extends StatelessWidget {
  /// Creates a [CarouselCodePage].
  const CarouselCodePage({super.key});

  static const String _basicSnippet = '''
TrCarouselSlider(
  items: banners
      .map((banner) => BannerWidget(banner: banner))
      .toList(),
)''';

  static const String _overlaySnippet = '''
TrCarouselSlider(
  headline: 'Gestão Contábil Inteligente',
  subhead: 'Simplifique sua vida financeira',
  items: bannerImages,
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCarouselSlider — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Lista de widgets como itens do carrossel.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Com Overlay de Texto',
            description: 'Headline e subhead exibidos sobre os itens.',
            child: _CopyableSnippet(code: _overlaySnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrCarouselSlider.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'items',
                  type: 'List<Widget>?',
                  description: 'Itens renderizados no carrossel.',
                ),
                ParamRow(
                  param: 'headline',
                  type: 'String?',
                  description: 'Título de overlay (vazio/nulo = sem overlay).',
                ),
                ParamRow(
                  param: 'subhead',
                  type: 'String?',
                  description: 'Subtítulo de overlay.',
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
