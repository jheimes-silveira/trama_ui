// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/app_router.dart';
import 'package:trama_ui_example/main.dart';
import 'package:trama_ui_example/presentation/pages/introduction/home_page.dart';

void main() {
  group(
    'CT-027 — Jornada E2E Desktop (1280x800): menu -> componente -> tema claro/escuro -> abas',
    () {
      testWidgets(
        'Navega no catálogo desktop, alterna tema claro/escuro e percorre abas Código e Acessibilidade',
        (tester) async {
          tester.view.physicalSize = const Size(1280, 800);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          await tester.pumpWidget(const TramaUIExampleApp());
          await tester.pumpAndSettle();

          // Inicia em HomePage no modo claro
          expect(find.byType(HomePage), findsOneWidget);
          final initialContext = tester.element(find.byType(HomePage));
          expect(
            Theme.of(initialContext).brightness,
            equals(Brightness.light),
          );

          // Localiza e seleciona 'Select' dentro da categoria 'Form' no menu lateral
          final sidebarScrollable = find.descendant(
            of: find.descendant(
              of: find.byType(TrSidebar),
              matching: find.byType(ListView),
            ),
            matching: find.byType(Scrollable),
          );
          await tester.scrollUntilVisible(
            find.text('Select'),
            200,
            scrollable: sidebarScrollable,
          );
          await tester.ensureVisible(find.text('Select'));
          await tester.pumpAndSettle();
          await tester.tap(find.text('Select'));
          await tester.pumpAndSettle();

          expect(find.text('Visão Geral'), findsWidgets);
          expect(tester.takeException(), isNull);

          // Alterna tema claro -> escuro pelo botão no cabeçalho
          final themeButton = find.byTooltip(
            'Tema claro - Clique para escuro',
          );
          expect(themeButton, findsOneWidget);
          await tester.tap(themeButton);
          await tester.pumpAndSettle();

          final darkContext = tester.element(find.byType(Scaffold).first);
          expect(Theme.of(darkContext).brightness, equals(Brightness.dark));

          // Navega para aba Código e depois Acessibilidade
          await tester.tap(find.text('Código').first);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);

          await tester.tap(find.text('Acessibilidade').first);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        },
      );
    },
  );

  group(
    'CT-028 — Jornada E2E Compacto (360x640): aba inválida, tema escuro e rota inexistente',
    () {
      testWidgets(
        'Viewport compacto 360x640 tolera ?tab= inválido, alternância de tema e rota desconhecida sem overflow',
        (tester) async {
          tester.view.physicalSize = const Size(360, 640);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          var themeMode = ThemeMode.light;
          late StateSetter rebuildApp;
          final router = createAppRouter(
            themeModeBuilder: () => themeMode,
            onThemeModeChanged: () {
              rebuildApp(() {
                themeMode = themeMode == ThemeMode.light
                    ? ThemeMode.dark
                    : ThemeMode.light;
              });
            },
          );
          addTearDown(router.dispose);

          await tester.pumpWidget(
            StatefulBuilder(
              builder: (context, setState) {
                rebuildApp = setState;
                return MaterialApp.router(
                  theme: TrTheme.light(),
                  darkTheme: TrTheme.dark(),
                  themeMode: themeMode,
                  routerConfig: router,
                );
              },
            ),
          );
          await tester.pumpAndSettle();

          // Navega para /components/overlay/dialog?tab=nao-existe
          router.go('/${AppRoutes.dialog}?tab=nao-existe');
          await tester.pumpAndSettle();
          expect(find.text('Visão Geral'), findsWidgets);

          // Alterna tema claro -> escuro no cabeçalho compacto
          await tester.tap(find.byTooltip('Tema claro - Clique para escuro'));
          await tester.pumpAndSettle();
          expect(themeMode, equals(ThemeMode.dark));

          // Abre menu compacto (drawer)
          await tester.tap(find.byTooltip('Abrir menu'));
          await tester.pumpAndSettle();
          expect(find.byType(Drawer), findsOneWidget);

          // Fecha drawer antes de trocar rota
          Navigator.of(tester.element(find.byType(Drawer))).pop();
          await tester.pumpAndSettle();

          // Navega para rota desconhecida e valida recuperação para HomePage
          router.go('/rota-desconhecida');
          await tester.pumpAndSettle();
          expect(find.byType(HomePage), findsOneWidget);
          expect(tester.takeException(), isNull);
        },
      );
    },
  );
}
