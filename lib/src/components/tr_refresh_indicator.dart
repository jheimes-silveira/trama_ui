import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:material_ui/material_ui.dart';

class TrRefreshIndicator extends StatelessWidget {
  const TrRefreshIndicator({
    required this.onRefresh,
    required this.child,
    super.key,
    this.trigger = IndicatorTrigger.leadingEdge,
    this.triggerMode = IndicatorTriggerMode.onEdge,
    this.displacement = 40,
    this.edgeOffset = 0,
    this.leadingScrollIndicatorVisible = false,
    this.trailingScrollIndicatorVisible = false,
  });

  final Future<void> Function() onRefresh;
  final Widget child;
  final IndicatorTrigger trigger;
  final IndicatorTriggerMode triggerMode;
  final double displacement;
  final double edgeOffset;
  final bool leadingScrollIndicatorVisible;
  final bool trailingScrollIndicatorVisible;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return CustomRefreshIndicator(
      onRefresh: onRefresh,
      trigger: trigger,
      triggerMode: triggerMode,
      builder: (context, child, controller) {
        return Stack(
          children: [
            child,
            if (controller.state == IndicatorState.loading ||
                controller.state == IndicatorState.armed)
              Positioned(
                top: 20,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: ds.colors.surface,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: ds.colors.scrim.withValues(alpha: 0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation(ds.colors.primary),
                      strokeWidth: 2,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
      child: child,
    );
  }
}
