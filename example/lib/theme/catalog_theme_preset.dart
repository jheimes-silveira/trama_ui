import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Identificadores dos arquétipos de tema disponíveis na vitrine do catálogo.
enum CatalogThemeId {
  /// Tema padrão do Trama UI (índigo e violeta equilibrados).
  tramaDefault,

  /// Tema corporativo compacto em azul petróleo e grafite sóbrio.
  corporate,

  /// Tema orgânico suave em verde sálvia, terracota e superfícies quentes.
  organic,

  /// Tema editorial de alto contraste com cantos retos e bordas marcantes.
  editorial,
}

/// Definição imutável de um preset visual completo (claro e escuro) do
/// catálogo de documentação do Trama UI.
@immutable
class CatalogThemePreset {
  /// Cria um [CatalogThemePreset].
  const CatalogThemePreset({
    required this.id,
    required this.name,
    required this.description,
    required this.previewColors,
    required this.previewBorderRadius,
    required ThemeData Function() lightBuilder,
    required ThemeData Function() darkBuilder,
    this.previewBorderWidth = 1.0,
  }) : _lightBuilder = lightBuilder,
       _darkBuilder = darkBuilder;

  /// Identificador único do preset.
  final CatalogThemeId id;

  /// Nome curto exibido no seletor de temas.
  final String name;

  /// Descrição curta da personalidade visual do preset.
  final String description;

  /// Amostra de 3 cores representativas: primária, secundária e superfície.
  final List<Color> previewColors;

  /// Raio de borda representativo usado na miniatura do seletor.
  final BorderRadius previewBorderRadius;

  /// Espessura de borda representativa usada na miniatura do seletor.
  final double previewBorderWidth;

  final ThemeData Function() _lightBuilder;
  final ThemeData Function() _darkBuilder;

  /// Constrói o [ThemeData] claro completo para este preset.
  ThemeData lightTheme() => _lightBuilder();

  /// Constrói o [ThemeData] escuro completo para este preset.
  ThemeData darkTheme() => _darkBuilder();
}

/// Lista canônica e imutável com os 4 presets contrastantes da vitrine.
final List<CatalogThemePreset> catalogThemePresets =
    List<CatalogThemePreset>.unmodifiable(<CatalogThemePreset>[
      CatalogThemePreset(
        id: CatalogThemeId.tramaDefault,
        name: 'Trama Padrão',
        description: 'Índigo e violeta equilibrados',
        previewColors: <Color>[
          _tramaDefaultLightColors.primary,
          _tramaDefaultLightColors.secondary,
          _tramaDefaultLightColors.surface,
        ],
        previewBorderRadius: TrBorderRadius.regular().md,
        lightBuilder: _buildTramaDefaultLight,
        darkBuilder: _buildTramaDefaultDark,
      ),
      CatalogThemePreset(
        id: CatalogThemeId.corporate,
        name: 'Corporativo',
        description: 'Azul petróleo compacto e sóbrio',
        previewColors: <Color>[
          _corporateLightColors.primary,
          _corporateLightColors.secondary,
          _corporateLightColors.surface,
        ],
        previewBorderRadius: _corporateRadii.md,
        lightBuilder: _buildCorporateLight,
        darkBuilder: _buildCorporateDark,
      ),
      CatalogThemePreset(
        id: CatalogThemeId.organic,
        name: 'Orgânico',
        description: 'Sálvia e terracota suaves e amplos',
        previewColors: <Color>[
          _organicLightColors.primary,
          _organicLightColors.secondary,
          _organicLightColors.surface,
        ],
        previewBorderRadius: _organicRadii.md,
        lightBuilder: _buildOrganicLight,
        darkBuilder: _buildOrganicDark,
      ),
      CatalogThemePreset(
        id: CatalogThemeId.editorial,
        name: 'Editorial',
        description: 'Alto contraste, cantos retos e bordas fortes',
        previewColors: <Color>[
          _editorialLightColors.primary,
          _editorialLightColors.secondary,
          _editorialLightColors.surface,
        ],
        previewBorderRadius: _editorialRadii.md,
        previewBorderWidth: 2.0,
        lightBuilder: _buildEditorialLight,
        darkBuilder: _buildEditorialDark,
      ),
    ]);

