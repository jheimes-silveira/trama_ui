import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/components/paged_grid_view/tr_pagination.dart';
import 'package:trama_ui/src/components/tr_skeleton.dart';

/// Sliver em grade alinhada com carregamento incremental.
class TrSliverPagedGridView extends StatefulWidget {
  const TrSliverPagedGridView({
    required this.itemCount,
    required this.itemBuilder,
    required this.perPage,
    required this.hasMore,
    required this.onLoadMore,
    required this.hostScrollController,
    super.key,
    this.lastLoadedPage = 1,
    this.loadMoreThreshold = 200,
    this.showLoadingOverlay = true,
    this.crossAxisCount = 2,
    this.crossAxisSpacing = 0,
    this.mainAxisSpacing = 0,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;

  /// Corresponde a `per_page` na API.
  final int perPage;

  /// Quando `false`, [onLoadMore] não é disparado.
  final bool hasMore;

  /// Carrega a próxima página.
  final Future<void> Function(TrPaginationLoadRequest request) onLoadMore;

  /// Scroll controller do `CustomScrollView` pai.
  final ScrollController hostScrollController;

  final int lastLoadedPage;
  final double loadMoreThreshold;
  final bool showLoadingOverlay;
  final int crossAxisCount;
  final double crossAxisSpacing;
  final double mainAxisSpacing;

  @override
  State<TrSliverPagedGridView> createState() => TrSliverPagedGridViewState();
}

class TrSliverPagedGridViewState extends State<TrSliverPagedGridView> {
  late int _lastLoadedPage;
  bool _loadMoreInProgress = false;

  TrPaginationState get paginationState => TrPaginationState(
    page: _lastLoadedPage,
    perPage: widget.perPage,
    hasNextPage: widget.hasMore,
  );

  @override
  void initState() {
    super.initState();
    _lastLoadedPage = widget.lastLoadedPage;
    widget.hostScrollController.addListener(_onScroll);
  }

  @override
  void didUpdateWidget(covariant TrSliverPagedGridView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.lastLoadedPage != oldWidget.lastLoadedPage) {
      _lastLoadedPage = widget.lastLoadedPage;
    }
    if (widget.hostScrollController != oldWidget.hostScrollController) {
      oldWidget.hostScrollController.removeListener(_onScroll);
      widget.hostScrollController.addListener(_onScroll);
    }
  }

  @override
  void dispose() {
    widget.hostScrollController.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    if (_loadMoreInProgress || !widget.hasMore || widget.itemCount == 0) {
      return;
    }
    if (!widget.hostScrollController.hasClients) {
      return;
    }
    final position = widget.hostScrollController.position;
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

    return SliverList.builder(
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
      return TrSkeleton(
        child: widget.itemCount > 0
            ? widget.itemBuilder(context, 0)
            : const SizedBox(height: 200, child: Card()),
      );
    }
    return widget.itemBuilder(context, index);
  }
}
