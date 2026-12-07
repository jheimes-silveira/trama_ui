import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/app_router.dart';

const List<String> _all52Routes = <String>[
  // Onda 1 (9)
  AppRoutes.collapsible,
  AppRoutes.focusedOutline,
  AppRoutes.portal,
  AppRoutes.tappable,
  AppRoutes.divider,
  AppRoutes.resizable,
  AppRoutes.scaffold,
  AppRoutes.alert,
  AppRoutes.progress,
  // Onda 2 (20)
  AppRoutes.dialog,
  AppRoutes.sheet,
  AppRoutes.persistentSheet,
  AppRoutes.toast,
  AppRoutes.popover,
  AppRoutes.popoverMenu,
  AppRoutes.contextMenu,
  AppRoutes.tooltip,
  AppRoutes.tile,
  AppRoutes.tileGroup,
  AppRoutes.selectTileGroup,
  AppRoutes.selectMenuTile,
  AppRoutes.accordion,
  AppRoutes.avatar,
  AppRoutes.badge,
  AppRoutes.calendar,
  AppRoutes.card,
  AppRoutes.item,
  AppRoutes.itemGroup,
  AppRoutes.lineCalendar,
  // Onda 3 (17)
  AppRoutes.autocomplete,
  AppRoutes.button,
  AppRoutes.checkbox,
  AppRoutes.dateField,
  AppRoutes.label,
  AppRoutes.multiSelect,
  AppRoutes.otpField,
  AppRoutes.picker,
  AppRoutes.radio,
  AppRoutes.select,
  AppRoutes.selectGroup,
  AppRoutes.slider,
  AppRoutes.trSwitch,
  AppRoutes.textField,
  AppRoutes.textFormField,
  AppRoutes.timeField,
  AppRoutes.timePicker,
  // Onda 4 (6)
  AppRoutes.bottomNavigationBar,
  AppRoutes.breadcrumb,
  AppRoutes.header,
  AppRoutes.pagination,
  AppRoutes.sidebar,
  AppRoutes.tabs,
];

void main() {
  group(
    'CT-021 — Paridade de páginas dos 52 componentes com abas obrigatórias e sync ?tab=',
    () {
      testWidgets(
        'Todas as 52 rotas renderizam Visão Geral, Código e Acessibilidade com deep-link e sync ?tab=',
        (tester) async {
          expect(_all52Routes, hasLength(52));

          tester.view.physicalSize = const Size(1280, 800);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          final router = createAppRouter(
            themeModeBuilder: () => ThemeMode.light,
            onThemeModeChanged: () {},
          );
          addTearDown(router.dispose);

          await tester.pumpWidget(
            MaterialApp.router(
              theme: TrTheme.light(),
              darkTheme: TrTheme.dark(),
              routerConfig: router,
            ),
          );
          await tester.pumpAndSettle();

          for (final route in _all52Routes) {
            router.go('/$route?tab=accessibility');
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 300));

            expect(
              tester.takeException(),
              isNull,
              reason: 'Exceção ao abrir /$route?tab=accessibility',
            );
            expect(
              find.text('Visão Geral'),
              findsWidgets,
              reason: 'Faltou aba Visão Geral em /$route',
            );
            expect(
              find.text('Código'),
              findsWidgets,
              reason: 'Faltou aba Código em /$route',
            );
            expect(
              find.text('Acessibilidade'),
              findsWidgets,
              reason: 'Faltou aba Acessibilidade em /$route',
            );
            expect(
              router.routeInformationProvider.value.uri.queryParameters['tab'],
              equals('accessibility'),
              reason: 'Deep-link ?tab=accessibility falhou em /$route',
            );
          }

          // Verifica sincronização bidirecional ao trocar abas em rota representativa.
          router.go('/${AppRoutes.tabs}?tab=accessibility');
          await tester.pumpAndSettle();

          await tester.tap(find.text('Código').first);
          await tester.pumpAndSettle();
          expect(
            router.routeInformationProvider.value.uri.queryParameters['tab'],
            equals('code'),
          );

          await tester.tap(find.text('Visão Geral').first);
          await tester.pumpAndSettle();
          expect(
            router.routeInformationProvider.value.uri.queryParameters['tab'],
            equals('overview'),
          );
        },
      );
    },
  );

  group(
    'CT-022 — Resiliência das páginas documentais para query param ?tab= inválido ou vazio',
    () {
      testWidgets(
        'Query param ?tab= inválido ou vazio faz fallback seguro para índice 0 (Visão Geral)',
        (tester) async {
          tester.view.physicalSize = const Size(1280, 800);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          final router = createAppRouter(
            themeModeBuilder: () => ThemeMode.light,
            onThemeModeChanged: () {},
          );
          addTearDown(router.dispose);

          await tester.pumpWidget(
            MaterialApp.router(
              theme: TrTheme.light(),
              darkTheme: TrTheme.dark(),
              routerConfig: router,
            ),
          );
          await tester.pumpAndSettle();

          const sampleRoutes = <String>[
            AppRoutes.alert,
            AppRoutes.dialog,
            AppRoutes.select,
            AppRoutes.tabs,
          ];
          const invalidQueries = <String>['?tab=invalida', '?tab=', '?tab=999'];

          for (final route in sampleRoutes) {
            for (final query in invalidQueries) {
              router.go('/$route$query');
              await tester.pumpAndSettle();

              expect(
                tester.takeException(),
                isNull,
                reason: 'Exceção em /$route$query',
              );
              final tabBar = tester.widget<TabBar>(find.byType(TabBar).first);
              expect(
                tabBar.controller?.index ?? 0,
                equals(0),
                reason: 'Fallback não selecionou aba 0 em /$route$query',
              );
            }
          }
        },
      );
    },
  );
}