/// Retorna o [CatalogThemePreset] correspondente a [id].
CatalogThemePreset catalogThemePresetById(CatalogThemeId id) {
  return catalogThemePresets.firstWhere((preset) => preset.id == id);
}

String _safeGoogleFontFamily(
  String fallbackFamily,
  TextStyle Function() googleFontBuilder,
) {
  if (!GoogleFonts.config.allowRuntimeFetching) {
    return fallbackFamily;
  }
  try {
    return googleFontBuilder().fontFamily ?? fallbackFamily;
  } catch (_) {
    return fallbackFamily;
  }
}

TrTypography _typographyWithFontFamily(TrTypography base, String fontFamily) {
  return TrTypography(
    displayLarge: base.displayLarge.copyWith(fontFamily: fontFamily),
    displayMedium: base.displayMedium.copyWith(fontFamily: fontFamily),
    headlineLarge: base.headlineLarge.copyWith(fontFamily: fontFamily),
    headlineMedium: base.headlineMedium.copyWith(fontFamily: fontFamily),
    headlineSmall: base.headlineSmall.copyWith(fontFamily: fontFamily),
    titleLarge: base.titleLarge.copyWith(fontFamily: fontFamily),
    titleMedium: base.titleMedium.copyWith(fontFamily: fontFamily),
    titleSmall: base.titleSmall.copyWith(fontFamily: fontFamily),
    bodyLarge: base.bodyLarge.copyWith(fontFamily: fontFamily),
    bodyMedium: base.bodyMedium.copyWith(fontFamily: fontFamily),
    bodySmall: base.bodySmall.copyWith(fontFamily: fontFamily),
    labelLarge: base.labelLarge.copyWith(fontFamily: fontFamily),
    labelMedium: base.labelMedium.copyWith(fontFamily: fontFamily),
    labelSmall: base.labelSmall.copyWith(fontFamily: fontFamily),
  );
}

// ---------------------------------------------------------------------------
// 1. Trama Padrão (Índigo / Violeta equilibrados, fonte Outfit)
// ---------------------------------------------------------------------------

final TrColors _tramaDefaultLightColors = TrColors.light().copyWith(
  // Ajuste fino para garantir WCAG 2.1 AA mantendo a identidade Índigo/Violeta
  primary: const Color(0xFF4F46E5), // Indigo 600 (>= 6.2:1 sobre branco)
  secondary: const Color(0xFF7C3AED), // Violet 600
  error: const Color(0xFFDC2626), // Red 600 (>= 4.8:1 sobre branco)
  onSurfaceVariant: const Color(0xFF475569), // Slate 600 (>= 7.5:1)
  outline: const Color(0xFF64748B), // Slate 500 (>= 4.7:1)
  splashColor: const Color(0x334F46E5),
  highlightColor: const Color(0x1F4F46E5),
);

ThemeData _buildTramaDefaultLight() {
  final fontFamily = _safeGoogleFontFamily('Outfit', GoogleFonts.outfit);

  return TrTheme.light(
    colors: _tramaDefaultLightColors,
    typography: _typographyWithFontFamily(TrTypography.regular(), fontFamily),
    spacing: TrSpacing.regular(),
    borderRadius: TrBorderRadius.regular(),
    shadows: TrShadows.regular(),
    borderWidth: 1.0,
    fontFamily: fontFamily,
  );
}

