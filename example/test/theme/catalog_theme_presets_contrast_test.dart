import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/theme/catalog_theme_preset.dart';
import 'package:trama_ui_example/theme/storybook_theme_config.dart';

double _linearizeChannel(double channel) {
  if (channel <= 0.03928) {
    return channel / 12.92;
  }
  return math.pow((channel + 0.055) / 1.055, 2.4).toDouble();
}

double _relativeLuminance(Color color) {
  final r = _linearizeChannel(color.r);
  final g = _linearizeChannel(color.g);
  final b = _linearizeChannel(color.b);
  return 0.2126 * r + 0.7152 * g + 0.0722 * b;
}

/// Calcula a razão de contraste WCAG 2.1 entre [foreground] e [background]:
/// `(L1 + 0.05) / (L2 + 0.05)` onde `L1 >= L2`.
double contrastRatio(Color foreground, Color background) {
  final l1 = _relativeLuminance(foreground);
  final l2 = _relativeLuminance(background);
  final lighter = math.max(l1, l2);
  final darker = math.min(l1, l2);
  return (lighter + 0.05) / (darker + 0.05);
}

int _countTokenFamilyDifferences(TrTheme a, TrTheme b) {
  var differences = 0;
  if (a.colors.primary != b.colors.primary) differences++;
  if (a.borderRadius.md != b.borderRadius.md) differences++;
  if (a.spacing.md != b.spacing.md) differences++;
  if (a.borderWidth != b.borderWidth) differences++;
  if (a.shadows.md != b.shadows.md) differences++;
  return differences;
}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('CatalogThemePreset', () {
    // CT-001
    test(
      'catalogThemePresets expõe 4 presets distintos em claro e escuro',
      () {
        expect(catalogThemePresets.length, 4);

        final ids = catalogThemePresets.map((preset) => preset.id).toSet();
        expect(ids, CatalogThemeId.values.toSet());

        final lightPrimaryColors = <Color>{};
        for (final preset in catalogThemePresets) {
          expect(preset.name.trim(), isNotEmpty);
          expect(preset.description.trim(), isNotEmpty);
          expect(preset.previewColors.length, 3);
          expect(catalogThemePresetById(preset.id), same(preset));

          final light = preset.lightTheme();
          final dark = preset.darkTheme();

          expect(light.brightness, Brightness.light);
          expect(dark.brightness, Brightness.dark);

          final lightTr = light.extension<TrTheme>();
          final darkTr = dark.extension<TrTheme>();
          expect(lightTr, isNotNull);
          expect(darkTr, isNotNull);

          lightPrimaryColors.add(lightTr!.colors.primary);
        }

        expect(lightPrimaryColors.length, 4);
      },
    );

    // CT-002
    test(
      'Presets distintos divergem em >= 3 famílias de tokens e não invertem Brightness',
      () {
        for (var i = 0; i < catalogThemePresets.length; i++) {
          final presetA = catalogThemePresets[i];
          final lightA = presetA.lightTheme();
          final darkA = presetA.darkTheme();
          final lightTrA = lightA.extension<TrTheme>()!;
          final darkTrA = darkA.extension<TrTheme>()!;

          expect(lightA.brightness, Brightness.light);
          expect(darkA.brightness, Brightness.dark);
          expect(
            lightTrA.colors.surface,
            isNot(equals(darkTrA.colors.surface)),
            reason:
                '${presetA.id.name}: surface clara e escura devem ser distintas',
          );

          for (var j = i + 1; j < catalogThemePresets.length; j++) {
            final presetB = catalogThemePresets[j];
            final lightTrB = presetB.lightTheme().extension<TrTheme>()!;
            final darkTrB = presetB.darkTheme().extension<TrTheme>()!;

            final lightDiffs = _countTokenFamilyDifferences(lightTrA, lightTrB);
            final darkDiffs = _countTokenFamilyDifferences(darkTrA, darkTrB);

            expect(
              lightDiffs,
              greaterThanOrEqualTo(3),
              reason:
                  'Par (${presetA.id.name}, ${presetB.id.name}) em light divergiu em apenas $lightDiffs famílias',
            );
            expect(
              darkDiffs,
              greaterThanOrEqualTo(3),
              reason:
                  'Par (${presetA.id.name}, ${presetB.id.name}) em dark divergiu em apenas $darkDiffs famílias',
            );
          }
        }
      },
    );

    // CT-003
    test(
      'Matriz WCAG 2.1 AA nas 8 combinações (4 temas x claro/escuro)',
      () {
        for (final preset in catalogThemePresets) {
          final variations = <(String, ThemeData)>[
            ('light', preset.lightTheme()),
            ('dark', preset.darkTheme()),
          ];

          for (final (modeLabel, themeData) in variations) {
            final colors = themeData.extension<TrTheme>()!.colors;

            final textPairs = <(String, Color, Color)>[
              ('onSurface/surface', colors.onSurface, colors.surface),
              ('onPrimary/primary', colors.onPrimary, colors.primary),
              (
                'onPrimaryContainer/primaryContainer',
                colors.onPrimaryContainer,
                colors.primaryContainer,
              ),
              ('onError/error', colors.onError, colors.error),
              (
                'onSurfaceVariant/surface',
                colors.onSurfaceVariant,
                colors.surface,
              ),
            ];

            for (final (pairName, fg, bg) in textPairs) {
              final ratio = contrastRatio(fg, bg);
              expect(
                ratio,
                greaterThanOrEqualTo(4.5),
                reason:
                    '${preset.id.name} ($modeLabel) $pairName teve contraste ${ratio.toStringAsFixed(2)}:1 (< 4.5:1)',
              );
            }

            final outlineRatio = contrastRatio(colors.outline, colors.surface);
            expect(
              outlineRatio,
              greaterThanOrEqualTo(3.0),
              reason:
                  '${preset.id.name} ($modeLabel) outline/surface teve contraste ${outlineRatio.toStringAsFixed(2)}:1 (< 3.0:1)',
            );
          }
        }
      },
    );

    // CT-004
    test(
      'Helper contrastRatio rejeita baixo contraste e valida preto/branco',
      () {
        final lowContrast = contrastRatio(
          const Color(0xFF777777),
          const Color(0xFF888888),
        );
        expect(lowContrast, greaterThanOrEqualTo(1.1));
        expect(lowContrast, lessThanOrEqualTo(1.3));
        expect(lowContrast, lessThan(4.5));

        final maxContrast = contrastRatio(
          const Color(0xFF000000),
          const Color(0xFFFFFFFF),
        );
        expect(maxContrast, closeTo(21.0, 0.01));
      },
    );
  });

  group('TrStorybookThemeConfig', () {
    // CT-005
    test(
      'TrStorybookThemeConfig.applyTo sincroniza 8 variações com StorybookTheme e ToolPanelTheme',
      () {
        for (final preset in catalogThemePresets) {
          final variations = <(Brightness, ThemeData)>[
            (Brightness.light, preset.lightTheme()),
            (Brightness.dark, preset.darkTheme()),
          ];

          for (final (brightness, base) in variations) {
            final themed = TrStorybookThemeConfig.applyTo(base);
            final trTheme = themed.extension<TrTheme>()!;
            final sbTheme = themed.extension<StorybookTheme>()!;
            final ext = themed.extension<TrStorybookThemeExtension>()!;

            expect(sbTheme.panelBorderColor, trTheme.colors.outlineVariant);
            expect(sbTheme.panelBorderWidth, trTheme.borderWidth);
            expect(sbTheme.chipBorderWidth, trTheme.borderWidth);
            expect(sbTheme.panelBorderRadius, trTheme.borderRadius.sm);
            expect(sbTheme.checkBackgroundColor, trTheme.colors.primary);
            expect(ext.toolPanelTheme.borderWidth, trTheme.borderWidth);
            expect(
              ext.toolPanelTheme.backgroundColor,
              trTheme.colors.background,
            );

            if (brightness == Brightness.light) {
              expect(
                sbTheme.toolbarLightColors.color,
                trTheme.colors.primary,
              );
            } else {
              expect(
                sbTheme.toolbarDarkColors.color,
                trTheme.colors.primary,
              );
            }
          }
        }
      },
    );

    // CT-006
    test(
      'TrStorybookThemeConfig.applyTo faz fallback seguro quando ThemeData não tem TrTheme',
      () {
        final lightResult = TrStorybookThemeConfig.applyTo(ThemeData.light());
        final lightSb = lightResult.extension<StorybookTheme>()!;
        expect(lightSb.checkBackgroundColor, TrColors.light().primary);
        expect(lightSb.panelBorderWidth, 1.0);

        final darkResult = TrStorybookThemeConfig.applyTo(ThemeData.dark());
        final darkSb = darkResult.extension<StorybookTheme>()!;
        expect(darkSb.checkBackgroundColor, TrColors.dark().primary);
        expect(darkSb.panelBorderWidth, 1.0);
      },
    );
  });
}
