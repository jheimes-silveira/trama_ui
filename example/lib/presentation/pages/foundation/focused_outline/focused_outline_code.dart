import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrFocusedOutline].
class FocusedOutlineCodePage extends StatelessWidget {
  /// Creates a [FocusedOutlineCodePage].
  const FocusedOutlineCodePage({super.key});

  static const String _basicSnippet = '''
TrFocusedOutline(
  focused: _hasFocus,
  child: Container(
    padding: const EdgeInsets.all(12),
    child: const Text('Item focável'),
  ),
)''';

  static const String _customStyleSnippet = '''
final theme = TrTheme.of(context);
final customStyle = TrFocusedOutlineStyle.inherit(theme).copyWith(
  width: 2.5,
  spacing: 3.0,
  borderRadius: theme.borderRadius.md,
);

TrFocusedOutline(
  focused: true,
  style: customStyle,
  child: const SizedBox(width: 120, height: 48),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrFocusedOutline — Código',
      description: 'Exemplos copiáveis e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description:
                'Envolve qualquer widget mantendo seu tamanho intacto.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Customização via TrFocusedOutlineStyle',
            description: 'Derive de TrTheme e sobrescreva apenas o necessário.',
            child: _CopyableSnippet(code: _customStyleSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrFocusedOutline.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'focused',
                  type: 'bool',
                  isRequired: true,
                  description: 'Define se o anel de foco está visível.',
                ),
                ParamRow(
                  param: 'child',
                  type: 'Widget',
                  isRequired: true,
                  description: 'Widget envolvido pelo contorno de foco.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrFocusedOutlineStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Cor, largura, outset e raio do contorno.',
                ),
                ParamRow(
                  param: 'borderRadius',
                  type: 'BorderRadiusGeometry?',
                  description: 'Override rápido do raio base do controle.',
                ),
                ParamRow(
                  param: 'respectHighlightMode',
                  type: 'bool',
                  defaultValue: 'false',
                  description: 'Quando true, exibe somente em FocusHighlightMode.traditional.',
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
