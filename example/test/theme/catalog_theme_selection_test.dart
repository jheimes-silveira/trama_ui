import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/main.dart';
import 'package:trama_ui_example/presentation/widgets/theme_selector_button.dart';
import 'package:trama_ui_example/theme/catalog_theme_preset.dart';
import 'package:trama_ui_example/theme/catalog_theme_storage.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Finder themeOptionTile(CatalogThemeId id) =>
      find.byKey(ValueKey<String>('theme_option_${id.name}'));

  Finder checkInTile(CatalogThemeId id) => find.descendant(
    of: themeOptionTile(id),
    matching: find.byType(TrIcon),
  );

  void useWideSurface(WidgetTester tester) {
    tester.view.physicalSize = const ui.Size(1400, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
  }

  testWidgets(
    'tema salvo (organic) reflete no trigger do seletor e na opcao marcada',
    (tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        SharedPreferencesCatalogThemeStorage.themeIdKey: 'organic',
      });
      useWideSurface(tester);

      await tester.pumpWidget(const TramaUIExampleApp());
      await tester.pumpAndSettle();

      final button = tester.widget<ThemeSelectorButton>(
        find.byType(ThemeSelectorButton),
      );
      expect(button.selectedTheme, CatalogThemeId.organic);
      expect(
        find.descendant(
          of: find.byType(ThemeSelectorButton),
          matching: find.text('Orgânico'),
        ),
        findsOneWidget,
      );

      await tester.tap(find.byType(ThemeSelectorButton));
      await tester.pumpAndSettle();

      expect(checkInTile(CatalogThemeId.organic), findsOneWidget);
      expect(checkInTile(CatalogThemeId.tramaDefault), findsNothing);
    },
  );

  testWidgets(
    'selecionar editorial em runtime reflete no trigger e na opcao marcada',
    (tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      useWideSurface(tester);

      await tester.pumpWidget(const TramaUIExampleApp());
      await tester.pumpAndSettle();

      await tester.tap(find.byType(ThemeSelectorButton));
      await tester.pumpAndSettle();
      await tester.tap(themeOptionTile(CatalogThemeId.editorial));
      await tester.pumpAndSettle();

      final button = tester.widget<ThemeSelectorButton>(
        find.byType(ThemeSelectorButton),
      );
      expect(button.selectedTheme, CatalogThemeId.editorial);
      expect(
        find.descendant(
          of: find.byType(ThemeSelectorButton),
          matching: find.text('Editorial'),
        ),
        findsOneWidget,
      );

      await tester.tap(find.byType(ThemeSelectorButton));
      await tester.pumpAndSettle();

      expect(checkInTile(CatalogThemeId.editorial), findsOneWidget);
      expect(checkInTile(CatalogThemeId.tramaDefault), findsNothing);
      expect(checkInTile(CatalogThemeId.organic), findsNothing);
    },
  );
}
