import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icon_data.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:material_ui/material_ui.dart';

class TrCategoryItemChip extends StatelessWidget {
  const TrCategoryItemChip({
    required this.label,
    required this.icon,
    super.key,
    this.isSelected = false,
    this.onTap,
  });

  final String label;
  final TrIconData icon;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            height: 56,
            width: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? ds.colors.primary : ds.colors.surface,
              boxShadow: [
                if (isSelected)
                  BoxShadow(
                    color: ds.colors.primary.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  )
                else
                  BoxShadow(
                    color: ds.colors.onSurface.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
              ],
              border: Border.all(
                color: isSelected
                    ? ds.colors.primary
                    : ds.colors.outlineVariant.withValues(alpha: 0.5),
              ),
            ),
            child: Center(
              child: TrIcon(
                icon,
                size: 24,
                color: isSelected
                    ? ds.colors.onPrimary
                    : ds.colors.onSurfaceVariant,
              ),
            ),
          ),
          SizedBox(height: ds.spacing.xs),
          Text(
            label,
            textAlign: TextAlign.center,
            style: ds.typography.labelSmall.copyWith(
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              color: isSelected
                  ? ds.colors.primary
                  : ds.colors.onSurfaceVariant,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
