import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../app_router.dart';

class DataTableExamplePage extends StatefulWidget {
  const DataTableExamplePage({super.key});

  @override
  State<DataTableExamplePage> createState() => _DataTableExamplePageState();
}

class _DataTableExamplePageState extends State<DataTableExamplePage> {
  int _selectedExample = 0;

  // Sample data for examples
  final List<_CustomerData> _customers = [
    _CustomerData(
      id: '1',
      name: 'João Silva',
      document: '123.456.789-00',
      email: 'joao.silva@email.com',
      status: 'Ativo',
      createdAt: '10/01/2024',
    ),
    _CustomerData(
      id: '2',
      name: 'Maria Santos',
      document: '987.654.321-00',
      email: 'maria.santos@email.com',
      status: 'Ativo',
      createdAt: '15/02/2024',
    ),
    _CustomerData(
      id: '3',
      name: 'Pedro Oliveira',
      document: '456.789.012-00',
      email: 'pedro.oliveira@email.com',
      status: 'Inativo',
      createdAt: '20/03/2024',
    ),
    _CustomerData(
      id: '4',
      name: 'Ana Costa',
      document: '789.012.345-00',
      email: 'ana.costa@email.com',
      status: 'Pendente',
      createdAt: '05/04/2024',
    ),
    _CustomerData(
      id: '5',
      name: 'Carlos Ferreira',
      document: '321.654.987-00',
      email: 'carlos.ferreira@email.com',
      status: 'Ativo',
      createdAt: '12/05/2024',
    ),
  ];

