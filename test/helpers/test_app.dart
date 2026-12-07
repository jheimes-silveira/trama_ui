import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:trama_ui/trama_ui.dart';

/// Fallback Material delegate for tests without `flutter_localizations`,
/// allowing non-English locales such as `pt_BR` without framework warnings.
class _TestMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const _TestMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      DefaultMaterialLocalizations.load(locale);

  @override
  bool shouldReload(covariant _TestMaterialLocalizationsDelegate old) => false;
}

/// Fallback Cupertino delegate for tests without `flutter_localizations`.
class _TestCupertinoLocalizationsDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const _TestCupertinoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      DefaultCupertinoLocalizations.load(locale);

  @override
  bool shouldReload(covariant _TestCupertinoLocalizationsDelegate old) => false;
}

/// Builds a customized [ThemeData] backed by [TrTheme] for widget test suites.
ThemeData buildCustomTrTheme({
  Brightness brightness = Brightness.light,
  Color? primary,
  Color? surface,
  double? radiusMd,
}) {
  final base = brightness == Brightness.dark
      ? TrTheme.dark()
      : TrTheme.light();
  final baseExtension = base.extension<TrTheme>()!;
  final customColors = baseExtension.colors.copyWith(
    primary: primary,
    surface: surface,
  );
  final customRadius = radiusMd != null
      ? baseExtension.borderRadius.copyWith(
          md: BorderRadius.circular(radiusMd),
        )
      : baseExtension.borderRadius;

  return base.copyWith(
    colorScheme: base.colorScheme.copyWith(
      primary: customColors.primary,
      surface: customColors.surface,
    ),
    extensions: <ThemeExtension<dynamic>>[
      baseExtension.copyWith(
        colors: customColors,
        borderRadius: customRadius,
      ),
    ],
  );
}

/// Shared [MaterialApp] harness for `flutter_test` suites across all waves.
///
/// Wires [TrTheme.light] / [TrTheme.dark] (or a custom [theme]),
/// [TrLocalizations.delegate], optional [locale], [textScaler], and
/// [disableAnimations] without external dependencies.
Widget buildTestApp({
  required Widget child,
  ThemeData? theme,
  ThemeData? darkTheme,
  ThemeMode themeMode = ThemeMode.light,
  Locale? locale = const Locale('pt', 'BR'),
  List<Locale> supportedLocales = TrLocalizations.supportedLocales,
  bool includeTrLocalizations = true,
  bool wrapInScaffold = true,
  TextScaler? textScaler,
  bool disableAnimations = false,
}) {
  Widget home = wrapInScaffold ? Scaffold(body: child) : child;

  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: theme ?? TrTheme.light(),
    darkTheme: darkTheme ?? TrTheme.dark(),
    themeMode: themeMode,
    locale: locale,
    supportedLocales: supportedLocales,
    localizationsDelegates: <LocalizationsDelegate<dynamic>>[
      if (includeTrLocalizations) TrLocalizations.delegate,
      const _TestMaterialLocalizationsDelegate(),
      const _TestCupertinoLocalizationsDelegate(),
      DefaultWidgetsLocalizations.delegate,
    ],
    builder: (context, widget) {
      final mediaQuery = MediaQuery.of(context);
      return MediaQuery(
        data: mediaQuery.copyWith(
          textScaler: textScaler ?? mediaQuery.textScaler,
          disableAnimations: disableAnimations || mediaQuery.disableAnimations,
        ),
        child: widget ?? const SizedBox.shrink(),
      );
    },
    home: home,
  );
}
