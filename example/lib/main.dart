import 'dart:async' show unawaited;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import 'app_router.dart';
import 'theme/catalog_theme_controller.dart';
import 'theme/catalog_theme_storage.dart';
import 'theme/storybook_theme_config.dart';

void main() {
  runApp(const TramaUIExampleApp());
}

/// Fallback Material delegate enabling `pt_BR` without adding
/// `flutter_localizations` as an extra dependency in `example/`.
class _ExampleMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _ExampleMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      DefaultMaterialLocalizations.load(locale);

  @override
  bool shouldReload(covariant _ExampleMaterialLocalizationsDelegate old) =>
      false;
}

/// Fallback Cupertino delegate enabling `pt_BR` without extra dependencies.
class _ExampleCupertinoLocalizationsDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const _ExampleCupertinoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      DefaultCupertinoLocalizations.load(locale);

  @override
  bool shouldReload(covariant _ExampleCupertinoLocalizationsDelegate old) =>
      false;
}

class TramaUIExampleApp extends StatefulWidget {
  const TramaUIExampleApp({super.key});

  @override
  State<TramaUIExampleApp> createState() => _TramaUIExampleAppState();
}

class _TramaUIExampleAppState extends State<TramaUIExampleApp> {
  late final CatalogThemeController _themeController;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _themeController = CatalogThemeController(
      storage: const SharedPreferencesCatalogThemeStorage(),
    );
    unawaited(_themeController.load());
    _router = createAppRouter(
      themeModeBuilder: () => _themeController.themeMode,
      onThemeModeChanged: () => _themeController.toggleThemeMode(),
      themeIdBuilder: () => _themeController.themeId,
      onThemeSelected: (id) => _themeController.selectTheme(id),
      refreshListenable: _themeController,
    );
  }

  @override
  void dispose() {
    _router.dispose();
    _themeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _themeController,
      builder: (context, _) {
        final activePreset = _themeController.activePreset;
        return MaterialApp.router(
          title: 'Trama UI - Documentação Visual',
          debugShowCheckedModeBanner: false,
          theme: TrStorybookThemeConfig.applyTo(activePreset.lightTheme()),
          darkTheme: TrStorybookThemeConfig.applyTo(activePreset.darkTheme()),
          themeMode: _themeController.themeMode,
          locale: const Locale('pt', 'BR'),
          supportedLocales: TrLocalizations.supportedLocales,
          localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
            TrLocalizations.delegate,
            _ExampleMaterialLocalizationsDelegate(),
            _ExampleCupertinoLocalizationsDelegate(),
            DefaultWidgetsLocalizations.delegate,
          ],
          builder: (context, child) => StorybookThemeScope(
            theme: TrStorybookThemeConfig.storybookThemeOf(context),
            child: child ?? const SizedBox.shrink(),
          ),
          routerConfig: _router,
        );
      },
    );
  }
}
