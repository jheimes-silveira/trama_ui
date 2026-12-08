import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/main.dart';
import 'package:trama_ui_example/presentation/widgets/theme_selector_button.dart';
import 'package:trama_ui_example/theme/catalog_theme_preset.dart';
import 'package:trama_ui_example/theme/catalog_theme_storage.dart';
import 'package:trama_ui_example/theme/storybook_theme_config.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  testWidgets('TramaUIExampleApp renders home screen', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});

    await tester.pumpWidget(const TramaUIExampleApp());
    await tester.pumpAndSettle();

    expect(find.text('Trama UI'), findsWidgets);
  });

  testWidgets(
    'CT-007: fluxo completo no TramaUIExampleApp atualiza TrTheme e StorybookTheme e persiste entre reinicializações',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});

      final editorialPreset = catalogThemePresetById(CatalogThemeId.editorial);
      final expectedDarkTrTheme = editorialPreset
          .darkTheme()
          .extension<TrTheme>()!;

      await tester.pumpWidget(const TramaUIExampleApp());
      await tester.pumpAndSettle();

      // Seleciona o tema Editorial via ThemeSelectorButton
      await tester.tap(find.byType(ThemeSelectorButton));
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const ValueKey<String>('theme_option_editorial')),
      );
      await tester.pumpAndSettle();

      // Alterna para modo escuro
      await tester.tap(find.byTooltip('Tema claro - Clique para escuro'));
      await tester.pumpAndSettle();

      final activeContext = tester.element(find.byType(ThemeSelectorButton));
      expect(Theme.of(activeContext).brightness, Brightness.dark);
      expect(
        TrTheme.of(activeContext).colors.primary,
        expectedDarkTrTheme.colors.primary,
      );
      expect(
        TrStorybookThemeConfig.storybookThemeOf(activeContext).panelBorderWidth,
        expectedDarkTrTheme.borderWidth,
      );

      // Remonta o app simulando reinicialização sobre o mesmo SharedPreferences
      await tester.pumpWidget(TramaUIExampleApp(key: UniqueKey()));
      await tester.pumpAndSettle();

      final restoredContext = tester.element(find.byType(ThemeSelectorButton));
      expect(Theme.of(restoredContext).brightness, Brightness.dark);
      expect(
        TrTheme.of(restoredContext).colors.primary,
        expectedDarkTrTheme.colors.primary,
      );
      expect(
        TrStorybookThemeConfig.storybookThemeOf(
          restoredContext,
        ).panelBorderWidth,
        expectedDarkTrTheme.borderWidth,
      );
    },
  );

  testWidgets(
    'CT-008: TramaUIExampleApp inicializado com preferências corrompidas aplica fallback para tramaDefault + claro',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        SharedPreferencesCatalogThemeStorage.themeIdKey: 'invalid_theme',
        SharedPreferencesCatalogThemeStorage.themeModeKey: 'invalid_mode',
      });

      final defaultPreset = catalogThemePresetById(CatalogThemeId.tramaDefault);
      final expectedLightTrTheme = defaultPreset
          .lightTheme()
          .extension<TrTheme>()!;

      await tester.pumpWidget(const TramaUIExampleApp());
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);

      final context = tester.element(find.byType(ThemeSelectorButton));
      expect(Theme.of(context).brightness, Brightness.light);
      expect(
        TrTheme.of(context).colors.primary,
        expectedLightTrTheme.colors.primary,
      );
    },
  );
}
