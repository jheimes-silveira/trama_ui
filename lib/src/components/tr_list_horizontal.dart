import 'package:trama_ui/src/components/card/card.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:material_ui/material_ui.dart';

enum CardSize { small, medium, large, productTile }

class TrListHorizontal extends StatelessWidget {
  const TrListHorizontal({
    required this.items,
    super.key,
    this.title,
    this.onPressedShowAll,
    this.size = CardSize.small,
  });

  final String? title;
  final VoidCallback? onPressedShowAll;
  final List<Widget> items;
  final CardSize size;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: ds.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null || onPressedShowAll != null) ...[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: ds.spacing.md),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title ?? '',
                      style: ds.typography.titleLarge.copyWith(
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.8,
                        color: ds.colors.onSurface,
                      ),
                    ),
                  ),
                  if (onPressedShowAll != null)
                    TextButton(
                      onPressed: onPressedShowAll,
                      style: TextButton.styleFrom(
                        foregroundColor: ds.colors.primary,
                        padding: EdgeInsets.symmetric(
                          horizontal: ds.spacing.sm,
                        ),
                        textStyle: ds.typography.labelLarge.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.2,
                        ),
                      ),
                      child: const Text('Ver tudo'),
                    ),
                ],
              ),
            ),
            SizedBox(height: ds.spacing.sm),
          ],
          _Body(size: size, items: items),
        ],
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.size, required this.items});

  final CardSize size;
  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return switch (size) {
      CardSize.small => _SmallList(items: items),
      CardSize.medium => _BannerList(items: items, variant: _BannerVariant.md),
      CardSize.large => _BannerList(items: items, variant: _BannerVariant.lg),
      CardSize.productTile => _ProductTileList(items: items),
    };
  }
}

class _SmallList extends StatelessWidget {
  const _SmallList({required this.items});

  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    if (items.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 96,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: ds.spacing.md),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => SizedBox(width: ds.spacing.sm),
        itemBuilder: (context, index) {
          return SizedBox(width: 220, child: items[index]);
        },
      ),
    );
  }
}

class _ProductTileList extends StatelessWidget {
  const _ProductTileList({required this.items});

  final List<Widget> items;

  static const double _tileWidth = 172;
  static const double _tileHeight = 340;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    if (items.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: _tileHeight,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: ds.spacing.md),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => SizedBox(width: ds.spacing.sm),
        itemBuilder: (context, index) {
          return SizedBox(
            width: _tileWidth,
            height: _tileHeight,
            child: items[index],
          );
        },
      ),
    );
  }
}

enum _BannerVariant { md, lg }

class _BannerList extends StatelessWidget {
  const _BannerList({required this.items, required this.variant});

  final List<Widget> items;
  final _BannerVariant variant;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    if (items.isEmpty) return const SizedBox.shrink();

    final width = MediaQuery.sizeOf(context).width;
    final height = switch (variant) {
      _BannerVariant.md => 160.0,
      _BannerVariant.lg => 200.0,
    };
    final cardWidthFactor = switch (variant) {
      _BannerVariant.md => 0.86,
      _BannerVariant.lg => 0.92,
    };

    return SizedBox(
      height: height,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: ds.spacing.md),
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => SizedBox(width: ds.spacing.sm),
        itemBuilder: (context, index) {
          return SizedBox(
            width: width * cardWidthFactor,
            child: TrCard(
              padding: EdgeInsets.zero,
              child: ClipRRect(
                borderRadius: ds.borderRadius.lg,
                child: items[index],
              ),
            ),
          );
        },
      ),
    );
  }
}
