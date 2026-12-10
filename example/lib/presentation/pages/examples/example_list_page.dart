import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

class ExampleListPage extends StatefulWidget {
  const ExampleListPage({super.key});

  @override
  State<ExampleListPage> createState() => _ExampleListPageState();
}

class _ExampleListPageState extends State<ExampleListPage> {
  final _searchController = TextEditingController();
  String _statusFilter = '';
  bool _isLoading = true;
  List<_MockUser> _users = [];
  List<_MockUser> _filteredUsers = [];

  // Pagination state
  static const int _pageSize = 10;
  int _currentPage = 1;
  int _totalPages = 1;

  @override
  void initState() {
    super.initState();
    _loadData();
    _searchController.addListener(_applyFilters);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    _users = _generateMockData();
    _applyFilters();
    setState(() => _isLoading = false);
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  List<_MockUser> _generateMockData() {
    return [
      _MockUser(
        id: '1',
        name: 'Megan Peters',
        photoUrl: 'https://i.pravatar.cc/150?img=33',
        createdDate: DateTime(2021, 6, 8),
        status: _UserStatus.active,
        email: 'mila@kunis.com',
      ),
      _MockUser(
        id: '2',
        name: 'George Clooney',
        photoUrl: 'https://i.pravatar.cc/150?img=68',
        createdDate: DateTime(2021, 6, 12),
        status: _UserStatus.active,
        email: 'marlon@brando.com',
      ),
      _MockUser(
        id: '3',
        name: 'Ryan Gossling',
        photoUrl: 'https://i.pravatar.cc/150?img=11',
        createdDate: DateTime(2021, 6, 14),
        status: _UserStatus.banned,
        email: 'jack@nicholson',
      ),
      _MockUser(
        id: '4',
        name: 'Emma Watson',
        photoUrl: 'https://i.pravatar.cc/150?img=49',
        createdDate: DateTime(2021, 6, 16),
        status: _UserStatus.pending,
        email: 'jack@nicholsonm',
      ),
      _MockUser(
        id: '5',
        name: 'Mila Kunis',
        photoUrl: 'https://i.pravatar.cc/150?img=34',
        createdDate: DateTime(2021, 6, 18),
        status: _UserStatus.inactive,
        email: 'mila@kunis.com',
      ),
      _MockUser(
        id: '6',
        name: 'Phil Watson',
        photoUrl: 'https://i.pravatar.cc/150?img=12',
        createdDate: DateTime(2021, 6, 23),
        status: _UserStatus.active,
        email: 'phil@watson.com',
      ),
      _MockUser(
        id: '7',
        name: 'Sonia Robertson',
        photoUrl: 'https://i.pravatar.cc/150?img=45',
        createdDate: DateTime(2021, 6, 25),
        status: _UserStatus.active,
        email: 'robertson@sonia.com',
      ),
    ];
  }

  void _applyFilters() {
    final query = _searchController.text.toLowerCase();
    final filtered = _users.where((u) {
      final matchesSearch =
          query.isEmpty ||
          u.name.toLowerCase().contains(query) ||
          u.email.toLowerCase().contains(query);
      final matchesStatus =
          _statusFilter.isEmpty || u.status.name == _statusFilter;
      return matchesSearch && matchesStatus;
    }).toList();

    setState(() {
      _filteredUsers = filtered;
      _totalPages = (filtered.length / _pageSize).ceil();
      if (_totalPages == 0) _totalPages = 1;
      if (_currentPage > _totalPages) {
        _currentPage = 1;
      }
    });
  }

  List<_MockUser> get _paginatedUsers {
    final startIndex = (_currentPage - 1) * _pageSize;
    final endIndex = startIndex + _pageSize;
    if (startIndex >= _filteredUsers.length) {
      return _filteredUsers;
    }
    return _filteredUsers.sublist(
      startIndex,
      endIndex > _filteredUsers.length ? _filteredUsers.length : endIndex,
    );
  }

  int get _totalCount => _users.length;
  int get _activeCount =>
      _users.where((u) => u.status == _UserStatus.active).length;
  int get _pendingCount =>
      _users.where((u) => u.status == _UserStatus.pending).length;
  int get _bannedOrInactiveCount => _users
      .where(
        (u) =>
            u.status == _UserStatus.banned || u.status == _UserStatus.inactive,
      )
      .length;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return TrScaffold(
      appBar: TrHeader(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextButton(
              onPressed: () {
                // Navegar para dashboard
              },
              child: const Text('Dashboard'),
            ),
            const Icon(Icons.chevron_right, size: 16),
            const Text('Gestão de Usuários'),
          ],
        ),
        suffixes: [
          TrIconButton(
            icon: TrIcons.refresh,
            onPressed: _loadData,
            tooltip: 'Atualizar',
          ),
          TrIconButton(
            icon: TrIcons.plus,
            onPressed: () {
              showTrToast(
                context: context,
                title: Text('Navegando para novo usuário...'),
                variant: TrToastVariant.success,
              );
            },
            tooltip: 'Novo Usuário',
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: TrRefreshIndicator(
          onRefresh: _loadData,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _buildHeader(ds)),
              SliverFillRemaining(
                hasScrollBody: true,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth < 950) {
                      return _buildMobileList(ds);
                    }
                    return _buildDesktopTable(ds);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(TrTheme ds) {
    return Container(
      padding: EdgeInsets.all(ds.spacing.lg),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        border: Border(bottom: BorderSide(color: ds.colors.outlineVariant)),
      ),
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
                    '$_totalCount usuários cadastrados no Trama UI',
                    style: ds.typography.bodyMedium.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              TrButton(
                label: 'Novo Usuário',
                icon: TrIcon(TrIcons.add, size: 16, color: ds.colors.onPrimary),
                onPressed: () {
                  showTrToast(
                    context: context,
                    title: Text('Navegando para novo usuário...'),
                    variant: TrToastVariant.success,
                  );
                },
              ),
            ],
          ),
          SizedBox(height: ds.spacing.md),
          _buildKpiCards(ds),
          SizedBox(height: ds.spacing.md),
          _buildFilters(ds),
        ],
      ),
    );
  }

  Widget _buildFilters(TrTheme ds) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          return Column(
            children: [
              TrTextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Pesquisar...',
                  prefixIcon: TrIcon(
                    TrIcons.search,
                    size: 20,
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ),
              SizedBox(height: ds.spacing.sm),
              _buildStatusFilter(ds),
            ],
          );
        }
        return Row(
          children: [
            Expanded(
              child: TrTextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Pesquisar por nome ou e-mail...',
                  prefixIcon: TrIcon(
                    TrIcons.search,
                    size: 20,
                    color: ds.colors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
            SizedBox(width: ds.spacing.md),
            _buildStatusFilter(ds),
          ],
        );
      },
    );
  }

  Widget _buildStatusFilter(TrTheme ds) {
    return TrChosenSingle<String>(
      options: _UserStatus.values
          .map((s) => TrChosenOption<String>(value: s.name, label: s.label))
          .toList(),
      value: _statusFilter.isEmpty ? null : _statusFilter,
      onChanged: (value) {
        setState(() {
          _statusFilter = value ?? '';
        });
        _applyFilters();
      },
      placeholder: 'Todos os status',
      width: 180,
      allowClear: _statusFilter.isNotEmpty,
    );
  }

  Widget _buildKpiCards(TrTheme ds) {
    return TrLayoutGrid(
      minColumnWidth: 160,
      children: [
        TrKpiCard(
          title: 'Total de Usuários',
          value: _totalCount.toString(),
          subtitle: 'Cadastrados globais',
          color: ds.colors.primary,
        ),
        TrKpiCard(
          title: 'Usuários Ativos',
          value: _activeCount.toString(),
          subtitle: 'Acesso liberado',
          color: ds.colors.success,
        ),
        TrKpiCard(
          title: 'Aguardando Aprovação',
          value: _pendingCount.toString(),
          subtitle: 'Status pendente',
          color: ds.colors.warning,
        ),
        TrKpiCard(
          title: 'Banidos / Inativos',
          value: _bannedOrInactiveCount.toString(),
          subtitle: 'Sem acesso',
          color: ds.colors.error,
        ),
      ],
    );
  }

  Widget _buildDesktopTable(TrTheme ds) {
    if (_isLoading) {
      return Padding(
        padding: EdgeInsets.all(ds.spacing.lg),
        child: TrCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(ds.spacing.md),
                decoration: BoxDecoration(
                  color: ds.colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.only(
                    topLeft: ds.borderRadius.sm.topLeft,
                    topRight: ds.borderRadius.sm.topRight,
                  ),
                ),
                child: Row(
                  children: List.generate(
                    6,
                    (index) => Expanded(
                      child: Container(
                        height: 14,
                        margin: EdgeInsets.only(
                          right: index < 5 ? ds.spacing.md : 0,
                        ),
                        decoration: BoxDecoration(
                          color: ds.colors.outlineVariant,
                          borderRadius: ds.borderRadius.xs,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              ...List.generate(
                5,
                (index) => Container(
                  padding: EdgeInsets.all(ds.spacing.md),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: ds.colors.outlineVariant),
                    ),
                  ),
                  child: Row(
                    children: List.generate(
                      6,
                      (colIndex) => Expanded(
                        child: Container(
                          height: 16,
                          margin: EdgeInsets.only(
                            right: colIndex < 5 ? ds.spacing.md : 0,
                          ),
                          decoration: BoxDecoration(
                            color: ds.colors.surfaceContainerHighest,
                            borderRadius: ds.borderRadius.xs,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_filteredUsers.isEmpty) {
      return TrEmptyState(
        icon: TrIcons.users,
        title: 'Nenhum usuário localizado',
        description: 'Ajuste os filtros ou clique em "Novo Usuário".',
      );
    }

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              ds.spacing.lg,
              ds.spacing.lg,
              ds.spacing.lg,
              0,
            ),
            child: TrCard(
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCardHeader(ds),
                  _buildTableHeader(ds),
                  ..._paginatedUsers.map((user) => _buildTableRow(user, ds)),
                ],
              ),
            ),
          ),
        ),
        _buildPagination(ds),
      ],
    );
  }

  Widget _buildCardHeader(TrTheme ds) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.sm,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'USERS TABLE',
                style: ds.typography.titleMedium.copyWith(
                  fontWeight: FontWeight.bold,
                  color: ds.colors.foregroundColor,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    'Example of Valex Simple Table. ',
                    style: ds.typography.bodySmall.copyWith(
                      color: ds.colors.onSurfaceVariant,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      showTrToast(
                        context: context,
                        title: Text('Saiba mais clicado'),
                      );
                    },
                    child: Text(
                      'Learn more',
                      style: ds.typography.bodySmall.copyWith(
                        color: ds.colors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          TrIconButton(
            icon: TrIcons.moreVertical,
            onPressed: () {
              showTrToast(context: context, title: Text('Mais opções'));
            },
            tooltip: 'Mais opções',
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader(TrTheme ds) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ds.spacing.md,
        vertical: ds.spacing.sm,
      ),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        border: Border(
          top: BorderSide(color: ds.colors.outlineVariant),
          bottom: BorderSide(color: ds.colors.outlineVariant),
        ),
      ),
      child: Row(
        children: [
          TrDataTableHeaderCell(title: 'USER PHOTO', flex: 1),
          TrDataTableHeaderCell(title: 'NAME', flex: 2),
          TrDataTableHeaderCell(title: 'CREATED', flex: 2),
          TrDataTableHeaderCell(title: 'STATUS', flex: 2),
          TrDataTableHeaderCell(title: 'EMAIL', flex: 3),
          TrDataTableHeaderCell(title: 'ACTION', flex: 2),
        ],
      ),
    );
  }

  Widget _buildTableRow(_MockUser user, TrTheme ds) {
    return InkWell(
      onTap: () {
        showTrToast(
          context: context,
          title: Text('Navegando para detalhes de ${user.name}...'),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: ds.spacing.md,
          vertical: ds.spacing.xs,
        ),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: ds.colors.outlineVariant)),
        ),
        child: Row(
          children: [
            // USER PHOTO
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.centerLeft,
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: ds.colors.primaryContainer,
                  backgroundImage: NetworkImage(user.photoUrl),
                  child: Text(
                    user.name[0],
                    style: TextStyle(
                      fontSize: 12,
                      color: ds.colors.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
            ),
            // NAME
            Expanded(
              flex: 2,
              child: Text(
                user.name,
                style: ds.typography.bodyMedium.copyWith(
                  fontWeight: FontWeight.bold,
                  color: ds.colors.primary,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            // CREATED
            Expanded(
              flex: 2,
              child: Text(
                _formatDate(user.createdDate),
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
              ),
            ),
            // STATUS
            Expanded(
              flex: 2,
              child: Align(
                alignment: Alignment.centerLeft,
                child: _UserStatusBadge(status: user.status),
              ),
            ),
            // EMAIL
            Expanded(
              flex: 3,
              child: Text(
                user.email,
                style: ds.typography.bodySmall.copyWith(
                  color: ds.colors.onSurfaceVariant,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            // ACTION
            Expanded(
              flex: 2,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildActionButton(
                    onPressed: () {
                      showTrToast(
                        context: context,
                        title: Text('Buscar ${user.name}'),
                      );
                    },
                    icon: TrIcons.search,
                    backgroundColor: ds.colors.primary,
                    tooltip: 'Pesquisar',
                  ),
                  const SizedBox(width: 4),
                  _buildActionButton(
                    onPressed: () {
                      showTrToast(
                        context: context,
                        title: Text('Editar ${user.name}'),
                      );
                    },
                    icon: TrIcons.pencil,
                    backgroundColor: const Color(0xFF00C8FF),
                    tooltip: 'Editar',
                  ),
                  const SizedBox(width: 4),
                  _buildActionButton(
                    onPressed: () {
                      showTrToast(
                        context: context,
                        title: Text('Excluir ${user.name}'),
                      );
                    },
                    icon: const TrIconData(
                      PhosphorIcons.trash,
                      semanticLabel: 'Excluir',
                    ),
                    backgroundColor: ds.colors.error,
                    tooltip: 'Excluir',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required VoidCallback onPressed,
    required TrIconData icon,
    required Color backgroundColor,
    required String tooltip,
  }) {
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Tooltip(
        message: tooltip,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(4),
          child: Center(child: TrIcon(icon, size: 14, color: Colors.white)),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year;
    return '$day/$month/$year';
  }

  Widget _buildPagination(TrTheme ds) {
    if (_totalPages <= 1) return const SizedBox.shrink();

    final paginationState = CSPaginationState(
      page: _currentPage,
      pageSize: _pageSize,
      totalCount: _filteredUsers.length,
    );

    // ignore: deprecated_member_use
    return TrLegacyPagination(
      state: paginationState,
      onPageChanged: _onPageChanged,
      onPageSizeChanged: (pageSize) {
        // Atualizar page size se necessário
      },
      showPageSizeSelector: false,
      showResultsInfo: true,
      // ignore: deprecated_member_use
      variant: TrLegacyPaginationVariant.compact,
    );
  }

  Widget _buildMobileList(TrTheme ds) {
    if (_isLoading) {
      return Padding(
        padding: EdgeInsets.all(ds.spacing.md),
        child: Column(
          children: List.generate(
            5,
            (index) => Padding(
              padding: EdgeInsets.only(bottom: ds.spacing.sm),
              child: TrCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 18,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: ds.colors.surfaceContainerHighest,
                                  borderRadius: ds.borderRadius.xs,
                                ),
                              ),
                              SizedBox(height: ds.spacing.xs),
                              Container(
                                height: 12,
                                width: 120,
                                decoration: BoxDecoration(
                                  color: ds.colors.surfaceContainerHighest,
                                  borderRadius: ds.borderRadius.xs,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: ds.spacing.md),
                        Container(
                          height: 20,
                          width: 80,
                          decoration: BoxDecoration(
                            color: ds.colors.surfaceContainerHighest,
                            borderRadius: ds.borderRadius.xs,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: ds.spacing.sm),
                    Divider(color: ds.colors.outlineVariant),
                    SizedBox(height: ds.spacing.sm),
                    Container(
                      height: 12,
                      width: 200,
                      decoration: BoxDecoration(
                        color: ds.colors.surfaceContainerHighest,
                        borderRadius: ds.borderRadius.xs,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    if (_filteredUsers.isEmpty) {
      return TrEmptyState(
        icon: TrIcons.users,
        title: 'Nenhum usuário localizado',
        description: 'Ajuste os filtros ou clique em "Novo Usuário".',
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.all(ds.spacing.md),
            itemCount: _paginatedUsers.length,
            separatorBuilder: (context, index) =>
                SizedBox(height: ds.spacing.sm),
            itemBuilder: (context, index) {
              final user = _paginatedUsers[index];
              return _UserCard(user: user, ds: ds);
            },
          ),
        ),
        _buildPagination(ds),
      ],
    );
  }
}

class _UserStatusBadge extends StatelessWidget {
  final _UserStatus status;

  const _UserStatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    Color bgColor;
    Color textColor;

    switch (status) {
      case _UserStatus.active:
        bgColor = ds.colors.successContainer;
        textColor = ds.colors.success;
        break;
      case _UserStatus.banned:
        bgColor = ds.colors.errorContainer;
        textColor = ds.colors.error;
        break;
      case _UserStatus.pending:
        bgColor = ds.colors.warningContainer;
        textColor = ds.colors.warning;
        break;
      case _UserStatus.inactive:
        bgColor = ds.colors.surfaceContainerHighest;
        textColor = ds.colors.onSurfaceVariant;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        status.label,
        style: ds.typography.labelSmall.copyWith(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
      ),
    );
  }
}

class _UserCard extends StatelessWidget {
  const _UserCard({required this.user, required this.ds});

  final _MockUser user;
  final TrTheme ds;

  @override
  Widget build(BuildContext context) {
    return TrCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: ds.colors.primaryContainer,
                    backgroundImage: NetworkImage(user.photoUrl),
                    child: Text(
                      user.name[0],
                      style: TextStyle(
                        fontSize: 12,
                        color: ds.colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                  SizedBox(width: ds.spacing.sm),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.name,
                        style: ds.typography.bodyLarge.copyWith(
                          fontWeight: FontWeight.bold,
                          color: ds.colors.primary,
                        ),
                      ),
                      Text(
                        user.email,
                        style: ds.typography.bodySmall.copyWith(
                          color: ds.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              _UserStatusBadge(status: user.status),
            ],
          ),
          SizedBox(height: ds.spacing.sm),
          Divider(color: ds.colors.outlineVariant),
          SizedBox(height: ds.spacing.sm),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Criado em: ${_formatDate(user.createdDate)}',
                style: ds.typography.bodySmall,
              ),
              Row(
                children: [
                  _buildMobileActionButton(
                    onPressed: () {
                      showTrToast(
                        context: context,
                        title: Text('Buscar ${user.name}'),
                      );
                    },
                    icon: TrIcons.search,
                    backgroundColor: ds.colors.primary,
                  ),
                  const SizedBox(width: 4),
                  _buildMobileActionButton(
                    onPressed: () {
                      showTrToast(
                        context: context,
                        title: Text('Editar ${user.name}'),
                      );
                    },
                    icon: TrIcons.pencil,
                    backgroundColor: const Color(0xFF00C8FF),
                  ),
                  const SizedBox(width: 4),
                  _buildMobileActionButton(
                    onPressed: () {
                      showTrToast(
                        context: context,
                        title: Text('Excluir ${user.name}'),
                      );
                    },
                    icon: const TrIconData(
                      PhosphorIcons.trash,
                      semanticLabel: 'Excluir',
                    ),
                    backgroundColor: ds.colors.error,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileActionButton({
    required VoidCallback onPressed,
    required TrIconData icon,
    required Color backgroundColor,
  }) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(4),
        child: Center(child: TrIcon(icon, size: 14, color: Colors.white)),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year;
    return '$day/$month/$year';
  }
}

enum _UserStatus {
  active('Active'),
  banned('Banned'),
  pending('Pending'),
  inactive('In Active');

  const _UserStatus(this.label);
  final String label;
}

class _MockUser {
  final String id;
  final String name;
  final String photoUrl;
  final DateTime createdDate;
  final _UserStatus status;
  final String email;

  _MockUser({
    required this.id,
    required this.name,
    required this.photoUrl,
    required this.createdDate,
    required this.status,
    required this.email,
  });
}
