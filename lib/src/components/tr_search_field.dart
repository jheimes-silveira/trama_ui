import 'package:trama_ui/src/iconography/tr_icon.dart';
import 'package:trama_ui/src/iconography/tr_icons.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';
import 'package:material_ui/material_ui.dart';

class TrSearchField extends StatelessWidget {
  const TrSearchField({
    super.key,
    this.hintText = 'Buscar produtos...',
    this.onChanged,
    this.onSubmitted,
    this.controller,
    this.focusNode,
    this.autofocus = false,
    this.readOnly = false,
    this.onTap,
  });

  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final bool autofocus;
  final bool readOnly;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ds = TrTheme.of(context);

    return Container(
      decoration: BoxDecoration(
        borderRadius: ds.borderRadius.full,
        boxShadow: [
          BoxShadow(
            color: ds.colors.onSurface.withValues(alpha: 0.06),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        autofocus: autofocus,
        readOnly: readOnly,
        onTap: onTap,
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        style: ds.typography.bodyLarge.copyWith(color: ds.colors.onSurface),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: ds.typography.bodyLarge.copyWith(
            color: ds.colors.onSurfaceVariant.withValues(alpha: 0.7),
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.only(left: ds.spacing.md, right: ds.spacing.sm),
            child: TrIcon(TrIcons.search, color: ds.colors.primary, size: 20),
          ),
          prefixIconConstraints: const BoxConstraints(minWidth: 40),
          border: OutlineInputBorder(
            borderRadius: ds.borderRadius.full,
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: ds.borderRadius.full,
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: ds.borderRadius.full,
            borderSide: BorderSide(
              color: ds.colors.primary.withValues(alpha: 0.2),
              width: ds.borderWidth > 0 ? ds.borderWidth : 1.0,
            ),
          ),
          filled: true,
          fillColor: ds.colors.surface,
        ),
      ),
    );
  }
}
