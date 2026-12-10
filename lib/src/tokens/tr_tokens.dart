import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/src/tokens/tr_border_radius.dart';
import 'package:trama_ui/src/tokens/tr_breakpoints.dart';
import 'package:trama_ui/src/tokens/tr_colors.dart';
import 'package:trama_ui/src/tokens/tr_shadows.dart';
import 'package:trama_ui/src/tokens/tr_spacing.dart';
import 'package:trama_ui/src/tokens/tr_typography.dart';

/// Acesso estático e previsível aos tokens do Design System **trama_ui**.
///
/// Convenções de acesso:
/// - Cores: `TrTokens.colorPrimary`, `TrTokens.colorSurface`, etc.
/// - Espaçamentos: `TrTokens.spaceXxs`, `TrTokens.spaceMd`, etc.
/// - Raios de borda: `TrTokens.radiusSm`, `TrTokens.radiusMd`, etc.
/// - Tipografia: `TrTokens.textDisplayLarge`, `TrTokens.textBodyMedium`, etc.
/// - Sombras: `TrTokens.shadowSm`, `TrTokens.shadowMd`, etc.
/// - Breakpoints: `TrTokens.breakpointMobile`, `TrTokens.breakpointTablet`, etc.
///
/// Para valores dinâmicos sensíveis ao tema ativo (claro/escuro), utilize
/// `TrTheme.of(context)`.
class TrTokens {
  TrTokens._();

  // ---------------------------------------------------------------------------
  // Conjuntos padrão de ThemeExtension
  // ---------------------------------------------------------------------------
  static final TrColors colorsLight = TrColors.light();
  static final TrColors colorsDark = TrColors.dark();
  static final TrSpacing spacing = TrSpacing.regular();
  static final TrBorderRadius borderRadius = TrBorderRadius.regular();
  static final TrTypography typography = TrTypography.regular();
  static final TrShadows shadows = TrShadows.regular();

  // ---------------------------------------------------------------------------
  // Cores (padrão claro)
  // ---------------------------------------------------------------------------
  static const Color colorPrimary = Color(0xFF6366F1);
  static const Color colorPrimaryContainer = Color(0xFFE0E7FF);
  static const Color colorOnPrimary = Color(0xFFFFFFFF);
  static const Color colorOnPrimaryContainer = Color(0xFF1E1B4B);

  static const Color colorSecondary = Color(0xFF8B5CF6);
  static const Color colorSecondaryContainer = Color(0xFFEDE9FE);
  static const Color colorOnSecondary = Color(0xFFFFFFFF);
  static const Color colorOnSecondaryContainer = Color(0xFF3B0764);

  static const Color colorTertiary = Color(0xFFEC4899);
  static const Color colorTertiaryContainer = Color(0xFFFCE7F3);
  static const Color colorOnTertiary = Color(0xFFFFFFFF);
  static const Color colorOnTertiaryContainer = Color(0xFF4A044E);

  static const Color colorBackground = Color(0xFFF8FAFC);
  static const Color colorSurface = Color(0xFFFFFFFF);
  static const Color colorSurfaceVariant = Color(0xFFF1F5F9);
  static const Color colorSurfaceContainerHighest = Color(0xFFE2E8F0);
  static const Color colorOnSurface = Color(0xFF1E293B);
  static const Color colorOnSurfaceVariant = Color(0xFF64748B);

  static const Color colorError = Color(0xFFEF4444);
  static const Color colorErrorContainer = Color(0xFFFEE2E2);
  static const Color colorOnError = Color(0xFFFFFFFF);
  static const Color colorOnErrorContainer = Color(0xFF7F1D1D);

  static const Color colorSuccess = Color(0xFF22C55E);
  static const Color colorSuccessContainer = Color(0xFFDCFCE7);
  static const Color colorOnSuccessContainer = Color(0xFF14532D);

  static const Color colorWarning = Color(0xFFF59E0B);
  static const Color colorWarningContainer = Color(0xFFFEF3C7);
  static const Color colorOnWarning = Color(0xFF78350F);
  static const Color colorOnWarningContainer = Color(0xFF78350F);

  static const Color colorOutline = Color(0xFFCBD5E1);
  static const Color colorOutlineVariant = Color(0xFFE2E8F0);
  static const Color colorDisabled = Color(0xFF94A3B8);
  static const Color colorScrim = Color(0xFF000000);

  // ---------------------------------------------------------------------------
  // Espaçamentos
  // ---------------------------------------------------------------------------
  static const double spaceXxs = 4;
  static const double spaceXs = 8;
  static const double spaceSm = 12;
  static const double spaceMd = 16;
  static const double spaceLg = 24;
  static const double spaceXl = 32;
  static const double spaceXxl = 48;
  static const double spaceXxxl = 56;
  static const double spaceXxxxl = 64;

  // ---------------------------------------------------------------------------
  // Raios de borda
  // ---------------------------------------------------------------------------
  static const BorderRadius radiusZero = BorderRadius.zero;
  static const BorderRadius radiusXs = BorderRadius.all(Radius.circular(4));
  static const BorderRadius radiusSm = BorderRadius.all(Radius.circular(8));
  static const BorderRadius radiusMd = BorderRadius.all(Radius.circular(12));
  static const BorderRadius radiusLg = BorderRadius.all(Radius.circular(24));
  static const BorderRadius radiusXl = BorderRadius.all(Radius.circular(32));
  static const BorderRadius radiusFull = BorderRadius.all(Radius.circular(100));

  // ---------------------------------------------------------------------------
  // Tipografia
  // ---------------------------------------------------------------------------
  static const TextStyle textDisplayLarge = TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.w900,
    letterSpacing: -1,
  );
  static const TextStyle textDisplayMedium = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.5,
  );
  static const TextStyle textHeadlineLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle textHeadlineMedium = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle textHeadlineSmall = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle textTitleLarge = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle textTitleMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle textTitleSmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle textBodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
  );
  static const TextStyle textBodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );
  static const TextStyle textBodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
  );
  static const TextStyle textLabelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );
  static const TextStyle textLabelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
  );
  static const TextStyle textLabelSmall = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
  );

  // ---------------------------------------------------------------------------
  // Sombras
  // ---------------------------------------------------------------------------
  static const BoxShadow shadowNone = BoxShadow(color: Colors.transparent);
  static const BoxShadow shadowSm = BoxShadow(
    color: Color(0x14000000),
    blurRadius: 8,
    offset: Offset(0, 2),
  );
  static const BoxShadow shadowMd = BoxShadow(
    color: Color(0x1A000000),
    blurRadius: 16,
    offset: Offset(0, 4),
  );
  static const BoxShadow shadowLg = BoxShadow(
    color: Color(0x26000000),
    blurRadius: 24,
    offset: Offset(0, 8),
  );

  // ---------------------------------------------------------------------------
  // Breakpoints
  // ---------------------------------------------------------------------------
  static const double breakpointMobile = TrBreakpoints.mobile;
  static const double breakpointTablet = TrBreakpoints.tablet;
  static const double breakpointDesktop = TrBreakpoints.desktop;
}
