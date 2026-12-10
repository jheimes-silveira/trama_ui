import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../app_router.dart';

class TimelineExamplePage extends StatefulWidget {
  const TimelineExamplePage({super.key});

  @override
  State<TimelineExamplePage> createState() => _TimelineExamplePageState();
}

class _TimelineExamplePageState extends State<TimelineExamplePage> {
  int _selectedFilter = 0;
  final List<_TimelineFilter> _filters = [
    _TimelineFilter(label: 'Todos', count: 5),
    _TimelineFilter(label: 'Documentos', count: 2),
    _TimelineFilter(label: 'Processos', count: 2),
    _TimelineFilter(label: 'Alertas', count: 1),
  ];

  final List<TrTimelineItem> _allItems = [
    TrTimelineItem(
      title: 'Documento recebido',
      timestamp: '14:32',
      subtitle: 'Nota Fiscal #12345',
      details: ['Emitente: Empresa ABC Ltda', 'Valor: R\$ 5.230,00'],
      accentColor: null,
    ),
    TrTimelineItem(
      title: 'Análise concluída',
      timestamp: '15:45',
      subtitle: 'OCR processado com sucesso',
      details: ['CNPJ identificado: 12.345.678/0001-90', 'Confiança: 98%'],
      accentColor: null,
    ),
    TrTimelineItem(
      title: 'Validação iniciada',
      timestamp: '16:10',
      subtitle: 'Verificando dados cadastrais',
      details: ['Cliente: João Silva', 'Status: Em análise'],
      accentColor: null,
    ),
    TrTimelineItem(
      title: 'Aprovação pendente',
      timestamp: '17:00',
      subtitle: 'Aguardando confirmação',
      details: ['Revisor: Maria Santos', 'Prazo: 24h'],
      accentColor: null,
    ),
    TrTimelineItem(
      title: 'Alerta de inconsistência',
      timestamp: '17:30',
      subtitle: 'Dados divergentes detectados',
      details: ['Campo: Valor total', 'Diferença: R\$ 120,00'],
      accentColor: null,
    ),
  ];

