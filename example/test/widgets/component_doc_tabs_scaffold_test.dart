import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/foundation/collapsible/collapsible_page.dart';
import 'package:trama_ui_example/presentation/pages/foundation/focused_outline/focused_outline_page.dart';
import 'package:trama_ui_example/presentation/pages/foundation/portal/portal_page.dart';
import 'package:trama_ui_example/presentation/pages/foundation/tappable/tappable_page.dart';
import 'package:trama_ui_example/presentation/widgets/component_doc_tabs_scaffold.dart';

GoRouter _buildRouter({
  required String initialLocation,
  required Widget Function(BuildContext context, GoRouterState state) builder,
}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: <RouteBase>[GoRoute(path: '/foundation/demo', builder: builder)],
  );
}

List<ComponentDocTab> _buildSampleTabs() {
  return <ComponentDocTab>[
    ComponentDocTab(
      id: 'overview',
      label: 'Visão Geral',
      icon: TrIcons.visibility,
      child: const Center(child: Text('Preview Tab')),
    ),
    ComponentDocTab(
      id: 'code',
      label: 'Código',
      icon: TrIcons.fileText,
      child: const Center(child: Text('Code Snippet')),
    ),
    ComponentDocTab(
      id: 'accessibility',
      label: 'Acessibilidade',
      icon: TrIcons.accessibility,
      child: const Center(child: Text('WCAG Notes')),
    ),
  ];
}

