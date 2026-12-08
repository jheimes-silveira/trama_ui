import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

class _CustomMarkerExtension extends ThemeExtension<_CustomMarkerExtension> {
  const _CustomMarkerExtension({required this.tag});

  final String tag;

  @override
  _CustomMarkerExtension copyWith({String? tag}) {
    return _CustomMarkerExtension(tag: tag ?? this.tag);
  }

  @override
  _CustomMarkerExtension lerp(
    ThemeExtension<_CustomMarkerExtension>? other,
    double t,
  ) {
    if (other is! _CustomMarkerExtension) return this;
    return t < 0.5 ? this : other;
  }
}

class _ForeignThemeExtension extends ThemeExtension<TrTheme> {
  const _ForeignThemeExtension();

  @override
  ThemeExtension<TrTheme> copyWith() => const _ForeignThemeExtension();

  @override
  ThemeExtension<TrTheme> lerp(ThemeExtension<TrTheme>? other, double t) {
    return this;
  }
}

void main() {
  group('TrTheme customization', () {
    test(
      'CT-001: TrTheme.light() e dark() sem argumentos preservam defaults',
      () {
        final lightData = TrTheme.light();
        final darkData = TrTheme.dark();

        final lightExt = lightData.extension<TrTheme>()!;
        final darkExt = darkData.extension<TrTheme>()!;

        expect(lightData.brightness, equals(Brightness.light));
        expect(darkData.brightness, equals(Brightness.dark));

        expect(lightExt.borderWidth, equals(1.0));
        expect(darkExt.borderWidth, equals(1.0));

        expect(lightData.textTheme.bodyMedium?.fontFamily, equals('Outfit'));
        expect(darkData.textTheme.bodyMedium?.fontFamily, equals('Outfit'));

        expect(lightExt.colors.primary, equals(TrColors.light().primary));
        expect(darkExt.colors.primary, equals(TrColors.dark().primary));

        expect(lightExt.borderRadius.md, equals(TrBorderRadius.regular().md));
        expect(darkExt.borderRadius.md, equals(TrBorderRadius.regular().md));

        expect(lightExt.spacing.md, equals(TrSpacing.regular().md));
        expect(darkExt.spacing.md, equals(TrSpacing.regular().md));

        expect(lightExt.shadows.sm, equals(TrShadows.regular().sm));
        expect(darkExt.shadows.sm, equals(TrShadows.regular().sm));

        expect(
          (lightData.inputDecorationTheme.enabledBorder as OutlineInputBorder)
              .borderSide
              .width,
          equals(1.0),
        );
        expect(
          (lightData.inputDecorationTheme.focusedBorder as OutlineInputBorder)
              .borderSide
              .width,
          equals(2.0),
        );
        expect(
          (lightData.appBarTheme.shape as Border).bottom.width,
          equals(1.0),
        );
      },
    );

    test(
      'CT-002: TrTheme.light(...) e dark(...) aplicam overrides opcionais',
      () {
        const customPrimary = Color(0xFF0EA5E9);
        const customBackground = Color(0xFFF8FAFC);
        const customShadow = BoxShadow(
          color: Color(0x33000000),
          blurRadius: 12,
          offset: Offset(0, 4),
        );
        final customTypography = TrTypography.regular().copyWith(
          bodyMedium: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        );
        final customSpacing = TrSpacing.regular().copyWith(md: 20.0);
        final customRadii = TrBorderRadius.regular().copyWith(
          md: BorderRadius.zero,
        );
        final customShadows = TrShadows.regular().copyWith(sm: customShadow);
        const markerExtension = _CustomMarkerExtension(tag: 'editorial');

        final variants = <({String label, Brightness brightness, ThemeData data})>[
          (
            label: 'light',
            brightness: Brightness.light,
            data: TrTheme.light(
              colors: TrColors.light().copyWith(
                primary: customPrimary,
                background: customBackground,
              ),
              typography: customTypography,
              spacing: customSpacing,
              borderRadius: customRadii,
              shadows: customShadows,
              borderWidth: 2.5,
              fontFamily: 'Inter',
              extensions: const [markerExtension],
            ),
          ),
          (
            label: 'dark',
            brightness: Brightness.dark,
            data: TrTheme.dark(
              colors: TrColors.dark().copyWith(
                primary: customPrimary,
                background: customBackground,
              ),
              typography: customTypography,
              spacing: customSpacing,
              borderRadius: customRadii,
              shadows: customShadows,
              borderWidth: 2.5,
              fontFamily: 'Inter',
              extensions: const [markerExtension],
            ),
          ),
        ];

        for (final variant in variants) {
          final themeData = variant.data;
          final trTheme = themeData.extension<TrTheme>()!;
          final marker = themeData.extension<_CustomMarkerExtension>();

          expect(
            themeData.brightness,
            equals(variant.brightness),
            reason: variant.label,
          );
          expect(
            trTheme.colors.primary,
            equals(customPrimary),
            reason: variant.label,
          );
          expect(
            trTheme.typography.bodyMedium,
            equals(customTypography.bodyMedium),
            reason: variant.label,
          );
          expect(
            trTheme.borderRadius.md,
            equals(BorderRadius.zero),
            reason: variant.label,
          );
          expect(trTheme.spacing.md, equals(20.0), reason: variant.label);
          expect(
            trTheme.shadows.sm,
            equals(customShadow),
            reason: variant.label,
          );
          expect(trTheme.borderWidth, equals(2.5), reason: variant.label);
          expect(
            themeData.colorScheme.primary,
            equals(customPrimary),
            reason: variant.label,
          );
          expect(
            themeData.scaffoldBackgroundColor,
            equals(customBackground),
            reason: variant.label,
          );
          expect(
            themeData.textTheme.bodyMedium?.fontFamily,
            equals('Inter'),
            reason: variant.label,
          );
          expect(marker?.tag, equals('editorial'), reason: variant.label);
          expect(
            (themeData.inputDecorationTheme.border as OutlineInputBorder)
                .borderSide
                .width,
            equals(2.5),
            reason: variant.label,
          );
          expect(
            (themeData.inputDecorationTheme.enabledBorder as OutlineInputBorder)
                .borderSide
                .width,
            equals(2.5),
            reason: variant.label,
          );
          expect(
            (themeData.inputDecorationTheme.focusedBorder as OutlineInputBorder)
                .borderSide
                .width,
            equals(5.0),
            reason: variant.label,
          );
          expect(
            (themeData.appBarTheme.shape as Border).bottom.width,
            equals(2.5),
            reason: variant.label,
          );
        }
      },
    );

    test(
      'CT-003: TrTheme.copyWith preserva campos e lerp interpola borderWidth e tokens',
      () {
        final themeA = TrTheme(
          colors: TrColors.light().copyWith(primary: const Color(0xFF000000)),
          typography: TrTypography.regular(),
          spacing: TrSpacing.regular().copyWith(md: 12.0),
          borderRadius: TrBorderRadius.regular(),
          shadows: TrShadows.regular(),
          borderWidth: 1.0,
        );
        final themeB = TrTheme(
          colors: TrColors.light().copyWith(primary: const Color(0xFFFFFFFF)),
          typography: TrTypography.regular(),
          spacing: TrSpacing.regular().copyWith(md: 20.0),
          borderRadius: TrBorderRadius.regular(),
          shadows: TrShadows.regular(),
          borderWidth: 3.0,
        );

        final copied = themeA.copyWith(borderWidth: 2.5);
        expect(copied.borderWidth, equals(2.5));
        expect(copied.colors.primary, equals(themeA.colors.primary));
        expect(copied.spacing.md, equals(themeA.spacing.md));

        final lerp0 = themeA.lerp(themeB, 0.0);
        final lerpHalf = themeA.lerp(themeB, 0.5);
        final lerp1 = themeA.lerp(themeB, 1.0);

        expect(lerp0.borderWidth, equals(1.0));
        expect(lerpHalf.borderWidth, equals(2.0));
        expect(lerp1.borderWidth, equals(3.0));
        expect(lerpHalf.spacing.md, equals(16.0));
        expect(
          lerpHalf.colors.primary,
          equals(Color.lerp(const Color(0xFF000000), const Color(0xFFFFFFFF), 0.5)),
        );
      },
    );

    test(
      'CT-004: TrTheme rejeita borderWidth negativo com AssertionError',
      () {
        final baseTheme = TrTheme.light().extension<TrTheme>()!;

        expect(
          () => TrTheme(
            colors: TrColors.light(),
            typography: TrTypography.regular(),
            spacing: TrSpacing.regular(),
            borderRadius: TrBorderRadius.regular(),
            shadows: TrShadows.regular(),
            borderWidth: -0.01,
          ),
          throwsA(isA<AssertionError>()),
        );
        expect(
          () => TrTheme.light(borderWidth: -0.1),
          throwsA(isA<AssertionError>()),
        );
        expect(
          () => TrTheme.dark(borderWidth: -1.0),
          throwsA(isA<AssertionError>()),
        );
        expect(
          () => baseTheme.copyWith(borderWidth: -0.5),
          throwsA(isA<AssertionError>()),
        );
      },
    );

    test(
      'CT-005: TrTheme.lerp aplica fallback seguro quando other e null ou incompativel',
      () {
        final baseTheme = TrTheme.light(borderWidth: 2.0).extension<TrTheme>()!;

        final resNull = baseTheme.lerp(null, 0.5);
        final resForeign = baseTheme.lerp(const _ForeignThemeExtension(), 0.5);

        expect(identical(resNull, baseTheme), isTrue);
        expect(identical(resForeign, baseTheme), isTrue);
        expect(resNull.borderWidth, equals(2.0));
        expect(resForeign.borderWidth, equals(2.0));
      },
    );

    test(
      'CT-006: TrTheme aceita fronteira borderWidth == 0.0 sem erro',
      () {
        final baseTheme = TrTheme.light().extension<TrTheme>()!;

        final direct = TrTheme(
          colors: TrColors.light(),
          typography: TrTypography.regular(),
          spacing: TrSpacing.regular(),
          borderRadius: TrBorderRadius.regular(),
          shadows: TrShadows.regular(),
          borderWidth: 0.0,
        );
        final lightZero = TrTheme.light(borderWidth: 0.0);
        final darkZero = TrTheme.dark(borderWidth: 0.0);
        final copiedZero = baseTheme.copyWith(borderWidth: 0.0);

        expect(direct.borderWidth, equals(0.0));
        expect(lightZero.extension<TrTheme>()!.borderWidth, equals(0.0));
        expect(darkZero.extension<TrTheme>()!.borderWidth, equals(0.0));
        expect(copiedZero.borderWidth, equals(0.0));
        expect(
          (lightZero.inputDecorationTheme.focusedBorder as OutlineInputBorder)
              .borderSide
              .width,
          equals(2.0),
        );
      },
    );

    testWidgets(
      'CT-007: TrTheme.of(context) resolve e atualiza tema customizado dinamicamente',
      (tester) async {
        final initialTheme = TrTheme.light(
          borderWidth: 1.5,
          colors: TrColors.light().copyWith(primary: const Color(0xFF0EA5E9)),
        );
        final updatedTheme = TrTheme.dark(
          borderWidth: 2.5,
          colors: TrColors.dark().copyWith(primary: const Color(0xFFE11D48)),
        );
        final themeNotifier = ValueNotifier<ThemeData>(initialTheme);
        addTearDown(themeNotifier.dispose);

        late TrTheme resolved;

        await tester.pumpWidget(
          ValueListenableBuilder<ThemeData>(
            valueListenable: themeNotifier,
            builder: (context, theme, _) {
              return MaterialApp(
                theme: theme,
                home: Builder(
                  builder: (innerContext) {
                    resolved = TrTheme.of(innerContext);
                    return const SizedBox.shrink();
                  },
                ),
              );
            },
          ),
        );

        expect(resolved.borderWidth, equals(1.5));
        expect(resolved.colors.primary, equals(const Color(0xFF0EA5E9)));
        expect(tester.takeException(), isNull);

        themeNotifier.value = updatedTheme;
        await tester.pumpAndSettle();

        expect(resolved.borderWidth, equals(2.5));
        expect(resolved.colors.primary, equals(const Color(0xFFE11D48)));
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-008: TrTheme.of(context) aplica fallback seguro sem extensao TrTheme',
      (tester) async {
        late TrTheme lightResolved;
        late TrTheme darkResolved;

        await tester.pumpWidget(
          MaterialApp(
            key: const ValueKey('light-fallback'),
            theme: ThemeData.light(),
            home: Builder(
              builder: (context) {
                lightResolved = TrTheme.of(context);
                return const SizedBox.shrink();
              },
            ),
          ),
        );

        expect(lightResolved.borderWidth, equals(1.0));
        expect(lightResolved.colors.surface, equals(TrColors.light().surface));
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(
          MaterialApp(
            key: const ValueKey('dark-fallback'),
            theme: ThemeData.dark(),
            home: Builder(
              builder: (context) {
                darkResolved = TrTheme.of(context);
                return const SizedBox.shrink();
              },
            ),
          ),
        );

        expect(darkResolved.borderWidth, equals(1.0));
        expect(darkResolved.colors.surface, equals(TrColors.dark().surface));
        expect(tester.takeException(), isNull);
      },
    );
  });
}
