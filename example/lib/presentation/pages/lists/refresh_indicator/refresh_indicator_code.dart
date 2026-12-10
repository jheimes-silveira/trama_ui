import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrRefreshIndicator].
class RefreshIndicatorCodePage extends StatelessWidget {
  /// Creates a [RefreshIndicatorCodePage].
  const RefreshIndicatorCodePage({super.key});

  static const String _basicSnippet = '''
TrRefreshIndicator(
  onRefresh: () async {
    await controller.refresh();
    if (context.mounted) {
      showTrToast(
        context: context,
        title: const Text('Dados atualizados'),
        variant: TrToastVariant.success,
      );
    }
  },
  child: ListView.builder(
    itemCount: items.length,
    itemBuilder: (_, i) => ItemCard(items[i]),
  ),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrRefreshIndicator — Código',
      description: 'Exemplo copiável e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description: 'Pull-to-refresh com feedback via toast.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros',
            description: 'Contrato público de TrRefreshIndicator.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'onRefresh',
                  type: 'Future<void> Function()',
                  isRequired: true,
                  description:
                      'Executado quando o gesto dispara a atualização.',
                ),
                ParamRow(
                  param: 'child',
                  type: 'Widget',
                  isRequired: true,
                  description: 'Conteúdo rolável que recebe o gesto.',
                ),
                ParamRow(
                  param: 'trigger',
                  type: 'IndicatorTrigger',
                  defaultValue: 'IndicatorTrigger.leadingEdge',
                  description: 'Borda que dispara o indicador.',
                ),
                ParamRow(
                  param: 'displacement',
                  type: 'double',
                  defaultValue: '40',
                  description: 'Deslocamento do indicador durante o gesto.',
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