void main() {
  group('CT-029 — ComponentDocTabsScaffold e páginas Foundation', () {
    testWidgets(
      'ComponentDocTabsScaffold alterna conteúdo entre Visão Geral, Código e Acessibilidade sincronizando URL ?tab=',
      (tester) async {
        final router = _buildRouter(
          initialLocation: '/foundation/demo',
          builder: (context, state) => ComponentDocTabsScaffold(
            routePath: 'foundation/demo',
            tabs: _buildSampleTabs(),
          ),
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

        expect(find.text('Preview Tab'), findsOneWidget);
        expect(find.text('Code Snippet'), findsNothing);
        expect(find.text('WCAG Notes'), findsNothing);

        await tester.tap(find.text('Código'));
        await tester.pumpAndSettle();

        expect(find.text('Preview Tab'), findsNothing);
        expect(find.text('Code Snippet'), findsOneWidget);
        expect(find.text('WCAG Notes'), findsNothing);
        expect(
          router.routeInformationProvider.value.uri.queryParameters['tab'],
          equals('code'),
        );

        await tester.tap(find.text('Acessibilidade'));
        await tester.pumpAndSettle();

        expect(find.text('Preview Tab'), findsNothing);
        expect(find.text('Code Snippet'), findsNothing);
        expect(find.text('WCAG Notes'), findsOneWidget);
        expect(
          router.routeInformationProvider.value.uri.queryParameters['tab'],
          equals('accessibility'),
        );
      },
    );

    testWidgets(
      'As 4 páginas Foundation renderizam abas Visão Geral, Código e Acessibilidade em light e dark',
      (tester) async {
        final pages = <({String name, String componentTitle, Widget page})>[
          (
            name: 'CollapsiblePage',
            componentTitle: 'TrCollapsible',
            page: const CollapsiblePage(),
          ),
          (
            name: 'FocusedOutlinePage',
            componentTitle: 'TrFocusedOutline',
            page: const FocusedOutlinePage(),
          ),
          (
            name: 'PortalPage',
            componentTitle: 'TrPortal',
            page: const PortalPage(),
          ),
          (
            name: 'TappablePage',
            componentTitle: 'TrTappable',
            page: const TappablePage(),
          ),
        ];

        for (final entry in pages) {
          await tester.pumpWidget(
            MaterialApp(
              theme: TrTheme.light(),
              darkTheme: TrTheme.dark(),
              themeMode: ThemeMode.light,
              home: entry.page,
            ),
          );
          await tester.pumpAndSettle();

          final lightContext = tester.element(
            find.byType(ComponentDocTabsScaffold),
          );
          expect(
            Theme.of(lightContext).brightness,
            equals(Brightness.light),
            reason: '${entry.name} deve iniciar com ThemeMode.light aplicado',
          );
          expect(
            find.text('Visão Geral'),
            findsOneWidget,
            reason: '${entry.name} deve exibir aba Visão Geral',
          );
          expect(
            find.text('Código'),
            findsOneWidget,
            reason: '${entry.name} deve exibir aba Código',
          );
          expect(
            find.text('Acessibilidade'),
            findsOneWidget,
            reason: '${entry.name} deve exibir aba Acessibilidade',
          );
          expect(
            find.text(entry.componentTitle),
            findsOneWidget,
            reason:
                '${entry.name} deve renderizar cabeçalho da aba Visão Geral',
          );
          expect(
            find.text('Playground Interativo'),
            findsOneWidget,
            reason:
                '${entry.name} deve renderizar seção Playground Interativo na aba Visão Geral',
          );

          await tester.tap(find.text('Código'));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          expect(
            find.text('${entry.componentTitle} — Código'),
            findsOneWidget,
            reason: '${entry.name} deve renderizar cabeçalho da aba Código',
          );
          expect(
            find.text('Parâmetros'),
            findsOneWidget,
            reason:
                '${entry.name} deve renderizar seção Parâmetros na aba Código',
          );
          expect(
            find.text('Playground Interativo'),
            findsNothing,
            reason:
                '${entry.name} não deve manter Visão Geral após trocar para Código',
          );

          await tester.tap(find.text('Acessibilidade'));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          expect(
            find.text('${entry.componentTitle} — Acessibilidade'),
            findsOneWidget,
            reason:
                '${entry.name} deve renderizar cabeçalho da aba Acessibilidade',
          );
          expect(
            find.text('Critérios WCAG 2.1 AA Atendidos'),
            findsOneWidget,
            reason:
                '${entry.name} deve renderizar critérios WCAG na aba Acessibilidade',
          );
          expect(
            find.text('Parâmetros'),
            findsNothing,
            reason:
                '${entry.name} não deve manter Código após trocar para Acessibilidade',
          );

          // Alterna para dark mode preservando a aba Acessibilidade ativa.
          await tester.pumpWidget(
            MaterialApp(
              theme: TrTheme.light(),
              darkTheme: TrTheme.dark(),
              themeMode: ThemeMode.dark,
              home: entry.page,
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);

          final darkContext = tester.element(
            find.byType(ComponentDocTabsScaffold),
          );
          expect(
            Theme.of(darkContext).brightness,
            equals(Brightness.dark),
            reason:
                '${entry.name} deve aplicar Brightness.dark em ThemeMode.dark',
          );
          expect(
            find.text('${entry.componentTitle} — Acessibilidade'),
            findsOneWidget,
            reason:
                '${entry.name} deve preservar aba Acessibilidade após alternar para dark mode',
          );
          expect(
            find.text('Critérios WCAG 2.1 AA Atendidos'),
            findsOneWidget,
            reason:
                '${entry.name} deve manter conteúdo de Acessibilidade visível em dark mode',
          );
          expect(
            find.text('Playground Interativo'),
            findsNothing,
            reason:
                '${entry.name} não deve resetar para Visão Geral ao alternar para dark mode',
          );
        }
      },
    );

    testWidgets(
      'ComponentDocTabsScaffold preserva aba selecionada após mudança de ThemeMode e MediaQuery sem GoRouter',
      (tester) async {
        final themeMode = ValueNotifier<ThemeMode>(ThemeMode.light);
        final mediaSize = ValueNotifier<Size>(const Size(800, 600));
        addTearDown(themeMode.dispose);
        addTearDown(mediaSize.dispose);

        await tester.pumpWidget(
          ValueListenableBuilder<ThemeMode>(
            valueListenable: themeMode,
            builder: (context, mode, _) {
              return ValueListenableBuilder<Size>(
                valueListenable: mediaSize,
                builder: (context, size, _) {
                  return MediaQuery(
                    data: MediaQueryData(size: size),
                    child: MaterialApp(
                      theme: TrTheme.light(),
                      darkTheme: TrTheme.dark(),
                      themeMode: mode,
                      home: ComponentDocTabsScaffold(
                        routePath: 'foundation/demo',
                        tabs: _buildSampleTabs(),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Preview Tab'), findsOneWidget);

        await tester.tap(find.text('Código'));
        await tester.pumpAndSettle();

        expect(find.text('Code Snippet'), findsOneWidget);
        expect(find.text('Preview Tab'), findsNothing);

        themeMode.value = ThemeMode.dark;
        mediaSize.value = const Size(1200, 900);
        await tester.pumpAndSettle();

        final darkContext = tester.element(
          find.byType(ComponentDocTabsScaffold),
        );
        expect(Theme.of(darkContext).brightness, equals(Brightness.dark));
        expect(find.text('Code Snippet'), findsOneWidget);
        expect(find.text('Preview Tab'), findsNothing);

        await tester.tap(find.text('Acessibilidade'));
        await tester.pumpAndSettle();

        expect(find.text('WCAG Notes'), findsOneWidget);
        expect(find.text('Code Snippet'), findsNothing);

        themeMode.value = ThemeMode.light;
        await tester.pumpAndSettle();

        final lightContext = tester.element(
          find.byType(ComponentDocTabsScaffold),
        );
        expect(Theme.of(lightContext).brightness, equals(Brightness.light));
        expect(find.text('WCAG Notes'), findsOneWidget);
        expect(find.text('Preview Tab'), findsNothing);
      },
    );

    testWidgets(
      'ComponentDocTabsScaffold com initialTabId e GoRouter permite troca livre de abas e preserva aba ao mudar tema',
      (tester) async {
        final themeMode = ValueNotifier<ThemeMode>(ThemeMode.light);
        addTearDown(themeMode.dispose);

        final router = _buildRouter(
          initialLocation: '/foundation/demo',
          builder: (context, state) => ComponentDocTabsScaffold(
            routePath: 'foundation/demo',
            initialTabId: 'code',
            tabs: _buildSampleTabs(),
          ),
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          ValueListenableBuilder<ThemeMode>(
            valueListenable: themeMode,
            builder: (context, mode, _) {
              return MaterialApp.router(
                theme: TrTheme.light(),
                darkTheme: TrTheme.dark(),
                themeMode: mode,
                routerConfig: router,
              );
            },
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Code Snippet'), findsOneWidget);
        expect(find.text('Preview Tab'), findsNothing);
        expect(find.text('WCAG Notes'), findsNothing);

        await tester.tap(find.text('Acessibilidade'));
        await tester.pumpAndSettle();

        expect(find.text('WCAG Notes'), findsOneWidget);
        expect(find.text('Code Snippet'), findsNothing);
        expect(
          router.routeInformationProvider.value.uri.queryParameters['tab'],
          equals('accessibility'),
        );

        await tester.tap(find.text('Visão Geral'));
        await tester.pumpAndSettle();

        expect(find.text('Preview Tab'), findsOneWidget);
        expect(find.text('WCAG Notes'), findsNothing);
        expect(
          router.routeInformationProvider.value.uri.queryParameters['tab'],
          equals('overview'),
        );

        themeMode.value = ThemeMode.dark;
        await tester.pumpAndSettle();

        final darkContext = tester.element(
          find.byType(ComponentDocTabsScaffold),
        );
        expect(Theme.of(darkContext).brightness, equals(Brightness.dark));
        expect(find.text('Preview Tab'), findsOneWidget);
        expect(find.text('Code Snippet'), findsNothing);
        expect(
          router.routeInformationProvider.value.uri.queryParameters['tab'],
          equals('overview'),
        );
      },
    );

    testWidgets(
      'ComponentDocTabsScaffold sincroniza aba quando rota GoRouter muda externamente',
      (tester) async {
        final router = _buildRouter(
          initialLocation: '/foundation/demo',
          builder: (context, state) => ComponentDocTabsScaffold(
            routePath: 'foundation/demo',
            tabs: _buildSampleTabs(),
          ),
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          MaterialApp.router(theme: TrTheme.light(), routerConfig: router),
        );
        await tester.pumpAndSettle();

        expect(find.text('Preview Tab'), findsOneWidget);

        router.go('/foundation/demo?tab=accessibility');
        await tester.pumpAndSettle();

        expect(find.text('WCAG Notes'), findsOneWidget);
        expect(find.text('Preview Tab'), findsNothing);

        router.go('/foundation/demo');
        await tester.pumpAndSettle();

        expect(find.text('Preview Tab'), findsOneWidget);
        expect(find.text('WCAG Notes'), findsNothing);
      },
    );
  });

  group('CT-030 — Fallback determinístico de aba desconhecida em ComponentDocTabsScaffold', () {
    testWidgets(
      'ComponentDocTabsScaffold com ?tab=desconhecido cai deterministicamente na aba 0 (Visão Geral)',
      (tester) async {
        final router = _buildRouter(
          initialLocation: '/foundation/demo?tab=desconhecido',
          builder: (context, state) => ComponentDocTabsScaffold(
            routePath: 'foundation/demo',
            tabs: _buildSampleTabs(),
          ),
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          MaterialApp.router(theme: TrTheme.light(), routerConfig: router),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.text('Preview Tab'), findsOneWidget);
        expect(find.text('Code Snippet'), findsNothing);
        expect(find.text('WCAG Notes'), findsNothing);

        // Também valida fallback quando initialTabId explícito é desconhecido sem GoRouter.
        await tester.pumpWidget(
          MaterialApp(
            theme: TrTheme.light(),
            home: ComponentDocTabsScaffold(
              routePath: 'foundation/demo',
              initialTabId: 'desconhecido',
              tabs: _buildSampleTabs(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.text('Preview Tab'), findsOneWidget);
        expect(find.text('Code Snippet'), findsNothing);
        expect(find.text('WCAG Notes'), findsNothing);
      },
    );
  });
}
