import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for `TrSheet`.
class SheetCodePage extends StatelessWidget {
  /// Creates a [SheetCodePage].
  const SheetCodePage({super.key});

  static const String _bottomSnippet = '''
await showTrSheet<void>(
  context: context,
  side: TrSheetSide.bottom,
  builder: (sheetContext) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text('Filtros avançados'),
      const SizedBox(height: 16),
      TrButton(
        label: 'Aplicar',
        onPressed: () => Navigator.of(sheetContext).pop(),
      ),
    ],
  ),
);''';

  static const String _rightLockedSnippet = '''
await showTrSheet<void>(
  context: context,
  side: TrSheetSide.right,
  barrierDismissible: false,
  builder: (sheetContext) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text('Configurações obrigatórias'),
      const SizedBox(height: 16),
      TrButton(
        label: 'Concluir',
        onPressed: () => Navigator.of(sheetContext).pop(),
      ),
    ],
  ),
);''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrSheet — Código',
      description: 'Exemplos copiáveis e referência de parâmetros.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Bottom Sheet Modal',
            description: 'Abertura padrão ancorada na borda inferior.',
            child: _SheetCodeSnippet(code: _bottomSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Drawer Lateral Direito com Scrim Bloqueado',
            description: 'Uso em painéis laterais com fechamento controlado.',
            child: _SheetCodeSnippet(code: _rightLockedSnippet, ds: ds),
          ),
          ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrSheet e showTrSheet.',
            child: Column(
              children: const <Widget>[
                ParamRow(
                  param: 'side',
                  type: 'TrSheetSide',
                  defaultValue: 'bottom',
                  description: 'Borda da viewport onde o sheet ancora (top, bottom, left, right).',
                ),
                ParamRow(
                  param: 'child / builder',
                  type: 'Widget / WidgetBuilder',
                  isRequired: true,
                  description: 'Conteúdo interno exibido dentro da superfície.',
                ),
                ParamRow(
                  param: 'barrierDismissible',
                  type: 'bool',
                  defaultValue: 'true',
                  description:
                      'Permite fechar ao tocar no scrim ou pressionar Escape.',
                ),
                ParamRow(
                  param: 'draggable',
                  type: 'bool',
                  defaultValue: 'true',
                  description: 'Habilita gesto de arraste na direção da borda para fechar.',
                ),
                ParamRow(
                  param: 'showDragHandle',
                  type: 'bool',
                  defaultValue: 'true',
                  description:
                      'Exibe a alça visual na borda interna do painel.',
                ),
                ParamRow(
                  param: 'style',
                  type: 'TrSheetStyle?',
                  defaultValue: 'inherit(TrTheme)',
                  description: 'Override de superfície, scrim, raios, sombra e limiares de arraste.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SheetCodeSnippet extends StatelessWidget {
  const _SheetCodeSnippet({required this.code, required this.ds});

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
