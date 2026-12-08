import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

/// Code examples and API parameters for [TrDataTable].
class DataTableCodePage extends StatelessWidget {
  /// Creates a [DataTableCodePage].
  const DataTableCodePage({super.key});

  static const String _basicSnippet = '''
TrDataTable<Customer>(
  columns: const [
    TrDataTableColumn(field: 'name', title: 'Nome', flex: 2),
    TrDataTableColumn(field: 'document', title: 'CPF', width: 150),
    TrDataTableColumn(
      field: 'status',
      title: 'Status',
      width: 110,
      cellBuilder: statusCellBuilder,
    ),
  ],
  rows: customers,
  selectionMode: TrDataTableSelectionMode.multiple,
  onSelectionChanged: (rows) => setState(() => selected = rows),
)''';

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrDataTable — Código',
      description: 'Exemplo copiável e referência de propriedades.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Uso Básico',
            description:
                'A linha precisa implementar operator [] para mapear os campos.',
            child: _CopyableSnippet(code: _basicSnippet, ds: ds),
          ),
          const ComponentSection(
            title: 'Parâmetros de TrDataTable',
            description: 'Contrato público da tabela.',
            child: Column(
              children: <Widget>[
                ParamRow(
                  param: 'columns',
                  type: 'List<TrDataTableColumn<T>>',
                  isRequired: true,
                  description: 'Definição das colunas.',
                ),
                ParamRow(
                  param: 'rows',
                  type: 'List<T>',
                  isRequired: true,
                  description: 'Registros exibidos.',
                ),
                ParamRow(
                  param: 'selectionMode',
                  type: 'TrDataTableSelectionMode',
                  defaultValue: 'none',
                  description: 'none, single ou multiple.',
                ),
                ParamRow(
                  param: 'actionsColumn',
                  type: 'TrDataTableActionColumn<T>?',
                  description: 'Coluna de ações por linha.',
                ),
                ParamRow(
                  param: 'onSelectionChanged',
                  type: 'ValueChanged<List<T>>?',
                  description: 'Notifica a seleção de linhas.',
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
