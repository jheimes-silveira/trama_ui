import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrBadge].
class BadgeCodePage extends StatelessWidget {
  /// Creates a [BadgeCodePage].
  const BadgeCodePage({super.key});

  static const String _basicSnippet = '''
const Wrap(
  spacing: 8,
  children: [
    TrBadge(child: Text('Novo')),
    TrBadge.secondary(child: Text('Beta')),
    TrBadge.destructive(child: Text('Urgente')),
    TrBadge.outline(child: Text('Arquivado')),
  ],
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrBadge — Código',
      description: 'Exemplos copiáveis e referência de parâmetros.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico e Variantes',
            description: 'Construtores nomeados para cada variante.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrBadge e TrBadgeStyle.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'child',
                  type: 'Widget',
                  isRequired: true,
                  description: 'Conteúdo principal da badge.',
                ),
                ParamRow(
                  param: 'variant',
                  type: 'TrBadgeVariant',
                  defaultValue: 'primary',
                  description: 'Variante semântica (primary, secondary, destructive, outline).',
                ),
                ParamRow(
                  param: 'leading',
                  type: 'Widget?',
                  description: 'Ícone ou indicador opcional antes do texto.',
                ),
                ParamRow(
                  param: 'trailing',
                  type: 'Widget?',
                  description: 'Ícone ou indicador opcional após o texto.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrBadgeStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Override completo de estilo visual.',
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
