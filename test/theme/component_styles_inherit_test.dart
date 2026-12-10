// ignore_for_file: deprecated_member_use_from_same_package

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../helpers/test_app.dart';

TrBorderRadius _uniformRadii(BorderRadius radius) => TrBorderRadius(
  zero: radius,
  xs: radius,
  sm: radius,
  md: radius,
  lg: radius,
  xl: radius,
  full: radius,
);

void main() {
  group('CT-005 — Derivação de Tr<Comp>Style.inherit(TrTheme) nas 8 categorias', () {
    final lightTheme = TrTheme.light().extension<TrTheme>()!;
    final darkTheme = TrTheme.dark().extension<TrTheme>()!;

    const customPrimary = Color(0xFF0EA5E9);
    const customRadius = BorderRadius.all(Radius.circular(20));
    const overrideBackground = Color(0xFF10B981);

    final customTheme = lightTheme.copyWith(
      colors: lightTheme.colors.copyWith(primary: customPrimary),
      borderRadius: lightTheme.borderRadius.copyWith(
        sm: customRadius,
        md: customRadius,
      ),
    );

    test(
      'Foundation: TrFocusedOutlineStyle deriva de TrTheme e suporta copyWith',
      () {
        final lightStyle = TrFocusedOutlineStyle.inherit(lightTheme);
        final darkStyle = TrFocusedOutlineStyle.inherit(darkTheme);
        final customStyle = TrFocusedOutlineStyle.inherit(customTheme);

        expect(lightStyle.color, equals(lightTheme.colors.primary));
        expect(darkStyle.color, equals(darkTheme.colors.primary));
        expect(customStyle.color, equals(customPrimary));
        expect(customStyle.borderRadius, equals(customRadius));

        final overridden = customStyle.copyWith(color: overrideBackground);
        expect(overridden.color, equals(overrideBackground));
        expect(overridden.borderRadius, equals(customStyle.borderRadius));
      },
    );

    test('Feedback: TrAlertStyle deriva de TrTheme e suporta copyWith', () {
      final lightStyle = TrAlertStyle.inherit(lightTheme);
      final darkStyle = TrAlertStyle.inherit(darkTheme);
      final customStyle = TrAlertStyle.inherit(customTheme);

      expect(
        lightStyle.backgroundColor,
        isNot(equals(darkStyle.backgroundColor)),
      );
      expect(customStyle.borderRadius, equals(customRadius));

      final overridden = customStyle.copyWith(
        backgroundColor: overrideBackground,
      );
      expect(overridden.backgroundColor, equals(overrideBackground));
      expect(overridden.borderColor, equals(customStyle.borderColor));
    });

    test('Overlay: TrDialogStyle deriva de TrTheme e suporta copyWith', () {
      final lightStyle = TrDialogStyle.inherit(lightTheme);
      final darkStyle = TrDialogStyle.inherit(darkTheme);
      final customStyle = TrDialogStyle.inherit(customTheme);

      expect(lightStyle.backgroundColor, equals(lightTheme.colors.surface));
      expect(darkStyle.backgroundColor, equals(darkTheme.colors.surface));
      expect(
        lightStyle.backgroundColor,
        isNot(equals(darkStyle.backgroundColor)),
      );

      final overridden = customStyle.copyWith(
        backgroundColor: overrideBackground,
      );
      expect(overridden.backgroundColor, equals(overrideBackground));
      expect(overridden.borderColor, equals(customStyle.borderColor));
    });

    test('Tile: TrTileStyle deriva de TrTheme e suporta copyWith', () {
      final lightStyle = TrTileStyle.inherit(lightTheme);
      final darkStyle = TrTileStyle.inherit(darkTheme);
      final customStyle = TrTileStyle.inherit(customTheme);

      expect(lightStyle.backgroundColor, equals(lightTheme.colors.surface));
      expect(darkStyle.backgroundColor, equals(darkTheme.colors.surface));
      expect(
        lightStyle.backgroundColor,
        isNot(equals(darkStyle.backgroundColor)),
      );
      expect(customStyle.borderRadius, equals(customRadius));

      final overridden = customStyle.copyWith(
        backgroundColor: overrideBackground,
      );
      expect(overridden.backgroundColor, equals(overrideBackground));
      expect(overridden.borderRadius, equals(customStyle.borderRadius));
    });

    test(
      'Data Presentation: TrCardStyle deriva de TrTheme e suporta copyWith',
      () {
        final lightStyle = TrCardStyle.inherit(lightTheme);
        final darkStyle = TrCardStyle.inherit(darkTheme);
        final customStyle = TrCardStyle.inherit(customTheme);

        expect(lightStyle.backgroundColor, equals(lightTheme.colors.surface));
        expect(darkStyle.backgroundColor, equals(darkTheme.colors.surface));
        expect(
          lightStyle.backgroundColor,
          isNot(equals(darkStyle.backgroundColor)),
        );

        final overridden = customStyle.copyWith(
          backgroundColor: overrideBackground,
        );
        expect(overridden.backgroundColor, equals(overrideBackground));
        expect(overridden.borderRadius, equals(customStyle.borderRadius));
      },
    );

    test('Form: TrButtonStyle e TrTextFieldStyle derivam de TrTheme', () {
      final buttonLight = TrButtonStyle.inherit(lightTheme);
      final buttonCustom = TrButtonStyle.inherit(customTheme);
      expect(buttonLight.backgroundColor, equals(lightTheme.colors.primary));
      expect(buttonCustom.backgroundColor, equals(customPrimary));
      expect(buttonCustom.borderRadius, equals(customRadius));

      final buttonOverridden = buttonCustom.copyWith(
        backgroundColor: overrideBackground,
      );
      expect(buttonOverridden.backgroundColor, equals(overrideBackground));
      expect(buttonOverridden.borderRadius, equals(buttonCustom.borderRadius));

      final fieldLight = TrTextFieldStyle.inherit(lightTheme);
      final fieldDark = TrTextFieldStyle.inherit(darkTheme);
      final fieldCustom = TrTextFieldStyle.inherit(customTheme);
      expect(fieldLight.fillColor, isNot(equals(fieldDark.fillColor)));
      expect(fieldCustom.focusedBorderColor, equals(customPrimary));
      expect(fieldCustom.borderRadius, equals(customRadius));
    });

    test('Navigation: TrTabsStyle deriva de TrTheme e suporta copyWith', () {
      final lightStyle = TrTabsStyle.inherit(lightTheme);
      final darkStyle = TrTabsStyle.inherit(darkTheme);
      final customStyle = TrTabsStyle.inherit(customTheme);

      expect(
        lightStyle.tabBarBackgroundColor,
        isNot(equals(darkStyle.tabBarBackgroundColor)),
      );
      expect(customStyle.borderRadius, equals(customRadius));

      final overridden = customStyle.copyWith(
        tabBarBackgroundColor: overrideBackground,
      );
      expect(overridden.tabBarBackgroundColor, equals(overrideBackground));
      expect(overridden.borderRadius, equals(customStyle.borderRadius));
    });
  });

  group('CT-001 — Propagação de borderWidth, borderRadius zerado e paleta customizada nas factories Tr*Style.inherit(TrTheme)', () {
    const customPrimary = Color(0xFF0EA5E9);
    const customSurface = Color(0xFFF1F5F9);
    const customOutline = Color(0xFF334155);
    const customOutlineVariant = Color(0xFF64748B);

    final customThemeData = TrTheme.light(
      borderWidth: 2.0,
      borderRadius: _uniformRadii(BorderRadius.zero),
      colors: TrColors.light().copyWith(
        primary: customPrimary,
        surface: customSurface,
        outline: customOutline,
        outlineVariant: customOutlineVariant,
      ),
    );
    final customTheme = customThemeData.extension<TrTheme>()!;

    test('Matriz parametrizada propaga borderWidth == 2.0, BorderRadius.zero e cores customizadas', () {
      final matrix =
          <
            ({
              String name,
              double resolvedBorderWidth,
              double expectedBorderWidth,
              BorderRadiusGeometry resolvedRadius,
              Color resolvedColor,
              Color expectedColor,
            })
          >[
            () {
              final s = TrButtonStyle.inherit(
                customTheme,
                variant: TrButtonVariant.outline,
              );
              return (
                name: 'TrButtonStyle(outline)',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.borderColor,
                expectedColor: customOutline,
              );
            }(),
            () {
              final s = TrCardStyle.inherit(customTheme);
              return (
                name: 'TrCardStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.backgroundColor,
                expectedColor: customSurface,
              );
            }(),
            () {
              final s = TrAlertStyle.inherit(customTheme);
              return (
                name: 'TrAlertStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.borderColor,
                expectedColor: customOutline,
              );
            }(),
            () {
              final s = TrBadgeStyle.inherit(
                customTheme,
                variant: TrBadgeVariant.outline,
              );
              return (
                name: 'TrBadgeStyle(outline)',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.borderColor,
                expectedColor: customOutline,
              );
            }(),
            () {
              final s = TrBadgeStyle.inherit(
                customTheme,
                variant: TrBadgeVariant.destructive,
              );
              return (
                name: 'TrBadgeStyle(destructive)',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.borderColor,
                expectedColor: customTheme.colors.error,
              );
            }(),
            () {
              final s = TrDialogStyle.inherit(customTheme);
              return (
                name: 'TrDialogStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.backgroundColor,
                expectedColor: customSurface,
              );
            }(),
            () {
              final s = TrPopoverStyle.inherit(customTheme);
              return (
                name: 'TrPopoverStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.borderColor,
                expectedColor: customOutlineVariant,
              );
            }(),
            () {
              final s = TrPopoverMenuStyle.inherit(customTheme);
              return (
                name: 'TrPopoverMenuStyle(popoverStyle)',
                resolvedBorderWidth: s.popoverStyle.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.popoverStyle.borderRadius,
                resolvedColor: s.popoverStyle.backgroundColor,
                expectedColor: customSurface,
              );
            }(),
            () {
              final s = TrTileStyle.inherit(customTheme);
              return (
                name: 'TrTileStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.borderColor,
                expectedColor: customOutlineVariant,
              );
            }(),
            () {
              final s = TrTextFieldStyle.inherit(customTheme);
              return (
                name: 'TrTextFieldStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.focusedBorderColor,
                expectedColor: customPrimary,
              );
            }(),
            () {
              final s = TrSelectStyle.inherit(customTheme);
              return (
                name: 'TrSelectStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.borderColor,
                expectedColor: customOutline,
              );
            }(),
            () {
              final s = TrMultiSelectStyle.inherit(customTheme);
              return (
                name: 'TrMultiSelectStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.focusedBorderColor,
                expectedColor: customPrimary,
              );
            }(),
            () {
              final s = TrAutocompleteStyle.inherit(customTheme);
              return (
                name: 'TrAutocompleteStyle(textFieldStyle)',
                resolvedBorderWidth: s.textFieldStyle.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.textFieldStyle.borderRadius,
                resolvedColor: s.textFieldStyle.focusedBorderColor,
                expectedColor: customPrimary,
              );
            }(),
            () {
              final s = TrAvatarStyle.inherit(customTheme);
              return (
                name: 'TrAvatarStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.borderColor,
                expectedColor: customOutlineVariant,
              );
            }(),
            () {
              final s = TrCalendarStyle.inherit(customTheme);
              return (
                name: 'TrCalendarStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.borderColor,
                expectedColor: customOutlineVariant,
              );
            }(),
            () {
              final s = TrLineCalendarStyle.inherit(customTheme);
              return (
                name: 'TrLineCalendarStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.borderColor,
                expectedColor: customOutlineVariant,
              );
            }(),
            () {
              final s = TrItemGroupStyle.inherit(customTheme);
              return (
                name: 'TrItemGroupStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.backgroundColor,
                expectedColor: customSurface,
              );
            }(),
            () {
              final s = TrTileGroupStyle.inherit(customTheme);
              return (
                name: 'TrTileGroupStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.borderColor,
                expectedColor: customOutlineVariant,
              );
            }(),
            () {
              final s = TrOtpFieldStyle.inherit(customTheme);
              return (
                name: 'TrOtpFieldStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.borderColor,
                expectedColor: customOutline,
              );
            }(),
            () {
              final s = TrSheetStyle.inherit(customTheme);
              return (
                name: 'TrSheetStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.backgroundColor,
                expectedColor: customSurface,
              );
            }(),
            () {
              final s = TrPersistentSheetStyle.inherit(customTheme);
              return (
                name: 'TrPersistentSheetStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.borderColor,
                expectedColor: customOutlineVariant,
              );
            }(),
            () {
              final s = TrCheckboxStyle.inherit(customTheme);
              return (
                name: 'TrCheckboxStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.checkedBackgroundColor,
                expectedColor: customPrimary,
              );
            }(),
            () {
              final s = TrToastStyle.inherit(customTheme);
              return (
                name: 'TrToastStyle',
                resolvedBorderWidth: s.borderWidth,
                expectedBorderWidth: 2.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.borderColor,
                expectedColor: customOutline,
              );
            }(),
            () {
              final s = TrFocusedOutlineStyle.inherit(customTheme);
              return (
                name: 'TrFocusedOutlineStyle',
                resolvedBorderWidth: s.width,
                expectedBorderWidth: 4.0,
                resolvedRadius: s.borderRadius,
                resolvedColor: s.color,
                expectedColor: customPrimary,
              );
            }(),
          ];

      for (final entry in matrix) {
        expect(
          entry.resolvedBorderWidth,
          equals(entry.expectedBorderWidth),
          reason: '${entry.name} deve propagar espessura do tema',
        );
        expect(
          entry.resolvedRadius,
          equals(BorderRadius.zero),
          reason: '${entry.name} deve propagar BorderRadius.zero',
        );
        expect(
          entry.resolvedColor,
          equals(entry.expectedColor),
          reason: '${entry.name} deve propagar cor customizada',
        );
      }

      // TrRadioStyle (circular sem borderRadius próprio) e TrTabsStyle (sem borda)
      final radioStyle = TrRadioStyle.inherit(customTheme);
      expect(radioStyle.borderWidth, equals(2.0));
      expect(radioStyle.selectedBorderColor, equals(customPrimary));
      expect(radioStyle.unselectedBorderColor, equals(customOutline));

      final tabsStyle = TrTabsStyle.inherit(customTheme);
      expect(tabsStyle.borderRadius, equals(BorderRadius.zero));
      expect(tabsStyle.indicatorBorderRadius, equals(BorderRadius.zero));
      expect(tabsStyle.indicatorColor, equals(customSurface));

      // Variantes intencionalmente sem borda preservam borderWidth == 0.0 mesmo quando theme.borderWidth == 2.0.
      for (final borderlessVariant in <TrButtonVariant>[
        TrButtonVariant.primary,
        TrButtonVariant.secondary,
        TrButtonVariant.destructive,
        TrButtonVariant.ghost,
        TrButtonVariant.text,
      ]) {
        final btnStyle = TrButtonStyle.inherit(
          customTheme,
          variant: borderlessVariant,
        );
        expect(
          btnStyle.borderWidth,
          equals(0.0),
          reason:
              'TrButtonVariant.${borderlessVariant.name} deve permanecer 0.0',
        );
        expect(btnStyle.borderRadius, equals(BorderRadius.zero));
      }

      for (final badgeVariant in <TrBadgeVariant>[
        TrBadgeVariant.primary,
        TrBadgeVariant.secondary,
      ]) {
        final badgeStyle = TrBadgeStyle.inherit(
          customTheme,
          variant: badgeVariant,
        );
        expect(badgeStyle.borderWidth, equals(0.0));
        expect(badgeStyle.borderRadius, equals(BorderRadius.zero));
      }
    });
  });

  group('CT-002 — Fronteira borderWidth == 0.0 sem fallback hardcoded e imutabilidade de copyWith em Tr*Style', () {
    final zeroBorderTheme = TrTheme.light(borderWidth: 0.0)
        .extension<TrTheme>()!;

    test('Nenhuma factory com borda aplica fallback 1.0 quando borderWidth == 0.0 e copyWith é imutável', () {
      final entries =
          <
            ({
              String name,
              double Function() readBorderWidth,
              double Function(double next) overrideAndRead,
            })
          >[
            () {
              final s = TrButtonStyle.inherit(
                zeroBorderTheme,
                variant: TrButtonVariant.outline,
              );
              return (
                name: 'TrButtonStyle(outline)',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrCardStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrCardStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrAlertStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrAlertStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrBadgeStyle.inherit(
                zeroBorderTheme,
                variant: TrBadgeVariant.outline,
              );
              return (
                name: 'TrBadgeStyle(outline)',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrBadgeStyle.inherit(
                zeroBorderTheme,
                variant: TrBadgeVariant.destructive,
              );
              return (
                name: 'TrBadgeStyle(destructive)',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrDialogStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrDialogStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrPopoverStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrPopoverStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrPopoverMenuStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrPopoverMenuStyle(popoverStyle)',
                readBorderWidth: () => s.popoverStyle.borderWidth,
                overrideAndRead: (next) =>
                    s.popoverStyle.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrTileStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrTileStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrTextFieldStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrTextFieldStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrSelectStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrSelectStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrMultiSelectStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrMultiSelectStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrAutocompleteStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrAutocompleteStyle(textFieldStyle)',
                readBorderWidth: () => s.textFieldStyle.borderWidth,
                overrideAndRead: (next) =>
                    s.textFieldStyle.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrAvatarStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrAvatarStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrCalendarStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrCalendarStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrLineCalendarStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrLineCalendarStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrItemGroupStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrItemGroupStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrTileGroupStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrTileGroupStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrOtpFieldStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrOtpFieldStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrSheetStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrSheetStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrPersistentSheetStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrPersistentSheetStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrCheckboxStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrCheckboxStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrRadioStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrRadioStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
            () {
              final s = TrToastStyle.inherit(zeroBorderTheme);
              return (
                name: 'TrToastStyle',
                readBorderWidth: () => s.borderWidth,
                overrideAndRead: (next) =>
                    s.copyWith(borderWidth: next).borderWidth,
              );
            }(),
          ];

      for (final entry in entries) {
        expect(
          entry.readBorderWidth(),
          equals(0.0),
          reason: '${entry.name} não deve aplicar fallback 1.0',
        );
        expect(
          entry.overrideAndRead(3.0),
          equals(3.0),
          reason:
              '${entry.name} deve aceitar override via copyWith(borderWidth: 3.0)',
        );
        expect(
          entry.readBorderWidth(),
          equals(0.0),
          reason: '${entry.name} original deve permanecer imutável em 0.0',
        );
      }
    });
  });

  group('CT-004 — Eliminação de BorderRadius e cores literais hardcoded nos 7 componentes ativos refatorados', () {
    const sentinelSurface = Color(0xFFFAF5FF);
    const sentinelPrimary = Color(0xFF7C3AED);
    const sentinelOutline = Color(0xFF4C1D95);
    const sentinelSuccess = Color(0xFF16A34A);

    final sentinelTheme = TrTheme.light(
      borderWidth: 2.0,
      borderRadius: _uniformRadii(BorderRadius.zero),
      colors: TrColors.light().copyWith(
        surface: sentinelSurface,
        primary: sentinelPrimary,
        outline: sentinelOutline,
        outlineVariant: sentinelOutline,
        success: sentinelSuccess,
      ),
    );
    final sentinelColors = sentinelTheme.extension<TrTheme>()!.colors;

    testWidgets(
      'TrSearchField, TrCarouselSlider, TrChosen, TrSideMenu, TrSheet, TrPersistentSheet e TrOverlayNotificationManager consomem tokens do tema sentinela',
      (tester) async {
        // 1. TrSearchField
        await tester.pumpWidget(
          buildTestApp(
            theme: sentinelTheme,
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: TrSearchField(),
            ),
          ),
        );
        expect(tester.takeException(), isNull);
        final searchContainer = tester.widget<Container>(
          find
              .descendant(
                of: find.byType(TrSearchField),
                matching: find.byType(Container),
              )
              .first,
        );
        final searchBox = searchContainer.decoration! as BoxDecoration;
        expect(searchBox.borderRadius, equals(BorderRadius.zero));
        final searchField = tester.widget<TextField>(
          find.descendant(
            of: find.byType(TrSearchField),
            matching: find.byType(TextField),
          ),
        );
        expect(searchField.decoration?.fillColor, equals(sentinelSurface));
        expect(
          (searchField.decoration?.border as OutlineInputBorder).borderRadius,
          equals(BorderRadius.zero),
        );
        expect(
          (searchField.decoration?.enabledBorder as OutlineInputBorder)
              .borderRadius,
          equals(BorderRadius.zero),
        );
        expect(
          (searchField.decoration?.focusedBorder as OutlineInputBorder)
              .borderRadius,
          equals(BorderRadius.zero),
        );

        // 2. TrCarouselSlider (com >1 item para renderizar _DotsIndicator)
        await tester.pumpWidget(
          buildTestApp(
            theme: sentinelTheme,
            child: const TrCarouselSlider(
              headline: 'Destaque',
              subhead: 'Subtítulo',
              items: <Widget>[
                SizedBox.expand(key: Key('slide-1')),
                SizedBox.expand(key: Key('slide-2')),
              ],
            ),
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
        final carouselDots = tester
            .widgetList<AnimatedContainer>(
              find.descendant(
                of: find.byType(TrCarouselSlider),
                matching: find.byType(AnimatedContainer),
              ),
            )
            .toList();
        expect(carouselDots, hasLength(2));
        for (final dot in carouselDots) {
          final dotDeco = dot.decoration! as BoxDecoration;
          expect(dotDeco.borderRadius, equals(BorderRadius.zero));
        }
        expect(
          (carouselDots.first.decoration! as BoxDecoration).color,
          equals(sentinelPrimary),
        );

        // 3. TrChosen
        await tester.pumpWidget(
          buildTestApp(
            theme: sentinelTheme,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TrChosen<String>(
                value: 'a',
                options: const <TrChosenOption<String>>[
                  TrChosenOption<String>(value: 'a', label: 'Opção A'),
                  TrChosenOption<String>(value: 'b', label: 'Opção B'),
                ],
                onChanged: (_) {},
              ),
            ),
          ),
        );
        expect(tester.takeException(), isNull);
        final chosenDecos = tester
            .widgetList<Container>(
              find.descendant(
                of: find.byType(TrChosen<String>),
                matching: find.byType(Container),
              ),
            )
            .map((c) => c.decoration)
            .whereType<BoxDecoration>()
            .toList();
        expect(chosenDecos, isNotEmpty);
        expect(chosenDecos.first.borderRadius, equals(BorderRadius.zero));
        expect(chosenDecos.first.color, equals(sentinelSurface));
        expect((chosenDecos.first.border! as Border).top.width, equals(2.0));
        expect(
          (chosenDecos.first.border! as Border).top.color,
          equals(sentinelOutline),
        );

        // 4. TrSideMenu
        final sideMenuController = SideMenuController();
        addTearDown(sideMenuController.dispose);
        await tester.pumpWidget(
          buildTestApp(
            theme: sentinelTheme,
            child: SizedBox(
              width: 400,
              height: 300,
              child: Row(
                children: <Widget>[
                  TrSideMenu(
                    controller: sideMenuController,
                    items: <SideMenuItem>[
                      TrSideMenuMenuItem(
                        icon: TrIcons.home,
                        label: 'Início',
                        targetIndex: 0,
                        controller: sideMenuController,
                        colors: sentinelColors,
                        badge: '3',
                      ),
                    ],
                  ),
                  const Expanded(child: SizedBox.shrink()),
                ],
              ),
            ),
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
        final sideMenuInkWells = tester.widgetList<InkWell>(
          find.descendant(
            of: find.byType(TrSideMenu),
            matching: find.byType(InkWell),
          ),
        );
        expect(sideMenuInkWells, isNotEmpty);
        for (final inkWell in sideMenuInkWells) {
          if (inkWell.borderRadius != null) {
            expect(inkWell.borderRadius, equals(BorderRadius.zero));
          }
        }
        final sideMenuBoxes = tester
            .widgetList<Container>(
              find.descendant(
                of: find.byType(TrSideMenu),
                matching: find.byType(Container),
              ),
            )
            .map((c) => c.decoration)
            .whereType<BoxDecoration>()
            .where((d) => d.borderRadius != null)
            .toList();
        expect(sideMenuBoxes, isNotEmpty);
        for (final box in sideMenuBoxes) {
          expect(box.borderRadius, equals(BorderRadius.zero));
        }

        // 5. TrSheet (com dragHandle visível)
        await tester.pumpWidget(
          buildTestApp(
            theme: sentinelTheme,
            child: const SizedBox(
              height: 200,
              child: TrSheet(
                showDragHandle: true,
                child: Text('Conteúdo Sheet'),
              ),
            ),
          ),
        );
        expect(tester.takeException(), isNull);
        final sheetBoxes = tester
            .widgetList<DecoratedBox>(
              find.descendant(
                of: find.byType(TrSheet),
                matching: find.byType(DecoratedBox),
              ),
            )
            .map((d) => d.decoration)
            .whereType<BoxDecoration>()
            .toList();
        expect(sheetBoxes, isNotEmpty);
        for (final box in sheetBoxes) {
          expect(box.borderRadius, equals(BorderRadius.zero));
        }
        expect(sheetBoxes.first.color, equals(sentinelSurface));
        expect((sheetBoxes.first.border! as Border).top.width, equals(2.0));
        expect(
          (sheetBoxes.first.border! as Border).top.color,
          equals(sentinelOutline),
        );

        // 6. TrPersistentSheet (com dragHandle visível)
        await tester.pumpWidget(
          buildTestApp(
            theme: sentinelTheme,
            child: const SizedBox(
              height: 200,
              child: TrPersistentSheet(
                showDragHandle: true,
                child: Text('Conteúdo PersistentSheet'),
              ),
            ),
          ),
        );
        expect(tester.takeException(), isNull);
        final persistentBoxes = tester
            .widgetList<DecoratedBox>(
              find.descendant(
                of: find.byType(TrPersistentSheet),
                matching: find.byType(DecoratedBox),
              ),
            )
            .map((d) => d.decoration)
            .whereType<BoxDecoration>()
            .toList();
        expect(persistentBoxes, isNotEmpty);
        for (final box in persistentBoxes) {
          expect(box.borderRadius, equals(BorderRadius.zero));
        }
        expect(persistentBoxes.first.color, equals(sentinelSurface));
        expect(
          (persistentBoxes.first.border! as Border).top.width,
          equals(2.0),
        );
        expect(
          (persistentBoxes.first.border! as Border).top.color,
          equals(sentinelOutline),
        );

        // 7. TrOverlayNotificationManager
        final managerKey = GlobalKey<TrOverlayNotificationManagerState>();
        await tester.pumpWidget(
          buildTestApp(
            theme: sentinelTheme,
            child: TrOverlayNotificationManager(
              key: managerKey,
              child: const SizedBox(width: 400, height: 400),
            ),
          ),
        );
        managerKey.currentState!.showSuccess('Operação concluída');
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 350));
        expect(tester.takeException(), isNull);

        final notifContainer = tester.widget<Container>(
          find
              .descendant(
                of: find.byType(Overlay),
                matching: find.byWidgetPredicate(
                  (w) =>
                      w is Container &&
                      w.decoration is BoxDecoration &&
                      (w.decoration! as BoxDecoration).border != null,
                ),
              )
              .first,
        );
        final notifBox = notifContainer.decoration! as BoxDecoration;
        expect(notifBox.borderRadius, equals(BorderRadius.zero));
        expect(notifBox.color, equals(sentinelSurface));
        expect((notifBox.border! as Border).top.width, equals(2.0));
        expect(
          (notifBox.border! as Border).top.color,
          equals(sentinelSuccess.withValues(alpha: 0.3)),
        );
        final notifIcon = tester.widget<Icon>(
          find.descendant(
            of: find.byType(Overlay),
            matching: find.byIcon(Icons.check_circle_rounded),
          ),
        );
        expect(notifIcon.color, equals(sentinelSuccess));

        // Aguarda encerramento do timer do top_snackbar para encerrar o teste sem timers pendentes.
        await tester.pump(const Duration(seconds: 4));
        await tester.pumpAndSettle();
      },
    );
  });

  group('CT-006 — Troca dinâmica entre dois temas customizados contrastantes sem retenção de valores hardcoded', () {
    const surfaceA = Color(0xFFFAF5FF);
    const primaryA = Color(0xFF7C3AED);
    const outlineA = Color(0xFF4C1D95);

    const surfaceB = Color(0xFF0F172A);
    const primaryB = Color(0xFF22C55E);
    const outlineB = Color(0xFF334155);
    const radius24 = BorderRadius.all(Radius.circular(24));

    final temaA = TrTheme.light(
      borderWidth: 2.0,
      borderRadius: _uniformRadii(BorderRadius.zero),
      colors: TrColors.light().copyWith(
        surface: surfaceA,
        primary: primaryA,
        outline: outlineA,
        outlineVariant: outlineA,
      ),
    );

    final temaB = TrTheme.dark(
      borderWidth: 0.0,
      borderRadius: _uniformRadii(radius24),
      colors: TrColors.dark().copyWith(
        surface: surfaceB,
        primary: primaryB,
        outline: outlineB,
        outlineVariant: outlineB,
      ),
    );

    testWidgets(
      'Alternar temaA -> temaB atualiza integralmente raios, borderWidth e cores em TrSheet, TrSearchField, TrSideMenu, TrCard e TrButton',
      (tester) async {
        final themeNotifier = ValueNotifier<ThemeData>(temaA);
        final sideMenuController = SideMenuController();
        addTearDown(themeNotifier.dispose);
        addTearDown(sideMenuController.dispose);

        await tester.pumpWidget(
          ValueListenableBuilder<ThemeData>(
            valueListenable: themeNotifier,
            builder: (_, activeTheme, _) {
              final trColors = activeTheme.extension<TrTheme>()!.colors;
              return buildTestApp(
                theme: activeTheme,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      const SizedBox(
                        height: 120,
                        child: TrSheet(
                          showDragHandle: true,
                          child: Text('Sheet Dinâmico'),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const TrSearchField(),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 180,
                        child: Row(
                          children: <Widget>[
                            TrSideMenu(
                              controller: sideMenuController,
                              items: <SideMenuItem>[
                                TrSideMenuMenuItem(
                                  icon: TrIcons.home,
                                  label: 'Início',
                                  targetIndex: 0,
                                  controller: sideMenuController,
                                  colors: trColors,
                                ),
                              ],
                            ),
                            const Expanded(child: SizedBox.shrink()),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      const TrCard(
                        title: Text('Card Dinâmico'),
                        child: Text('Conteúdo'),
                      ),
                      const SizedBox(height: 12),
                      TrButton(
                        key: const Key('primary-btn'),
                        label: 'Primário',
                        onPressed: () {},
                      ),
                      const SizedBox(height: 12),
                      TrButton(
                        key: const Key('outline-btn'),
                        label: 'Contorno',
                        variant: TrButtonVariant.outline,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        // Pré-validação em temaA
        final cardBoxA = tester
            .widgetList<DecoratedBox>(
              find.descendant(
                of: find.byType(TrCard),
                matching: find.byType(DecoratedBox),
              ),
            )
            .map((d) => d.decoration)
            .whereType<BoxDecoration>()
            .first;
        expect(cardBoxA.color, equals(surfaceA));
        expect(cardBoxA.borderRadius, equals(BorderRadius.zero));
        expect((cardBoxA.border! as Border).top.width, equals(2.0));

        // Transição temaA -> temaB
        themeNotifier.value = temaB;
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        // 1. TrSheet
        final sheetBoxesB = tester
            .widgetList<DecoratedBox>(
              find.descendant(
                of: find.byType(TrSheet),
                matching: find.byType(DecoratedBox),
              ),
            )
            .map((d) => d.decoration)
            .whereType<BoxDecoration>()
            .toList();
        expect(sheetBoxesB.first.color, equals(surfaceB));
        expect(sheetBoxesB.first.color, isNot(equals(surfaceA)));
        expect(sheetBoxesB.first.border, isNull);
        final sheetRadiusB = sheetBoxesB.first.borderRadius! as BorderRadius;
        expect(sheetRadiusB.topLeft, equals(const Radius.circular(24)));
        expect(sheetRadiusB.topRight, equals(const Radius.circular(24)));

        // 2. TrSearchField
        final searchContainerB = tester.widget<Container>(
          find
              .descendant(
                of: find.byType(TrSearchField),
                matching: find.byType(Container),
              )
              .first,
        );
        expect(
          (searchContainerB.decoration! as BoxDecoration).borderRadius,
          equals(radius24),
        );
        final searchInputB = tester.widget<TextField>(
          find.descendant(
            of: find.byType(TrSearchField),
            matching: find.byType(TextField),
          ),
        );
        expect(searchInputB.decoration?.fillColor, equals(surfaceB));
        expect(
          (searchInputB.decoration?.border as OutlineInputBorder).borderRadius,
          equals(radius24),
        );

        // 3. TrSideMenu
        final sideMenuBoxesB = tester
            .widgetList<Container>(
              find.descendant(
                of: find.byType(TrSideMenu),
                matching: find.byType(Container),
              ),
            )
            .map((c) => c.decoration)
            .whereType<BoxDecoration>()
            .where((d) => d.borderRadius != null)
            .toList();
        expect(sideMenuBoxesB, isNotEmpty);
        for (final box in sideMenuBoxesB) {
          expect(box.borderRadius, equals(radius24));
        }
        expect(
          sideMenuBoxesB.first.color,
          equals(primaryB.withValues(alpha: 0.15)),
        );
        expect(
          sideMenuBoxesB.first.color,
          isNot(equals(primaryA.withValues(alpha: 0.15))),
        );

        // 4. TrCard
        final cardBoxB = tester
            .widgetList<DecoratedBox>(
              find.descendant(
                of: find.byType(TrCard),
                matching: find.byType(DecoratedBox),
              ),
            )
            .map((d) => d.decoration)
            .whereType<BoxDecoration>()
            .first;
        expect(cardBoxB.color, equals(surfaceB));
        expect(cardBoxB.color, isNot(equals(surfaceA)));
        expect(cardBoxB.borderRadius, equals(radius24));
        expect(cardBoxB.border, isNull);

        // 5. TrButton (primary e outline)
        final primaryBtnDecosB = tester
            .widgetList<DecoratedBox>(
              find.descendant(
                of: find.byKey(const Key('primary-btn')),
                matching: find.byType(DecoratedBox),
              ),
            )
            .map((d) => d.decoration)
            .whereType<BoxDecoration>()
            .where((d) => d.color == primaryB)
            .toList();
        expect(primaryBtnDecosB, isNotEmpty);
        expect(primaryBtnDecosB.first.borderRadius, equals(radius24));
        expect(primaryBtnDecosB.first.border, isNull);

        final outlineBtnDecosB = tester
            .widgetList<DecoratedBox>(
              find.descendant(
                of: find.byKey(const Key('outline-btn')),
                matching: find.byType(DecoratedBox),
              ),
            )
            .map((d) => d.decoration)
            .whereType<BoxDecoration>()
            .where((d) => d.borderRadius == radius24)
            .toList();
        expect(outlineBtnDecosB, isNotEmpty);
        expect(outlineBtnDecosB.first.border, isNull);
      },
    );
  });
}
