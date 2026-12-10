import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/documentation_widgets.dart';

class _Row {
  const _Row(this.name, this.amount, this.status);

  final String name;
  final String amount;
  final String status;

  Object? operator [](String field) {
    return switch (field) {
      'name' => name,
      'amount' => amount,
      'status' => status,
      _ => '',
    };
  }
}

const _rows = <_Row>[
  _Row('Contrato A', 'R\$ 1.200,00', 'Pago'),
  _Row('Contrato B', 'R\$ 890,00', 'Pendente'),
  _Row('Contrato C', 'R\$ 2.400,00', 'Pago'),
];

/// Variants showcase for [TrDataTable].
class DataTableVariantsPage extends StatelessWidget {
  /// Creates a [DataTableVariantsPage].
  const DataTableVariantsPage({super.key});

  static Widget _statusCell(BuildContext context, _Row row, TrTheme ds) {
    final color = row.status == 'Pago' ? ds.colors.success : ds.colors.warning;
    return Text(
      row.status,
      style: ds.typography.labelSmall.copyWith(
        color: color,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DocumentationPage(
      title: 'TrDataTable — Variantes',
      description: 'Modos de seleção, ações por linha e estado vazio.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Seleção Múltipla',
            description: 'Permite selecionar várias linhas para ações em lote.',
            child: TrCard(
              child: SizedBox(
                height: 320,
                child: TrDataTable<_Row>(
                  columns: const <TrDataTableColumn<_Row>>[
                    TrDataTableColumn(field: 'name', title: 'Nome', flex: 2),
                    TrDataTableColumn(
                      field: 'amount',
                      title: 'Valor',
                      width: 120,
                    ),
                    TrDataTableColumn(
                      field: 'status',
                      title: 'Status',
                      width: 110,
                      enableSorting: false,
                      cellBuilder: _statusCell,
                    ),
                  ],
                  rows: _rows,
                  selectionMode: TrDataTableSelectionMode.multiple,
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Com Coluna de Ações',
            description: 'Ações de visualizar/editar por linha.',
            child: TrCard(
              child: SizedBox(
                height: 320,
                child: TrDataTable<_Row>(
                  columns: const <TrDataTableColumn<_Row>>[
                    TrDataTableColumn(field: 'name', title: 'Nome', flex: 2),
                    TrDataTableColumn(
                      field: 'amount',
                      title: 'Valor',
                      width: 120,
                    ),
                  ],
                  rows: _rows,
                  actionsColumn: const TrDataTableActionColumn<_Row>(
                    actions: <TrDataTableAction>[
                      TrDataTableAction(
                        key: 'view',
                        icon: Icons.visibility_outlined,
                        tooltip: 'Visualizar',
                      ),
                      TrDataTableAction(
                        key: 'delete',
                        icon: Icons.delete_outline,
                        tooltip: 'Excluir',
                        isDestructive: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          ComponentSection(
            title: 'Estado Vazio',
            description: 'Exibido quando não há registros.',
            child: TrCard(
              child: SizedBox(
                height: 320,
                child: TrDataTable<_Row>(
                  columns: const <TrDataTableColumn<_Row>>[
                    TrDataTableColumn(field: 'name', title: 'Nome', flex: 2),
                    TrDataTableColumn(
                      field: 'amount',
                      title: 'Valor',
                      width: 120,
                    ),
                  ],
                  rows: const <_Row>[],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
