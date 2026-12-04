import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:flutter/material.dart';

enum TrButtonVariant { primary, secondary, outline, text }

class TrButton extends StatelessWidget {
  const TrButton({
    required this.label,
    super.key,
    this.onPressed,
    this.variant = TrButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.height,
  });

  final String label;
  final VoidCallback? onPressed;
  final TrButtonVariant variant;
  final Widget? icon;
  final bool isLoading;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    final textStyle = ds.typography.labelLarge.copyWith(
      fontWeight: FontWeight.w700,
      letterSpacing: 0.8,
    );

    final buttonContent = isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.5,
              color: variant == TrButtonVariant.primary
                  ? ds.colors.onPrimary
                  : ds.colors.primary,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                icon!,
                SizedBox(width: ds.spacing.xs),
              ],
              Text(label, style: textStyle),
            ],
          );

    return SizedBox(
      height: height ?? 48,
      child: switch (variant) {
        TrButtonVariant.primary => ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: ds.colors.primary,
            foregroundColor: ds.colors.onPrimary,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: ds.borderRadius.sm),
            padding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
          ),
          child: buttonContent,
        ),
        TrButtonVariant.outline => OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: ds.colors.primary, width: 1.5),
            foregroundColor: ds.colors.primary,
            shape: RoundedRectangleBorder(borderRadius: ds.borderRadius.sm),
            padding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
          ),
          child: buttonContent,
        ),
        TrButtonVariant.text => TextButton(
          onPressed: isLoading ? null : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: ds.colors.primary,
            shape: RoundedRectangleBorder(borderRadius: ds.borderRadius.sm),
            padding: EdgeInsets.symmetric(horizontal: ds.spacing.md),
          ),
          child: buttonContent,
        ),
        TrButtonVariant.secondary => OutlinedButton(
          onPressed: isLoading ? null : onPressed,
          style: OutlinedButton.styleFrom(
            backgroundColor: ds.colors.surface,
            foregroundColor: ds.colors.onSurfaceVariant,
            side: BorderSide(color: ds.colors.outline),
            shape: RoundedRectangleBorder(borderRadius: ds.borderRadius.sm),
            padding: EdgeInsets.symmetric(horizontal: ds.spacing.lg),
          ),
          child: buttonContent,
        ),
      },
    );
  }
}
