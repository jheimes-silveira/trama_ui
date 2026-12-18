import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/paged_grid_view/tr_pagination.dart';
import 'package:trama_ui/src/components/tr_skeleton.dart';

/// [GridView] em grade alinhada com carregamento incremental.
class TrPagedGridView extends StatefulWidget {
  const TrPagedGridView({
    required this.itemCount,
    required this.itemBuilder,
    required this.perPage,
    required this.hasMore,
    required this.onLoadMore,
    super.key,
    this.lastLoadedPage = 1,
    this.loadMoreThreshold = 200,
    this.showLoadingOverlay = true,
    this.padding,
    this.crossAxisCount = 2,
    this.crossAxisSpacing = 0,
    this.mainAxisSpacing = 0,
    this.controller,
    this.hostScrollController,
    this.physics,
    this.shrinkWrap = false,
    this.primary,
    this.reverse = false,
    this.clipBehavior = Clip.hardEdge,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  /// Corresponde a `per_page` na API (ex.: até 200 na Nuvemshop).
  final int perPage;

  /// Quando `false`, [onLoadMore] não é disparado (ex.: não há `Link` `next`).
  final bool hasMore;

  /// Carrega a próxima página;
  /// ao concluir com sucesso o estado interno avança a página.
  final Future<void> Function(TrPaginationLoadRequest request) onLoadMore;

  /// Página mais alta já presente na lista na montagem inicial (base 1).
  /// Padrão: primeira página já carregada.
  final int lastLoadedPage;

  /// Distância ao fim do scroll, em pixels, para iniciar o carregamento.
  final double loadMoreThreshold;

  /// Indicador sobreposto ao rodapé durante [onLoadMore].
  final bool showLoadingOverlay;

  final EdgeInsetsGeometry? padding;
  final int crossAxisCount;
  final double crossAxisSpacing;
  final double mainAxisSpacing;

  final ScrollController? controller;

  /// Scroll externo (ex.: [ListView] pai) usado para detectar
  /// o fim do conteúdo quando o grid usa [shrinkWrap] +
  /// [NeverScrollableScrollPhysics] dentro de outro scroll.
  final ScrollController? hostScrollController;

  final ScrollPhysics? physics;
  final bool shrinkWrap;
  final bool? primary;
  final bool reverse;
  final Clip clipBehavior;

  @override
  State<TrPagedGridView> createState() => TrPagedGridViewState();
}

class TrPagedGridViewState extends State<TrPagedGridView> {
  late ScrollController _listenController;
  late ScrollController _gridController;
  bool _ownsListenController = false;
  bool _ownsGridController = false;
  late int _lastLoadedPage;
  bool _loadMoreInProgress = false;

  /// Snapshot do estado de paginação mantido pela view
  /// (última página carregada com sucesso).
  TrPaginationState get paginationState => TrPaginationState(
    page: _lastLoadedPage,
    perPage: widget.perPage,
    hasNextPage: widget.hasMore,
  );

  @override
  void initState() {
    super.initState();
    _lastLoadedPage = widget.lastLoadedPage;
    final host = widget.hostScrollController;
    final explicit = widget.controller;
    if (host != null) {
      _listenController = host;
      _ownsListenController = false;
      if (explicit != null) {
        _gridController = explicit;
        _ownsGridController = false;
      } else {
        _gridController = ScrollController();
        _ownsGridController = true;
      }
    } else if (explicit != null) {
      _listenController = explicit;
      _gridController = explicit;
      _ownsListenController = false;
      _ownsGridController = false;
    } else {
      final c = ScrollController();
      _listenController = c;
      _gridController = c;
      _ownsListenController = true;
      _ownsGridController = false;
    }
    _listenController.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(covariant TrPagedGridView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.lastLoadedPage != oldWidget.lastLoadedPage) {
      _lastLoadedPage = widget.lastLoadedPage;
    }
  }

  @override
  void dispose() {
    _listenController.removeListener(_onScroll);
    if (identical(_listenController, _gridController)) {
      if (_ownsListenController) {
        _listenController.dispose();
      }
    } else {
      if (_ownsGridController) {
        _gridController.dispose();
      }
      if (_ownsListenController) {
        _listenController.dispose();
      }
    }
    super.dispose();
  }

  void _onScroll() {
    if (_loadMoreInProgress || !widget.hasMore || widget.itemCount == 0) {
      return;
    }
    if (!_listenController.hasClients) {
      return;
    }
    final position = _listenController.position;
    final threshold = widget.loadMoreThreshold;
    if (position.pixels >= position.maxScrollExtent - threshold) {
      _scheduleLoadMore();
    }
  }

  Future<void> _scheduleLoadMore() async {
    if (_loadMoreInProgress || !widget.hasMore) {
      return;
    }
    final nextPage = _lastLoadedPage + 1;
    final request = TrPaginationLoadRequest(
      page: nextPage,
      perPage: widget.perPage,
    );
    setState(() => _loadMoreInProgress = true);
    try {
      await widget.onLoadMore(request);
      if (!mounted) {
        return;
      }
      setState(() {
        _lastLoadedPage = nextPage;
        _loadMoreInProgress = false;
      });
    } on TrPaginationLoadDropped {
      if (mounted) {
        setState(() => _loadMoreInProgress = false);
      }
    } catch (_) {
      if (mounted) {
        setState(() => _loadMoreInProgress = false);
      }
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    final showSkeleton = _loadMoreInProgress && widget.showLoadingOverlay;
    final totalItems = showSkeleton
        ? widget.itemCount + widget.crossAxisCount
        : widget.itemCount;

    final crossAxisCount = widget.crossAxisCount.clamp(1, 100);
    final rowCount = (totalItems / crossAxisCount).ceil();

    return ListView.builder(
      padding: widget.padding,
      controller: _gridController,
      physics: widget.physics,
      shrinkWrap: widget.shrinkWrap,
      primary: widget.primary,
      reverse: widget.reverse,
      clipBehavior: widget.clipBehavior,
      itemCount: rowCount,
      itemBuilder: (context, rowIndex) {
        final start = rowIndex * crossAxisCount;
        return Padding(
          padding: EdgeInsets.only(
            bottom: rowIndex < rowCount - 1 ? widget.mainAxisSpacing : 0,
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var col = 0; col < crossAxisCount; col++) ...[
                  if (col > 0) SizedBox(width: widget.crossAxisSpacing),
                  Expanded(
                    child: start + col < totalItems
                        ? _buildItem(context, start + col)
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildItem(BuildContext context, int index) {
    if (index >= widget.itemCount) {
      return TrSkeleton(child: widget.itemBuilder(context, 0));
    }
    return widget.itemBuilder(context, index);
  }
}
