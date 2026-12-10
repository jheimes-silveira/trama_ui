import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../widgets/do_and_dont_widgets.dart';
import '../../../widgets/documentation_widgets.dart';

class _Customer {
  const _Customer({
    required this.id,
    required this.name,
    required this.document,
    required this.status,
  });

  final String id;
  final String name;
  final String document;
  final String status;

  Object? operator [](String field) {
    return switch (field) {
      'id' => id,
      'name' => name,
      'document' => document,
      'status' => status,
      _ => '',
    };
  }
}

const _customers = <_Customer>[
  _Customer(
    id: '1',
    name: 'João Silva',
    document: '123.456.789-00',
    status: 'Ativo',
  ),
  _Customer(
    id: '2',
    name: 'Maria Santos',
    document: '987.654.321-00',
    status: 'Ativo',
  ),
  _Customer(
    id: '3',
    name: 'Pedro Oliveira',
    document: '456.789.012-00',
    status: 'Inativo',
  ),
  _Customer(
    id: '4',
    name: 'Ana Costa',
    document: '789.012.345-00',
    status: 'Pendente',
  ),
];

/// Overview and interactive playground for [TrDataTable].
class DataTableOverviewPage extends StatefulWidget {
  /// Creates a [DataTableOverviewPage].
  const DataTableOverviewPage({super.key});

  @override
  State<DataTableOverviewPage> createState() => _DataTableOverviewPageState();
}

class _DataTableOverviewPageState extends State<DataTableOverviewPage> {
  TrDataTableSelectionMode _selectionMode = TrDataTableSelectionMode.none;

  static Widget _statusCell(BuildContext context, _Customer row, TrTheme ds) {
    final color = switch (row.status) {
      'Ativo' => ds.colors.success,
      'Inativo' => ds.colors.error,
      'Pendente' => ds.colors.warning,
      _ => ds.colors.outline,
    };
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.sm,
        vertical: ds.spacing.xxs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: ds.borderRadius.xs,
      ),
      child: Text(
        row.status,
        style: ds.typography.labelSmall.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return DocumentationPage(
      title: 'TrDataTable',
      description:
          'Tabela de dados com ordenação, ações por linha e seleção única ou '
          'múltipla, adaptada aos tokens de cor do TrTheme.',
      componentPath: 'lib/src/components/data_table/tr_data_table.dart',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ComponentSection(
            title: 'Playground Interativo',
            description: 'Alterne o modo de seleção da tabela.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: ds.spacing.sm,
                    runSpacing: ds.spacing.sm,
                    children: <Widget>[
                      for (final mode in TrDataTableSelectionMode.values)
                        TrButton(
                          label: mode.name,
                          variant: _selectionMode == mode
                              ? TrButtonVariant.primary
                              : TrButtonVariant.outline,
                          onPressed: () =>
                              setState(() => _selectionMode = mode),
                        ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.md),
                  SizedBox(
                    height: 320,
                    child: TrDataTable<_Customer>(
                      columns: const <TrDataTableColumn<_Customer>>[
                        TrDataTableColumn(
                          field: 'name',
                          title: 'Nome',
                          flex: 2,
                        ),
                        TrDataTableColumn(
                          field: 'document',
                          title: 'CPF',
                          width: 150,
                        ),
                        TrDataTableColumn(
                          field: 'status',
                          title: 'Status',
                          width: 110,
                          enableSorting: false,
                          cellBuilder: _statusCell,
                        ),
                      ],
                      rows: _customers,
                      selectionMode: _selectionMode,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const ComponentSection(
            title: 'Onde usar e onde não usar',
            description:
                'Diretrizes para dados tabulares legíveis e performáticos.',
            child: DoAndDontList(
              items: <DoAndDontItem>[
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use para conjuntos de dados comparáveis por coluna',
                  description: 'Tabelas brilham quando o usuário precisa comparar muitos registros com os mesmos atributos.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Reserve larguras/flex por coluna e limite a altura',
                  description: 'Envolva a tabela em um SizedBox com altura definida para controlar a rolagem vertical.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.do_,
                  title: 'Use cellBuilder para status, valores e badges',
                  description: 'Personalize células que exigem cor ou formatação em vez de texto puro.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não use tabela para poucos registros simples',
                  description: 'Para 1–3 itens, listas de tiles ou cards são mais leves e legíveis.',
                ),
                DoAndDontItem(
                  type: DoAndDontType.dont_,
                  title: 'Não esconda ações críticas apenas atrás de hover',
                  description: 'Garanta que ações essenciais sejam acessíveis por toque e teclado, não só por mouse.',
                ),
              ],
            ),
          ),
          ComponentSection(
            title: 'Exemplos em Situações Reais',
            description: 'Listagem de clientes com ordenação e ações.',
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Clientes Cadastrados',
                    style: ds.typography.titleSmall.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: ds.spacing.sm),
                  SizedBox(
                    height: 300,
                    child: TrDataTable<_Customer>(
                      columns: const <TrDataTableColumn<_Customer>>[
                        TrDataTableColumn(
                          field: 'name',
                          title: 'Nome',
                          flex: 2,
                        ),
                        TrDataTableColumn(
                          field: 'document',
                          title: 'CPF',
                          width: 150,
                        ),
                        TrDataTableColumn(
                          field: 'status',
                          title: 'Status',
                          width: 110,
                          enableSorting: false,
                          cellBuilder: _statusCell,
                        ),
                      ],
                      rows: _customers,
                      actionsColumn: const TrDataTableActionColumn<_Customer>(
                        actions: <TrDataTableAction>[
                          TrDataTableAction(
                            key: 'view',
                            icon: Icons.visibility_outlined,
                            tooltip: 'Visualizar',
                          ),
                          TrDataTableAction(
                            key: 'edit',
                            icon: Icons.edit_outlined,
                            tooltip: 'Editar',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