  final List<_ProductData> _products = [
    _ProductData(
      id: '1',
      name: 'Notebook Dell XPS 15',
      sku: 'NTB-DLX-001',
      price: 8999.90,
      stock: 25,
      category: 'Informática',
    ),
    _ProductData(
      id: '2',
      name: 'Monitor LG 27"',
      sku: 'MON-LG-027',
      price: 1899.00,
      stock: 48,
      category: 'Informática',
    ),
    _ProductData(
      id: '3',
      name: 'Teclado Mecânico',
      sku: 'TEC-MC-001',
      price: 459.90,
      stock: 12,
      category: 'Periféricos',
    ),
    _ProductData(
      id: '4',
      name: 'Mouse Wireless',
      sku: 'MSE-WL-002',
      price: 129.90,
      stock: 0,
      category: 'Periféricos',
    ),
    _ProductData(
      id: '5',
      name: 'Headset Gamer',
      sku: 'HDS-GM-001',
      price: 349.90,
      stock: 35,
      category: 'Áudio',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final currentUrl = GoRouterState.of(context).uri.path;

    return Scaffold(
      backgroundColor: ds.colors.background,
      body: Column(
        children: [
          _buildUrlBar(context, ds, currentUrl),
          Expanded(
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(ds),
                  _buildExampleSelector(ds),
                  Expanded(child: _buildExampleContent(ds)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUrlBar(BuildContext context, TrTheme ds, String url) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.sm,
      ),
      decoration: BoxDecoration(
        color: ds.colors.surfaceContainerHighest,
        border: Border(
          bottom: BorderSide(
            color: ds.colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: Row(
        children: [
          TrIcon(TrIcons.link, size: 16, color: ds.colors.onSurfaceVariant),
          SizedBox(width: ds.spacing.sm),
          Expanded(
            child: SelectableText(
              url,
              style: ds.typography.bodySmall.copyWith(
                fontFamily: 'monospace',
                color: ds.colors.primary,
              ),
            ),
          ),
          TrIconButton(
            icon: TrIcons.arrowBack,
            onPressed: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go('/${AppRoutes.home}');
              }
            },
            tooltip: 'Voltar',
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Container(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'TrDataTable',
            style: ds.typography.headlineSmall.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          Text(
            'Tabela de dados com ordenação, ações e seleção.',
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExampleSelector(TrTheme ds) {
    final examples = ['Clientes', 'Produtos', 'Com Ações', 'Seleção'];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(examples.length, (index) {
            final isSelected = _selectedExample == index;
            return Padding(
              padding: EdgeInsets.only(right: ds.spacing.sm),
              child: FilterChip(
                selected: isSelected,
                label: Text(examples[index]),
                onSelected: (selected) {
                  setState(() => _selectedExample = index);
                },
                selectedColor: ds.colors.primaryContainer,
                checkmarkColor: ds.colors.onPrimaryContainer,
                labelStyle: ds.typography.labelMedium.copyWith(
                  color: isSelected
                      ? ds.colors.onPrimaryContainer
                      : ds.colors.onSurface,
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildExampleContent(TrTheme ds) {
    switch (_selectedExample) {
      case 0:
        return _buildCustomersTable(ds);
      case 1:
        return _buildProductsTable(ds);
      case 2:
        return _buildTableWithActions(ds);
      case 3:
        return _buildTableWithSelection(ds);
      default:
        return _buildCustomersTable(ds);
    }
  }

  Widget _buildCustomersTable(TrTheme ds) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Clientes Cadastrados',
                      style: ds.typography.titleMedium.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${_customers.length} registros',
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.md),
          SizedBox(
            height: 360,
            child: TrDataTable<_CustomerData>(
              columns: const [
                TrDataTableColumn(field: 'name', title: 'Nome', flex: 2),
                TrDataTableColumn(field: 'document', title: 'CPF', width: 140),
                TrDataTableColumn(field: 'email', title: 'E-mail', flex: 2),
                TrDataTableColumn(
                  field: 'status',
                  title: 'Status',
                  width: 100,
                  cellBuilder: _statusCellBuilder,
                ),
                TrDataTableColumn(
                  field: 'createdAt',
                  title: 'Criado em',
                  width: 120,
                ),
              ],
              rows: _customers,
              rowTap: (customer) {
                showTrToast(
                  context: context,
                  title: Text('Navegando para: ${customer.name}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductsTable(TrTheme ds) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrCard(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Produtos',
                        style: ds.typography.titleMedium.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${_products.length} itens cadastrados',
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                _buildKpiChip(
                  label: 'Estoque',
                  value: _products
                      .fold<int>(0, (sum, p) => sum + p.stock)
                      .toString(),
                  color: ds.colors.success,
                  ds: ds,
                ),
                SizedBox(width: ds.spacing.sm),
                _buildKpiChip(
                  label: 'Sem estoque',
                  value: _products.where((p) => p.stock == 0).length.toString(),
                  color: ds.colors.error,
                  ds: ds,
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.md),
          SizedBox(
            height: 360,
            child: TrDataTable<_ProductData>(
              columns: const [
                TrDataTableColumn(field: 'sku', title: 'SKU', width: 120),
                TrDataTableColumn(
                  field: 'name',
                  title: 'Nome do Produto',
                  flex: 3,
                ),
                TrDataTableColumn(
                  field: 'category',
                  title: 'Categoria',
                  width: 120,
                ),
                TrDataTableColumn(
                  field: 'price',
                  title: 'Preço',
                  width: 120,
                  textAlign: TextAlign.right,
                  cellBuilder: _priceCellBuilder,
                ),
                TrDataTableColumn(
                  field: 'stock',
                  title: 'Estoque',
                  width: 100,
                  textAlign: TextAlign.center,
                  cellBuilder: _stockCellBuilder,
                ),
              ],
              rows: _products,
              rowTap: (product) {
                showTrToast(
                  context: context,
                  title: Text('Produto: ${product.name}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableWithActions(TrTheme ds) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tabela com Ações',
                  style: ds.typography.titleMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Clique duas vezes em uma linha para editar.',
                  style: ds.typography.bodySmall.copyWith(
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.md),
          SizedBox(
            height: 360,
            child: TrDataTable<_CustomerData>(
              columns: const [
                TrDataTableColumn(field: 'name', title: 'Nome', flex: 2),
                TrDataTableColumn(field: 'document', title: 'CPF', width: 140),
                TrDataTableColumn(field: 'email', title: 'E-mail', flex: 2),
                TrDataTableColumn(
                  field: 'status',
                  title: 'Status',
                  width: 100,
                  cellBuilder: _statusCellBuilder,
                ),
              ],
              rows: _customers,
              actionsColumn: const TrDataTableActionColumn(
                actions: [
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
                  TrDataTableAction(
                    key: 'delete',
                    icon: Icons.delete_outline,
                    tooltip: 'Excluir',
                    isDestructive: true,
                  ),
                ],
              ),
              rowTap: (customer) {
                showTrToast(
                  context: context,
                  title: Text('Ação em: ${customer.name}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableWithSelection(TrTheme ds) {
    Set<String> selectedIds = {};

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TrCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tabela com Seleção Múltipla',
                          style: ds.typography.titleMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Selecione múltiplos registros para ações em lote.',
                          style: ds.typography.bodySmall.copyWith(
                            color: ds.colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    TrButton(
                      label: 'Exportar Selecionados',
                      variant: TrButtonVariant.outline,
                      icon: TrIcon(TrIcons.download, size: 16),
                      onPressed: selectedIds.isEmpty
                          ? null
                          : () {
                              showTrToast(
                                context: context,
                                title: Text(
                                  '${selectedIds.length} registros exportados!',
                                ),
                                variant: TrToastVariant.success,
                              );
                            },
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: ds.spacing.md),
          SizedBox(
            height: 360,
            child: TrDataTable<_CustomerData>(
              columns: const [
                TrDataTableColumn(field: 'name', title: 'Nome', flex: 2),
                TrDataTableColumn(field: 'document', title: 'CPF', width: 140),
                TrDataTableColumn(field: 'email', title: 'E-mail', flex: 2),
                TrDataTableColumn(
                  field: 'status',
                  title: 'Status',
                  width: 100,
                  cellBuilder: _statusCellBuilder,
                ),
              ],
              rows: _customers,
              selectionMode: TrDataTableSelectionMode.multiple,
              onSelectionChanged: (selectedRows) {
                selectedIds = selectedRows.map((c) => c.id).toSet();
              },
              rowTap: (customer) {
                showTrToast(
                  context: context,
                  title: Text('Registro: ${customer.name}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKpiChip({
    required String label,
    required String value,
    required Color color,
    required TrTheme ds,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.sm,
        vertical: ds.spacing.xxs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: ds.borderRadius.xs,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: ds.typography.labelMedium.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(width: ds.spacing.xxs),
          Text(label, style: ds.typography.labelSmall.copyWith(color: color)),
        ],
      ),
    );
  }

  // Custom cell builders
  static Widget _statusCellBuilder(
    BuildContext context,
    _CustomerData row,
    TrTheme ds,
  ) {
    Color color;
    switch (row.status) {
      case 'Ativo':
        color = ds.colors.success;
        break;
      case 'Inativo':
        color = ds.colors.error;
        break;
      case 'Pendente':
        color = ds.colors.warning;
        break;
      default:
        color = ds.colors.outline;
    }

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

  static Widget _priceCellBuilder(
    BuildContext context,
    _ProductData row,
    TrTheme ds,
  ) {
    return Text(
      'R\$ ${row.price.toStringAsFixed(2).replaceAll('.', ',')}',
      style: ds.typography.bodyMedium.copyWith(fontWeight: FontWeight.w600),
      textAlign: TextAlign.right,
    );
  }

  static Widget _stockCellBuilder(
    BuildContext context,
    _ProductData row,
    TrTheme ds,
  ) {
    final isEmpty = row.stock == 0;
    final color = isEmpty ? ds.colors.error : ds.colors.success;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: ds.spacing.xxs),
        Text(
          row.stock.toString(),
          style: ds.typography.bodyMedium.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// Data models
class _CustomerData {
  const _CustomerData({
    required this.id,
    required this.name,
    required this.document,
    required this.email,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String document;
  final String email;
  final String status;
  final String createdAt;

  Object? operator [](String field) {
    return switch (field) {
      'id' => id,
      'name' => name,
      'document' => document,
      'email' => email,
      'status' => status,
      'createdAt' => createdAt,
      _ => '',
    };
  }
}

class _ProductData {
  const _ProductData({
    required this.id,
    required this.name,
    required this.sku,
    required this.price,
    required this.stock,
    required this.category,
  });

  final String id;
  final String name;
  final String sku;
  final double price;
  final int stock;
  final String category;

  Object? operator [](String field) {
    return switch (field) {
      'id' => id,
      'name' => name,
      'sku' => sku,
      'price' => price,
      'stock' => stock,
      'category' => category,
      _ => '',
    };
  }
}
