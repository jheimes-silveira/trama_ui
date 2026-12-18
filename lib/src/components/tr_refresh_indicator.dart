import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Indicador nativo de pull-to-refresh estilizado com os tokens do [TrTheme].
class TrRefreshIndicator extends StatelessWidget {
  const TrRefreshIndicator({
    required this.onRefresh,
    required this.child,
    super.key,
    this.triggerMode = RefreshIndicatorTriggerMode.onEdge,
    this.displacement = 40,
    this.edgeOffset = 0,
  });

  final Future<void> Function() onRefresh;
  final Widget child;
  final RefreshIndicatorTriggerMode triggerMode;
  final double displacement;
  final double edgeOffset;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);
    return RefreshIndicator(
      onRefresh: onRefresh,
      triggerMode: triggerMode,
      displacement: displacement,
      edgeOffset: edgeOffset,
      color: ds.colors.primary,
      backgroundColor: ds.colors.surface,
      strokeWidth: 2,
      child: child,
    );
  }
}
