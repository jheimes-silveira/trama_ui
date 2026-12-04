import 'package:flutter/material.dart';

typedef DsProviderBuilder =
    Widget Function(
      ThemeMode themeMode,
      ThemeData lightTheme,
      ThemeData darkTheme,
    );

class DsProvider extends StatelessWidget {
  const DsProvider({
    required this.theme,
    required this.darkTheme,
    required this.themeMode,
    required this.builder,
    super.key,
  });

  final ThemeData theme;
  final ThemeData darkTheme;
  final ThemeMode themeMode;
  final DsProviderBuilder builder;

  @override
  Widget build(BuildContext context) {
    return builder(themeMode, theme, darkTheme);
  }
}