ThemeData _buildTramaDefaultDark() {
  final fontFamily = _safeGoogleFontFamily('Outfit', GoogleFonts.outfit);
  final colors = TrColors.dark().copyWith(
    // Ajuste fino para garantir WCAG 2.1 AA no tema escuro
    onError: const Color(0xFF450A0A), // Red 950 (>= 5.8:1 sobre Red 400)
    outline: const Color(0xFF7C8DA3), // >= 3.8:1 sobre Slate 800
  );

  return TrTheme.dark(
    colors: colors,
    typography: _typographyWithFontFamily(TrTypography.regular(), fontFamily),
    spacing: TrSpacing.regular(),
    borderRadius: TrBorderRadius.regular(),
    shadows: TrShadows.regular(),
    borderWidth: 1.0,
    fontFamily: fontFamily,
  );
}

// ---------------------------------------------------------------------------
// 2. Corporativo / Compacto (Azul petróleo / Grafite, fonte Inter)
// ---------------------------------------------------------------------------

final TrBorderRadius _corporateRadii = TrBorderRadius(
  zero: BorderRadius.zero,
  xs: BorderRadius.circular(2),
  sm: BorderRadius.circular(4),
  md: BorderRadius.circular(6),
  lg: BorderRadius.circular(8),
  xl: BorderRadius.circular(12),
  full: BorderRadius.circular(16),
);

const TrSpacing _corporateSpacing = TrSpacing(
  xxs: 3,
  xs: 6,
  sm: 10,
  md: 13,
  lg: 20,
  xl: 26,
  xxl: 40,
  xxxl: 48,
  xxxxl: 54,
);

const TrShadows _corporateShadows = TrShadows(
  none: BoxShadow(color: Colors.transparent),
  sm: BoxShadow(color: Color(0x0D000000), blurRadius: 4, offset: Offset(0, 1)),
  md: BoxShadow(color: Color(0x12000000), blurRadius: 8, offset: Offset(0, 2)),
  lg: BoxShadow(color: Color(0x1A000000), blurRadius: 14, offset: Offset(0, 4)),
);

const TrColors _corporateLightColors = TrColors(
  primary: Color(0xFF0F5C73),
    primaryContainer: Color(0xFFD6EEF5),
    onPrimaryContainer: Color(0xFF062C38),
    secondary: Color(0xFF334E68),
    secondaryContainer: Color(0xFFD9E2EC),
    onSecondaryContainer: Color(0xFF102A43),
    tertiary: Color(0xFF0E7490),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFCFFAFE),
    onTertiaryContainer: Color(0xFF083344),
    background: Color(0xFFF4F6F8),
    surface: Color(0xFFFFFFFF),
    surfaceVariant: Color(0xFFEDF1F5),
    surfaceContainerHighest: Color(0xFFDFE6ED),
    backgroundColor: Color(0xFFFFFFFF),
    foregroundColor: Color(0xFF102A43),
    inverseSurface: Color(0xFF102A43),
    onInverseSurface: Color(0xFFF0F4F8),
    inversePrimary: Color(0xFF56C2DF),
    error: Color(0xFFB91C1C),
    errorContainer: Color(0xFFFEE2E2),
    onErrorContainer: Color(0xFF7F1D1D),
    success: Color(0xFF15803D),
    successContainer: Color(0xFFDCFCE7),
    onSuccessContainer: Color(0xFF14532D),
    onPrimary: Color(0xFFFFFFFF),
    onSecondary: Color(0xFFFFFFFF),
    onSurface: Color(0xFF102A43),
    onSurfaceVariant: Color(0xFF486581),
    onError: Color(0xFFFFFFFF),
    outline: Color(0xFF627D98),
    outlineVariant: Color(0xFFCBD5E1),
    scrim: Color(0xFF000000),
    disabled: Color(0xFF829AB1),
    splashColor: Color(0x330F5C73),
    highlightColor: Color(0x1F0F5C73),
    warning: Color(0xFFB45309),
  warningContainer: Color(0xFFFEF3C7),
  onWarningContainer: Color(0xFF78350F),
  onWarning: Color(0xFFFFFFFF),
);

