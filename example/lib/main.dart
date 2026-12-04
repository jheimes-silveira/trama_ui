import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';

import 'app_router.dart';

void main() {
  runApp(const TramaUIExampleApp());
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
      themeMode: _themeMode,
      onThemeModeChanged: _toggleTheme,
    );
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
      theme: TrTheme.light(),
      darkTheme: TrTheme.dark(),
      themeMode: _themeMode,
      routerConfig: _router,
    );
  }
}
