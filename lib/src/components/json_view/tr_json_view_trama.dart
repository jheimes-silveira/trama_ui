import 'package:material_ui/material_ui.dart';
import 'package:trama_json_view/trama_json_view.dart';
import 'package:trama_ui/src/theme/tr_theme.dart';

/// Derives a [TrJsonViewTheme] from trama_ui [TrTheme] tokens.
///
/// Use this to keep the JSON editor visually consistent with the rest of
/// the trama_ui design system.
TrJsonViewTheme trJsonViewThemeFromTrTheme(TrTheme theme) {
  return TrJsonViewTheme(style: trJsonViewStyleFromTrTheme(theme));
}

/// Derives a [TrJsonViewStyle] from trama_ui [TrTheme] tokens.
TrJsonViewStyle trJsonViewStyleFromTrTheme(TrTheme theme) {
  final colors = theme.colors;
  final base = theme.typography.bodySmall;
  TextStyle mono(Color color, {FontWeight? weight}) => base.copyWith(
    color: color,
    fontSize: 13,
    fontWeight: weight,
    fontFamily: 'JetBrains Mono',
    fontFamilyFallback: trJsonMonospaceFallback,
  );

  return TrJsonViewStyle(
    backgroundColor: colors.surface,
    surfaceColor: colors.surfaceVariant,
    toolbarColor: colors.surface,
    borderColor: colors.outlineVariant,
    textColor: colors.onSurface,
    mutedTextColor: colors.onSurfaceVariant,
    accentColor: colors.primary,
    keyColor: colors.primary,
    stringColor: colors.success,
    numberColor: colors.secondary,
    booleanColor: colors.tertiary,
    nullColor: colors.disabled,
    bracketColor: colors.onSurfaceVariant,
    errorColor: colors.error,
    matchColor: colors.warningContainer,
    activeMatchColor: colors.warning,
    hoverColor: colors.surfaceVariant,
    selectedColor: colors.primaryContainer,
    baseTextStyle: mono(colors.onSurface),
    keyTextStyle: mono(colors.primary, weight: FontWeight.w600),
    stringTextStyle: mono(colors.success),
    numberTextStyle: mono(colors.secondary),
    booleanTextStyle: mono(colors.tertiary),
    nullTextStyle: mono(colors.disabled, weight: FontWeight.w500),
    bracketTextStyle: mono(colors.onSurfaceVariant),
    toolbarTextStyle: theme.typography.labelMedium.copyWith(
      color: colors.onSurfaceVariant,
    ),
    statusTextStyle: theme.typography.labelSmall.copyWith(
      color: colors.onSurfaceVariant,
    ),
    radius: theme.borderRadius.md,
    borderWidth: theme.borderWidth,
  );
}