ThemeData _buildCorporateLight() {
  final fontFamily = _safeGoogleFontFamily('Inter', GoogleFonts.inter);
  return TrTheme.light(
    colors: _corporateLightColors,
    typography: _typographyWithFontFamily(TrTypography.regular(), fontFamily),
    spacing: _corporateSpacing,
    borderRadius: _corporateRadii,
    shadows: _corporateShadows,
    borderWidth: 1.0,
    fontFamily: fontFamily,
  );
}

ThemeData _buildCorporateDark() {
  final fontFamily = _safeGoogleFontFamily('Inter', GoogleFonts.inter);
  const colors = TrColors(
    primary: Color(0xFF56C2DF),
    primaryContainer: Color(0xFF0B3F52),
    onPrimaryContainer: Color(0xFFD6EEF5),
    secondary: Color(0xFF829AB1),
    secondaryContainer: Color(0xFF243B53),
    onSecondaryContainer: Color(0xFFD9E2EC),
    tertiary: Color(0xFF67E8F9),
    onTertiary: Color(0xFF083344),
    tertiaryContainer: Color(0xFF155E75),
    onTertiaryContainer: Color(0xFFCFFAFE),
    background: Color(0xFF0B141D),
    surface: Color(0xFF13202E),
    surfaceVariant: Color(0xFF1D2F42),
    surfaceContainerHighest: Color(0xFF283E56),
    backgroundColor: Color(0xFF0B141D),
    foregroundColor: Color(0xFFF0F4F8),
    inverseSurface: Color(0xFFF0F4F8),
    onInverseSurface: Color(0xFF0B141D),
    inversePrimary: Color(0xFF0F5C73),
    error: Color(0xFFFCA5A5),
    errorContainer: Color(0xFF7F1D1D),
    onErrorContainer: Color(0xFFFEE2E2),
    success: Color(0xFF4ADE80),
    successContainer: Color(0xFF14532D),
    onSuccessContainer: Color(0xFFDCFCE7),
    onPrimary: Color(0xFF05202A),
    onSecondary: Color(0xFF0B1926),
    onSurface: Color(0xFFF0F4F8),
    onSurfaceVariant: Color(0xFF9FB3C8),
    onError: Color(0xFF450A0A),
    outline: Color(0xFF738CA6),
    outlineVariant: Color(0xFF2A3F54),
    scrim: Color(0xFF000000),
    disabled: Color(0xFF627D98),
    splashColor: Color(0x3356C2DF),
    highlightColor: Color(0x1F56C2DF),
    warning: Color(0xFFFBBF24),
    warningContainer: Color(0xFF78350F),
    onWarningContainer: Color(0xFFFEF3C7),
    onWarning: Color(0xFF1C1917),
  );

  return TrTheme.dark(
    colors: colors,
    typography: _typographyWithFontFamily(TrTypography.regular(), fontFamily),
    spacing: _corporateSpacing,
    borderRadius: _corporateRadii,
    shadows: _corporateShadows,
    borderWidth: 1.0,
    fontFamily: fontFamily,
  );
}

// ---------------------------------------------------------------------------
// 3. Orgânico / Suave (Sálvia / Terracota, fonte Plus Jakarta Sans)
// ---------------------------------------------------------------------------

final TrBorderRadius _organicRadii = TrBorderRadius(
  zero: BorderRadius.zero,
  xs: BorderRadius.circular(8),
  sm: BorderRadius.circular(14),
  md: BorderRadius.circular(20),
  lg: BorderRadius.circular(28),
  xl: BorderRadius.circular(36),
  full: BorderRadius.circular(100),
);

const TrSpacing _organicSpacing = TrSpacing(
  xxs: 5,
  xs: 10,
  sm: 14,
  md: 20,
  lg: 28,
  xl: 38,
  xxl: 56,
  xxxl: 64,
  xxxxl: 76,
);

const TrShadows _organicShadows = TrShadows(
  none: BoxShadow(color: Colors.transparent),
  sm: BoxShadow(color: Color(0x123C3428), blurRadius: 12, offset: Offset(0, 3)),
  md: BoxShadow(color: Color(0x183C3428), blurRadius: 24, offset: Offset(0, 8)),
  lg: BoxShadow(
    color: Color(0x223C3428),
    blurRadius: 36,
    offset: Offset(0, 14),
  ),
);

