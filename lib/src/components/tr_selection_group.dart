import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:material_ui/material_ui.dart';

class TrSelectionItem<T> {
  TrSelectionItem({required this.value, required this.label});
  final T value;
  final String label;
}

@Deprecated(
  'Use TrSelectGroup instead. Will be removed in a future major version.',
)
class TrSelectionGroup<T> extends StatelessWidget {
  const TrSelectionGroup({
    required this.items,
    required this.onChanged,
    super.key,
    this.selectedValue,
  });
  final List<TrSelectionItem<T>> items;
  final T? selectedValue;
  final ValueChanged<T?> onChanged;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      decoration: BoxDecoration(
        color: ds.colors.surfaceVariant.withValues(alpha: 0.3),
        borderRadius: ds.borderRadius.md,
      ),
      padding: EdgeInsets.all(ds.spacing.xs),
      child: Row(
        children: items.map((item) {
          final isSelected = item.value == selectedValue;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(item.value),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: ds.spacing.sm),
                decoration: BoxDecoration(
                  color: isSelected ? ds.colors.surface : Colors.transparent,
                  borderRadius: ds.borderRadius.sm,
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: ds.colors.scrim.withValues(alpha: 0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Center(
                  child: Text(
                    item.label,
                    style: ds.typography.labelMedium.copyWith(
                      color: isSelected
                          ? ds.colors.primary
                          : ds.colors.onSurfaceVariant,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
