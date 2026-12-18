import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

class TrCarouselSlider extends StatefulWidget {
  const TrCarouselSlider({super.key, this.items, this.headline, this.subhead});

  final List<Widget>? items;
  final String? headline;
  final String? subhead;

  @override
  State<TrCarouselSlider> createState() => _DSCarouselSliderState();
}

class _DSCarouselSliderState extends State<TrCarouselSlider> {
  static const int _initialInfinitePage = 10000;

  late final PageController _pageController;
  Timer? _autoPlayTimer;
  int _currentIndex = 0;

  bool get _hasMultipleItems => (widget.items?.length ?? 0) > 1;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: _hasMultipleItems ? _initialInfinitePage : 0,
    );
    _startAutoPlay();
  }

  @override
  void didUpdateWidget(TrCarouselSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if ((oldWidget.items?.length ?? 0) != (widget.items?.length ?? 0)) {
      _currentIndex = 0;
      _autoPlayTimer?.cancel();
      _startAutoPlay();
    }
  }

  @override
  void dispose() {
    _autoPlayTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoPlay() {
    if (!_hasMultipleItems) return;
    _autoPlayTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted || !_pageController.hasClients) return;
      final nextPage = (_pageController.page?.round() ?? 0) + 1;
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final items = widget.items ?? const <Widget>[];
    if (items.isEmpty) return const SizedBox.shrink();

    const height = 180.0;

    final overlay =
        (widget.headline?.trim().isNotEmpty ?? false) ||
            (widget.subhead?.trim().isNotEmpty ?? false)
        ? _TextOverlay(headline: widget.headline, subhead: widget.subhead)
        : null;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          margin: EdgeInsets.symmetric(horizontal: ds.spacing.md),
          decoration: BoxDecoration(
            borderRadius: ds.borderRadius.lg,
            boxShadow: [
              BoxShadow(
                color: ds.colors.onSurface.withValues(alpha: 0.1),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: ds.borderRadius.lg,
            child: SizedBox(
              height: height,
              width: double.infinity,
              child: PageView.builder(
                controller: _pageController,
                itemCount: items.length > 1 ? null : items.length,
                onPageChanged: (page) {
                  if (!mounted) return;
                  setState(() => _currentIndex = page % items.length);
                },
                itemBuilder: (context, index) {
                  final child = items[index % items.length];
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      ColoredBox(
                        color: ds.colors.surfaceContainerHighest,
                        child: child,
                      ),
                      ?overlay,
                    ],
                  );
                },
              ),
            ),
          ),
        ),
        if (items.length > 1) ...[
          SizedBox(height: ds.spacing.md),
          _DotsIndicator(count: items.length, currentIndex: _currentIndex),
        ],
      ],
    );
  }
}

class _DotsIndicator extends StatelessWidget {
  const _DotsIndicator({required this.count, required this.currentIndex});

  final int count;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.elasticOut,
          width: isActive ? 24 : 8,
          height: 6,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: isActive
                ? ds.colors.primary
                : ds.colors.primary.withValues(alpha: 0.2),
            borderRadius: ds.borderRadius.full,
          ),
        );
      }),
    );
  }
}

class _TextOverlay extends StatelessWidget {
  const _TextOverlay({required this.headline, required this.subhead});

  final String? headline;
  final String? subhead;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    final overlayForeground = Theme.of(context).brightness == Brightness.dark
        ? ds.colors.onSurface
        : ds.colors.onInverseSurface;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          stops: const [0, 0.4, 0.8],
          colors: [
            ds.colors.scrim.withValues(alpha: 0.7),
            ds.colors.scrim.withValues(alpha: 0.2),
            ds.colors.scrim.withValues(alpha: 0),
          ],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(ds.spacing.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (headline?.trim().isNotEmpty ?? false)
              Text(
                headline!.trim(),
                style: ds.typography.headlineMedium.copyWith(
                  color: overlayForeground,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            if (subhead?.trim().isNotEmpty ?? false) ...[
              SizedBox(height: ds.spacing.xxs),
              Text(
                subhead!.trim(),
                style: ds.typography.bodyMedium.copyWith(
                  color: overlayForeground.withValues(alpha: 0.85),
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