  List<TrTimelineItem> get _filteredItems {
    if (_selectedFilter == 0) return _allItems;
    // Simulate filtering based on selection
    return _allItems;
  }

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
                  _buildFilters(ds),
                  Expanded(child: _buildTimeline(ds)),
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
            'Timeline de Atividades',
            style: ds.typography.headlineSmall.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          Text(
            'Acompanhe o histórico de eventos e alterações.',
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters(TrTheme ds) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(_filters.length, (index) {
            final filter = _filters[index];
            final isSelected = _selectedFilter == index;
            return Padding(
              padding: EdgeInsets.only(right: ds.spacing.sm),
              child: FilterChip(
                selected: isSelected,
                label: Text('${filter.label} (${filter.count})'),
                onSelected: (selected) {
                  setState(() => _selectedFilter = index);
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

  Widget _buildTimeline(TrTheme ds) {
    final items = _filteredItems;

    if (items.isEmpty) {
      return TrEmptyState(
        icon: TrIcons.schedule,
        title: 'Nenhuma atividade',
        description: 'Não há atividades para exibir no momento.',
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(ds.spacing.lg),
      child: TrTimeline(items: items, padding: EdgeInsets.zero),
    );
  }
}

class _TimelineFilter {
  const _TimelineFilter({required this.label, required this.count});

  final String label;
  final int count;
}

// ============================================================
// Exemplo avançado: Timeline com estados customizados
// ============================================================

class AdvancedTimelinePage extends StatefulWidget {
  const AdvancedTimelinePage({super.key});

  @override
  State<AdvancedTimelinePage> createState() => _AdvancedTimelinePageState();
}

class _AdvancedTimelinePageState extends State<AdvancedTimelinePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final List<_AdvancedTimelineItem> _items = [];
  int _addedCount = 0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _loadInitialItems();
  }

  void _loadInitialItems() {
    _items.addAll([
      _AdvancedTimelineItem(
        title: 'Pedido criado',
        timestamp: '09:00',
        status: _TimelineStatus.completed,
        details: ['Pedido #1234 criado pelo cliente'],
      ),
      _AdvancedTimelineItem(
        title: 'Pagamento confirmado',
        timestamp: '09:30',
        status: _TimelineStatus.completed,
        details: ['Pagamento via cartão de crédito'],
      ),
      _AdvancedTimelineItem(
        title: 'Processando',
        timestamp: '10:00',
        status: _TimelineStatus.active,
        details: ['Pedido em separação no armazém'],
      ),
      _AdvancedTimelineItem(
        title: 'Envio programado',
        timestamp: '14:00',
        status: _TimelineStatus.pending,
        details: ['Previsão de envio para hoje'],
      ),
      _AdvancedTimelineItem(
        title: 'Entrega',
        timestamp: '--:--',
        status: _TimelineStatus.pending,
        details: ['Aguardando envio'],
      ),
    ]);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _addNewItem() {
    setState(() {
      _addedCount++;
      _items.insert(
        2,
        _AdvancedTimelineItem(
          title: 'Novo evento $_addedCount',
          timestamp:
              '${DateTime.now().hour}:${DateTime.now().minute.toString().padLeft(2, '0')}',
          status: _TimelineStatus.completed,
          details: ['Evento adicionado dinamicamente'],
        ),
      );
    });

    _animationController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Scaffold(
      backgroundColor: ds.colors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(ds),
            _buildControls(ds),
            Expanded(child: _buildAdvancedTimeline(ds)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewItem,
        child: TrIcon(TrIcons.plus, size: 24),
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
            'Timeline Avançada',
            style: ds.typography.headlineSmall.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          Text(
            'Timeline interativa com estados e animações.',
            style: ds.typography.bodyMedium.copyWith(
              color: ds.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControls(TrTheme ds) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
      child: TrCard(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Eventos adicionados',
                    style: ds.typography.labelMedium.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    '${_addedCount}x',
                    style: ds.typography.headlineMedium.copyWith(
                      fontWeight: FontWeight.bold,
                      color: ds.colors.primary,
                    ),
                  ),
                ],
              ),
            ),
            TrButton(
              label: 'Adicionar Evento',
              icon: TrIcon(TrIcons.plus, size: 16),
              onPressed: _addNewItem,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdvancedTimeline(TrTheme ds) {
    return ListView.builder(
      padding: EdgeInsets.all(ds.spacing.lg),
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        final isLast = index == _items.length - 1;

        return AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return _buildTimelineItem(item, index, isLast, ds);
          },
        );
      },
    );
  }

  Widget _buildTimelineItem(
    _AdvancedTimelineItem item,
    int index,
    bool isLast,
    TrTheme ds,
  ) {
    final color = _getStatusColor(item.status, ds);
    final icon = _getStatusIcon(item.status);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline connector
        SizedBox(
          width: 40,
          child: Column(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                child: Icon(icon, size: 14, color: Colors.white),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 80,
                  color: ds.colors.outlineVariant,
                ),
            ],
          ),
        ),
        // Content
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: ds.spacing.md),
            child: TrCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item.title,
                        style: ds.typography.titleMedium.copyWith(
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: ds.spacing.sm,
                          vertical: ds.spacing.xxs,
                        ),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.1),
                          borderRadius: ds.borderRadius.xs,
                        ),
                        child: Text(
                          item.timestamp,
                          style: ds.typography.labelSmall.copyWith(
                            color: color,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ds.spacing.sm),
                  ...item.details.map(
                    (d) => Padding(
                      padding: EdgeInsets.only(bottom: ds.spacing.xxs),
                      child: Row(
                        children: [
                          TrIcon(TrIcons.check, size: 12, color: color),
                          SizedBox(width: ds.spacing.xs),
                          Expanded(
                            child: Text(d, style: ds.typography.bodySmall),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(_TimelineStatus status, TrTheme ds) {
    switch (status) {
      case _TimelineStatus.completed:
        return ds.colors.success;
      case _TimelineStatus.active:
        return ds.colors.primary;
      case _TimelineStatus.pending:
        return ds.colors.outline;
    }
  }

  IconData _getStatusIcon(_TimelineStatus status) {
    switch (status) {
      case _TimelineStatus.completed:
        return Icons.check;
      case _TimelineStatus.active:
        return Icons.hourglass_top;
      case _TimelineStatus.pending:
        return Icons.schedule;
    }
  }
}

enum _TimelineStatus { completed, active, pending }

class _AdvancedTimelineItem {
  const _AdvancedTimelineItem({
    required this.title,
    required this.timestamp,
    required this.status,
    required this.details,
  });

  final String title;
  final String timestamp;
  final _TimelineStatus status;
  final List<String> details;
}