const TrColors _organicLightColors = TrColors(
  primary: Color(0xFF2F6B4F),
    primaryContainer: Color(0xFFDCEEE4),
    onPrimaryContainer: Color(0xFF123524),
    secondary: Color(0xFFA84C2C),
    secondaryContainer: Color(0xFFF6E2D9),
    onSecondaryContainer: Color(0xFF4A1D0E),
    tertiary: Color(0xFF7C6A2E),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFF3ECD4),
    onTertiaryContainer: Color(0xFF332A0F),
    background: Color(0xFFF9F6F0),
    surface: Color(0xFFFFFDF9),
    surfaceVariant: Color(0xFFF2ECE1),
    surfaceContainerHighest: Color(0xFFE6DEC9),
    backgroundColor: Color(0xFFFFFDF9),
    foregroundColor: Color(0xFF222923),
    inverseSurface: Color(0xFF222923),
    onInverseSurface: Color(0xFFF9F6F0),
    inversePrimary: Color(0xFF7CCBA2),
    error: Color(0xFFB83227),
    errorContainer: Color(0xFFFBE2DF),
    onErrorContainer: Color(0xFF5C150F),
    success: Color(0xFF257A4B),
    successContainer: Color(0xFFD9F2E4),
    onSuccessContainer: Color(0xFF103E24),
    onPrimary: Color(0xFFFFFFFF),
    onSecondary: Color(0xFFFFFFFF),
    onSurface: Color(0xFF222923),
    onSurfaceVariant: Color(0xFF4E5B50),
    onError: Color(0xFFFFFFFF),
    outline: Color(0xFF738073),
    outlineVariant: Color(0xFFDAD3C5),
    scrim: Color(0xFF000000),
    disabled: Color(0xFF949E95),
    splashColor: Color(0x332F6B4F),
    highlightColor: Color(0x1F2F6B4F),
    warning: Color(0xFFA16207),
  warningContainer: Color(0xFFFEF3C7),
  onWarningContainer: Color(0xFF663B04),
  onWarning: Color(0xFFFFFFFF),
);

ThemeData _buildOrganicLight() {
  final fontFamily = _safeGoogleFontFamily(
    'Plus Jakarta Sans',
    GoogleFonts.plusJakartaSans,
  );
  return TrTheme.light(
    colors: _organicLightColors,
    typography: _typographyWithFontFamily(TrTypography.regular(), fontFamily),
    spacing: _organicSpacing,
    borderRadius: _organicRadii,
    shadows: _organicShadows,
    borderWidth: 1.0,
    fontFamily: fontFamily,
  );
}

