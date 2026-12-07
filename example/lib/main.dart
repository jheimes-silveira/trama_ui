import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import 'app_router.dart';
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
  ThemeMode _themeMode = ThemeMode.light;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter(
      themeModeBuilder: () => _themeMode,
      onThemeModeChanged: _toggleTheme,
    );
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  void _toggleTheme() {
    setState(() {
      if (_themeMode == ThemeMode.light) {
        _themeMode = ThemeMode.dark;
      } else if (_themeMode == ThemeMode.dark) {
        _themeMode = ThemeMode.light;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Trama UI - Documentação Visual',
      debugShowCheckedModeBanner: false,
      theme: TrStorybookThemeConfig.applyTo(TrTheme.light()),
      darkTheme: TrStorybookThemeConfig.applyTo(TrTheme.dark()),
      themeMode: _themeMode,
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
  }
}
