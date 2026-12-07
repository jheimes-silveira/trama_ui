import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrTappable].
class TappableCodePage extends StatelessWidget {
  /// Creates a [TappableCodePage].
  const TappableCodePage({super.key});

  static const String _basicSnippet = '''
TrTappable(
  onPress: () => debugPrint('Pressed'),
  child: const Padding(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: Text('Ação interativa'),
  ),
)''';

  static const String _builderSnippet = '''
TrTappable.animated(
  onPress: () {},
  builder: (context, states, child) {
    final isHovered = states.contains(WidgetState.hovered);
    return Container(
      color: isHovered ? Colors.indigo.shade50 : Colors.transparent,
      child: child,
    );
  },
  child: const Text('Superfície com builder'),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrTappable — Código',
      description: 'Exemplos copiáveis e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Superfície acessível com clique, teclado e semântica.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Builder com Estados e Animação Tátil',
            description:
                'Use TrTappable.animated e builder para reagir a WidgetState.',
            child: _CopyableSnippet(code: _builderSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrTappable e TrTappableStyle.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'onPress',
                  type: 'VoidCallback?',
                  description:
                      'Acionado por toque, Enter ou Space. Se null (e sem outros callbacks), desabilita.',
                ),
                ParamRow(
                  param: 'onLongPress',
                  type: 'VoidCallback?',
                  description: 'Acionado ao manter pressionado.',
                ),
                ParamRow(
                  param: 'builder',
                  type: 'TrTappableWidgetBuilder?',
                  description:
                      'Construtor customizado recebendo Set<WidgetState>.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrTappableStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description:
                      'Cursores, overlayColor, borderRadius e TrFocusedOutlineStyle.',
                ),
                ParamRow(
                  param: 'bounce',
                  type: 'bool',
                  defaultValue: 'false',
                  description: 'Aplica redução de escala sutil ao pressionar.',
                ),
                ParamRow(
                  param: 'enableFeedback',
                  type: 'bool',
                  defaultValue: 'false',
                  description: 'Habilita HapticFeedback.selectionClick().',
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