ThemeData _buildOrganicDark() {
  final fontFamily = _safeGoogleFontFamily(
    'Plus Jakarta Sans',
    GoogleFonts.plusJakartaSans,
  );
  const colors = TrColors(
    primary: Color(0xFF7CCBA2),
    primaryContainer: Color(0xFF1F4B36),
    onPrimaryContainer: Color(0xFFDCEEE4),
    secondary: Color(0xFFEA9A7C),
    secondaryContainer: Color(0xFF632B17),
    onSecondaryContainer: Color(0xFFF6E2D9),
    tertiary: Color(0xFFD6C278),
    onTertiary: Color(0xFF2A220A),
    tertiaryContainer: Color(0xFF4D4119),
    onTertiaryContainer: Color(0xFFF3ECD4),
    background: Color(0xFF111914),
    surface: Color(0xFF18241D),
    surfaceVariant: Color(0xFF223329),
    surfaceContainerHighest: Color(0xFF2E4337),
    backgroundColor: Color(0xFF111914),
    foregroundColor: Color(0xFFF2EFE8),
    inverseSurface: Color(0xFFF2EFE8),
    onInverseSurface: Color(0xFF111914),
    inversePrimary: Color(0xFF2F6B4F),
    error: Color(0xFFF59B92),
    errorContainer: Color(0xFF6B1E17),
    onErrorContainer: Color(0xFFFBE2DF),
    success: Color(0xFF6AD49B),
    successContainer: Color(0xFF17472D),
    onSuccessContainer: Color(0xFFD9F2E4),
    onPrimary: Color(0xFF0A2417),
    onSecondary: Color(0xFF381307),
    onSurface: Color(0xFFF2EFE8),
    onSurfaceVariant: Color(0xFFAAB8AC),
    onError: Color(0xFF410E0B),
    outline: Color(0xFF7B8E7F),
    outlineVariant: Color(0xFF2E4035),
    scrim: Color(0xFF000000),
    disabled: Color(0xFF687A6C),
    splashColor: Color(0x337CCBA2),
    highlightColor: Color(0x1F7CCBA2),
    warning: Color(0xFFF5C04F),
    warningContainer: Color(0xFF5E3F08),
    onWarningContainer: Color(0xFFFEF3C7),
    onWarning: Color(0xFF241702),
  );

  return TrTheme.dark(
    colors: colors,
    typography: _typographyWithFontFamily(TrTypography.regular(), fontFamily),
    spacing: _organicSpacing,
    borderRadius: _organicRadii,
    shadows: _organicShadows,
    borderWidth: 1.0,
    fontFamily: fontFamily,
  );
}

// ---------------------------------------------------------------------------
// 4. Editorial / Alto Contraste (Carvão / Carmesim, cantos retos, borderWidth 2)
// ---------------------------------------------------------------------------

const TrBorderRadius _editorialRadii = TrBorderRadius(
  zero: BorderRadius.zero,
  xs: BorderRadius.zero,
  sm: BorderRadius.zero,
  md: BorderRadius.zero,
  lg: BorderRadius.zero,
  xl: BorderRadius.zero,
  full: BorderRadius.zero,
);

const TrSpacing _editorialSpacing = TrSpacing(
  xxs: 4,
  xs: 8,
  sm: 12,
  md: 18,
  lg: 26,
  xl: 36,
  xxl: 52,
  xxxl: 60,
  xxxxl: 72,
);

const TrShadows _editorialShadows = TrShadows(
  none: BoxShadow(color: Colors.transparent),
  sm: BoxShadow(color: Color(0xFF111111), blurRadius: 0, offset: Offset(2, 2)),
  md: BoxShadow(color: Color(0xFF111111), blurRadius: 0, offset: Offset(4, 4)),
  lg: BoxShadow(color: Color(0xFF111111), blurRadius: 0, offset: Offset(6, 6)),
);

const TrColors _editorialLightColors = TrColors(
  primary: Color(0xFFB91C1C),
    primaryContainer: Color(0xFFFCE8E8),
    onPrimaryContainer: Color(0xFF450A0A),
    secondary: Color(0xFF111111),
    secondaryContainer: Color(0xFFEAEAE6),
    onSecondaryContainer: Color(0xFF111111),
    tertiary: Color(0xFF92400E),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFFEF3C7),
    onTertiaryContainer: Color(0xFF451A03),
    background: Color(0xFFFAF9F6),
    surface: Color(0xFFFFFFFF),
    surfaceVariant: Color(0xFFF2F1EC),
    surfaceContainerHighest: Color(0xFFE5E3DC),
    backgroundColor: Color(0xFFFFFFFF),
    foregroundColor: Color(0xFF111111),
    inverseSurface: Color(0xFF111111),
    onInverseSurface: Color(0xFFFAF9F6),
    inversePrimary: Color(0xFFFF6B6B),
    error: Color(0xFF991B1B),
    errorContainer: Color(0xFFFEE2E2),
    onErrorContainer: Color(0xFF450A0A),
    success: Color(0xFF14532D),
    successContainer: Color(0xFFDCFCE7),
    onSuccessContainer: Color(0xFF052E16),
    onPrimary: Color(0xFFFFFFFF),
    onSecondary: Color(0xFFFFFFFF),
    onSurface: Color(0xFF111111),
    onSurfaceVariant: Color(0xFF444440),
    onError: Color(0xFFFFFFFF),
    outline: Color(0xFF1A1A1A),
    outlineVariant: Color(0xFF2B2B2B),
    scrim: Color(0xFF000000),
    disabled: Color(0xFF737370),
    splashColor: Color(0x33B91C1C),
    highlightColor: Color(0x1FB91C1C),
    warning: Color(0xFF92400E),
  warningContainer: Color(0xFFFEF3C7),
  onWarningContainer: Color(0xFF451A03),
  onWarning: Color(0xFFFFFFFF),
);

