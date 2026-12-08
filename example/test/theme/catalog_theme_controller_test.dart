import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trama_ui_example/theme/catalog_theme_controller.dart';
import 'package:trama_ui_example/theme/catalog_theme_preset.dart';
import 'package:trama_ui_example/theme/catalog_theme_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('CatalogThemeController (unit)', () {
    test(
      'CT-001: inicia em tramaDefault + light e carrega estado salvo via load()',
      () async {
        final storage = InMemoryCatalogThemeStorage(
          initialThemeId: CatalogThemeId.editorial,
          initialThemeMode: ThemeMode.dark,
        );
        final controller = CatalogThemeController(storage: storage);
        var listenerCallCount = 0;
        controller.addListener(() => listenerCallCount++);

        expect(controller.themeId, CatalogThemeId.tramaDefault);
        expect(controller.themeMode, ThemeMode.light);
        expect(controller.activePreset.id, CatalogThemeId.tramaDefault);

        await controller.load();

        expect(controller.themeId, CatalogThemeId.editorial);
        expect(controller.themeMode, ThemeMode.dark);
        expect(controller.activePreset.id, CatalogThemeId.editorial);
        expect(listenerCallCount, 1);

        controller.dispose();
      },
    );

    test(
      'CT-002: selectTheme e toggleThemeMode notificam, persistem e restauram em nova instancia',
      () async {
        final storage = InMemoryCatalogThemeStorage();
        final controller1 = CatalogThemeController(storage: storage);
        var listenerCallCount = 0;
        controller1.addListener(() => listenerCallCount++);

        await controller1.selectTheme(CatalogThemeId.organic);
        await controller1.toggleThemeMode();

        expect(controller1.themeId, CatalogThemeId.organic);
        expect(controller1.themeMode, ThemeMode.dark);
        expect(controller1.activePreset.id, CatalogThemeId.organic);
        expect(listenerCallCount, 2);

        final controller2 = CatalogThemeController(storage: storage);
        await controller2.load();

        expect(controller2.themeId, CatalogThemeId.organic);
        expect(controller2.themeMode, ThemeMode.dark);
        expect(controller2.activePreset.id, CatalogThemeId.organic);

        controller1.dispose();
        controller2.dispose();
      },
    );

    test(
      'CT-003: storage vazio aplica fallback seguro sem lancar excecao',
      () async {
        final storage = InMemoryCatalogThemeStorage();
        final controller = CatalogThemeController(storage: storage);

        await expectLater(controller.load(), completes);

        expect(controller.themeId, CatalogThemeId.tramaDefault);
        expect(controller.themeMode, ThemeMode.light);
        expect(controller.activePreset.id, CatalogThemeId.tramaDefault);

        controller.dispose();
      },
    );

    test('CT-004: selectTheme com o tema ja ativo e idempotente', () async {
      final storage = InMemoryCatalogThemeStorage();
      final controller = CatalogThemeController(storage: storage);

      await controller.selectTheme(CatalogThemeId.corporate);

      var listenerCallCount = 0;
      controller.addListener(() => listenerCallCount++);

      await controller.selectTheme(CatalogThemeId.corporate);

      expect(listenerCallCount, 0);
      expect(controller.themeId, CatalogThemeId.corporate);
      expect(controller.themeMode, ThemeMode.light);

      controller.dispose();
    });
  });

  group('SharedPreferencesCatalogThemeStorage (integration)', () {
    test(
      'CT-005: SharedPreferencesCatalogThemeStorage persiste e restaura via plugin real',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{});

        final controller1 = CatalogThemeController(
          storage: const SharedPreferencesCatalogThemeStorage(),
        );
        await controller1.selectTheme(CatalogThemeId.corporate);
        await controller1.toggleThemeMode();

        final controller2 = CatalogThemeController(
          storage: const SharedPreferencesCatalogThemeStorage(),
        );
        await controller2.load();

        expect(controller2.themeId, CatalogThemeId.corporate);
        expect(controller2.themeMode, ThemeMode.dark);
        expect(controller2.activePreset.id, CatalogThemeId.corporate);

        controller1.dispose();
        controller2.dispose();
      },
    );

    test(
      'CT-006: SharedPreferencesCatalogThemeStorage trata strings invalidas e tipos incompativeis com fallback',
      () async {
        // Cenario A: strings desconhecidas
        SharedPreferences.setMockInitialValues(<String, Object>{
          SharedPreferencesCatalogThemeStorage.themeIdKey: 'sepia',
          SharedPreferencesCatalogThemeStorage.themeModeKey: 'invalid_mode',
        });

        final controllerA = CatalogThemeController(
          storage: const SharedPreferencesCatalogThemeStorage(),
        );
        await expectLater(controllerA.load(), completes);
        expect(controllerA.themeId, CatalogThemeId.tramaDefault);
        expect(controllerA.themeMode, ThemeMode.light);
        controllerA.dispose();

        // Cenario B: tipos incompativeis (int e bool)
        SharedPreferences.setMockInitialValues(<String, Object>{
          SharedPreferencesCatalogThemeStorage.themeIdKey: 42,
          SharedPreferencesCatalogThemeStorage.themeModeKey: true,
        });

        final controllerB = CatalogThemeController(
          storage: const SharedPreferencesCatalogThemeStorage(),
        );
        await expectLater(controllerB.load(), completes);
        expect(controllerB.themeId, CatalogThemeId.tramaDefault);
        expect(controllerB.themeMode, ThemeMode.light);
        controllerB.dispose();
      },
    );
  });
}
