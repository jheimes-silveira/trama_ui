import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrCollapsible].
class CollapsibleCodePage extends StatelessWidget {
  /// Creates a [CollapsibleCodePage].
  const CollapsibleCodePage({super.key});

  static const String _basicSnippet = '''
bool _expanded = false;

TrCollapsible(
  value: _expanded ? 1.0 : 0.0,
  child: const Padding(
    padding: EdgeInsets.all(16),
    child: Text('Conteúdo expansível'),
  ),
)''';

  static const String _styledSnippet = '''
final style = TrCollapsibleStyle.inherit(TrTheme.of(context)).copyWith(
  duration: const Duration(milliseconds: 250),
  curve: Curves.easeOutCubic,
);

TrCollapsible(
  value: 1.0,
  axis: Axis.horizontal,
  style: style,
  child: const SizedBox(width: 220, child: Text('Painel lateral')),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrCollapsible — Código',
      description: 'Exemplos copiáveis e referência completa de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Controle a expansão usando um fator normalizado.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Estilo Customizado e Eixo Horizontal',
            description: 'Sobrescreva duração, curva ou eixo de transição.',
            child: _CopyableSnippet(code: _styledSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description:
                'Contrato público de TrCollapsible e TrCollapsibleStyle.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'value',
                  type: 'double',
                  isRequired: true,
                  description: 'Fator de expansão entre 0.0 e 1.0.',
                ),
                ParamRow(
                  param: 'child',
                  type: 'Widget',
                  isRequired: true,
                  description: 'Conteúdo exibido ou recolhido.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrCollapsibleStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Duração, curva e clipBehavior da transição.',
                ),
                ParamRow(
                  param: 'axis',
                  type: 'Axis',
                  defaultValue: 'Axis.vertical',
                  description: 'Direção de expansão (vertical ou horizontal).',
                ),
                ParamRow(
                  param: 'clipBehavior',
                  type: 'Clip?',
                  defaultValue: 'Clip.hardEdge',
                  description: 'Recorte durante frames intermediários.',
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
