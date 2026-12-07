import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart' hide TrCard;

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrCard].
class CardCodePage extends StatelessWidget {
  /// Creates a [CardCodePage].
  const CardCodePage({super.key});

  static const String _basicSnippet = '''
TrCard(
  title: const Text('Resumo Mensal'),
  subtitle: const Text('Atualizado hoje'),
  onTap: () {},
  child: const Text('Faturamento dentro da meta prevista.'),
)''';

  static const String _rawSnippet = '''
const TrCard.raw(
  child: Text('Conteúdo livre'),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCard — Código',
      description: 'Exemplos copiáveis e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Card Estruturado e Interativo',
            description: 'Utiliza TrTappable automaticamente quando onTap é definido.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Card Raw',
            description: 'Para layouts totalmente customizados.',
            child: _CopyableSnippet(code: _rawSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrCard e TrCardStyle.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'title',
                  type: 'Widget?',
                  description: 'Título opcional no cabeçalho do card.',
                ),
                ParamRow(
                  param: 'subtitle',
                  type: 'Widget?',
                  description: 'Subtítulo opcional abaixo de title.',
                ),
                ParamRow(
                  param: 'image',
                  type: 'Widget?',
                  description: 'Mídia superior recortada pelo raio do card.',
                ),
                ParamRow(
                  param: 'child',
                  type: 'Widget?',
                  description: 'Conteúdo principal do corpo do card.',
                ),
                ParamRow(
                  param: 'onTap',
                  type: 'VoidCallback?',
                  description: 'Callback de interação via TrTappable.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrCardStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Override completo de superfície, borda, sombras e tipografia.',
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