ThemeData _buildEditorialLight() {
  final fontFamily = _safeGoogleFontFamily(
    'Space Grotesk',
    GoogleFonts.spaceGrotesk,
  );
  return TrTheme.light(
    colors: _editorialLightColors,
    typography: _typographyWithFontFamily(TrTypography.regular(), fontFamily),
    spacing: _editorialSpacing,
    borderRadius: _editorialRadii,
    shadows: _editorialShadows,
    borderWidth: 2.0,
    fontFamily: fontFamily,
  );
}

ThemeData _buildEditorialDark() {
  final fontFamily = _safeGoogleFontFamily(
    'Space Grotesk',
    GoogleFonts.spaceGrotesk,
  );
  const colors = TrColors(
    primary: Color(0xFFFF6B6B),
    primaryContainer: Color(0xFF5C1111),
    onPrimaryContainer: Color(0xFFFCE8E8),
    secondary: Color(0xFFF5F5F0),
    secondaryContainer: Color(0xFF262624),
    onSecondaryContainer: Color(0xFFF5F5F0),
    tertiary: Color(0xFFFBBF24),
    onTertiary: Color(0xFF1C1003),
    tertiaryContainer: Color(0xFF543008),
    onTertiaryContainer: Color(0xFFFEF3C7),
    background: Color(0xFF0C0C0B),
    surface: Color(0xFF141413),
    surfaceVariant: Color(0xFF1F1F1D),
    surfaceContainerHighest: Color(0xFF2E2E2B),
    backgroundColor: Color(0xFF0C0C0B),
    foregroundColor: Color(0xFFF7F6F2),
    inverseSurface: Color(0xFFF7F6F2),
    onInverseSurface: Color(0xFF0C0C0B),
    inversePrimary: Color(0xFFB91C1C),
    error: Color(0xFFFCA5A5),
    errorContainer: Color(0xFF6B1414),
    onErrorContainer: Color(0xFFFEE2E2),
    success: Color(0xFF4ADE80),
    successContainer: Color(0xFF14532D),
    onSuccessContainer: Color(0xFFDCFCE7),
    onPrimary: Color(0xFF1A0404),
    onSecondary: Color(0xFF111111),
    onSurface: Color(0xFFF7F6F2),
    onSurfaceVariant: Color(0xFFC4C3BC),
    onError: Color(0xFF2D0606),
    outline: Color(0xFFE5E4DC),
    outlineVariant: Color(0xFF484843),
    scrim: Color(0xFF000000),
    disabled: Color(0xFF7C7C76),
    splashColor: Color(0x33FF6B6B),
    highlightColor: Color(0x1FFF6B6B),
    warning: Color(0xFFFBBF24),
    warningContainer: Color(0xFF543008),
    onWarningContainer: Color(0xFFFEF3C7),
    onWarning: Color(0xFF1C1003),
  );

  return TrTheme.dark(
    colors: colors,
    typography: _typographyWithFontFamily(TrTypography.regular(), fontFamily),
    spacing: _editorialSpacing,
    borderRadius: _editorialRadii,
    shadows: _editorialShadows,
    borderWidth: 2.0,
    fontFamily: fontFamily,
  );
}
