import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/app_router.dart';
import 'package:trama_ui_example/data/models/menu_model.dart';
import 'package:trama_ui_example/presentation/widgets/component_doc_tabs_scaffold.dart';

/// Termos proibidos no catálogo de consumidor final (internos/legado/utilitários).
///
/// Compartilhado com a extensão de T7 deste mesmo arquivo.
const List<String> excludedCatalogTerms = <String>[
  '_internal',
  '_legacy',
  'focused_outline',
  'portal',
  'tappable',
];

/// Retorna, de forma determinística e ordenada, os valores repetidos em
/// [values] (cada valor duplicado aparece uma única vez no resultado).
///
/// Função pura, reutilizável pela extensão de T7 (negative companion).
List<String> findDuplicateValues(Iterable<String> values) {
  final counts = <String, int>{};
  for (final value in values) {
    counts.update(value, (count) => count + 1, ifAbsent: () => 1);
  }
  return counts.entries
      .where((entry) => entry.value > 1)
      .map((entry) => entry.key)
      .toList()
    ..sort();
}

/// Retorna as entradas de [values] que contêm algum dos [terms] proibidos.
///
/// Função pura, reutilizável pela extensão de T7 (auditor de exclusões).
List<String> findExcludedTermViolations(
  Iterable<String> values,
  List<String> terms,
) {
  return <String>[
    for (final value in values)
      if (terms.any(value.contains)) value,
  ];
}

/// Retorna as [routes] que NÃO resolvem na configuração real de [router].
///
/// Função pura sobre o `GoRouter` recebido, reutilizável pela extensão de T7
/// (validação de rota quebrada).
List<String> findUnresolvableRoutes(GoRouter router, Iterable<String> routes) {
  return <String>[
    for (final route in routes)
      if (router.configuration
          .findMatch(Uri.parse(route.startsWith('/') ? route : '/$route'))
          .isError)
        route,
  ];
}

/// Coleta recursivamente todas as folhas (itens sem filhos) do menu real.
List<MenuItemModel> _collectMenuLeaves() {
  final leaves = <MenuItemModel>[];
  void visit(MenuItemModel item) {
    if (item.children.isEmpty) {
      leaves.add(item);
      return;
    }
    for (final child in item.children) {
      visit(child);
    }
  }

  for (final section in getMenuSections()) {
    for (final item in section.items) {
      visit(item);
    }
  }
  return leaves;
}

/// IDs das seções do menu que representam componentes de consumidor final.
const Set<String> componentSectionIds = <String>{
  'foundation',
  'layout',
  'containers',
  'feedback',
  'overlay',
  'tile',
  'data-presentation',
  'form',
  'navigation',
  'especializados',
};

/// Diretórios de páginas que hospedam componentes públicos do catálogo.
///
/// `theme/`, `examples/` e `iconography/` ficam de fora: não são componentes
/// documentados no padrão de 5 abas.
const Set<String> componentPageDirs = <String>{
  'containers',
  'data_presentation',
  'feedback',
  'form',
  'foundation',
  'inputs',
  'layout',
  'lists',
  'navigation',
  'overlay',
  'specialized',
  'tile',
};

/// IDs canônicos das 5 abas obrigatórias de toda página de componente.
const List<String> canonicalTabIds = <String>[
  'overview',
  'variants',
  'code',
  'accessibility',
  'storybook',
];

/// Entradas de componente do menu que ainda usam a página plana legada
/// (`DocumentationPage`) e, portanto, NÃO expõem as 5 abas padronizadas.
///
/// Decisão de escopo aprovada em T5 §8: `app_bar`, `fixed_bottom_bar` e
/// `step_indicator` não são alvos do padrão de 5 abas. A asserção deste
/// arquivo garante que a lista não fique obsoleta (se alguma dessas páginas
/// for padronizada, o teste falha e exige a remoção do ID daqui).
const Set<String> nonStandardizedComponentIds = <String>{
  'app-bar',
  'fixed-bottom-bar',
  'step-indicator',
};

/// Coleta os IDs dos itens de componente (folhas) das seções de componente.
List<String> _collectComponentMenuIds() {
  final ids = <String>[];
  void visit(MenuItemModel item) {
    if (item.children.isEmpty) {
      ids.add(item.id);
      return;
    }
    for (final child in item.children) {
      visit(child);
    }
  }

  for (final section in getMenuSections()) {
    if (!componentSectionIds.contains(section.id)) {
      continue;
    }
    for (final item in section.items) {
      visit(item);
    }
  }
  return ids;
}

/// Lê o filesystem real (`lib/presentation/pages/`) e devolve os IDs de
/// componente derivados do nome dos arquivos `*_page.dart` (snake_case → kebab).
///
/// Páginas utilitárias/internas (termos excluídos) são ignoradas; diretórios
/// não-componentes (`theme/`, `examples/`, `iconography/`) também.
Set<String> scanComponentPageIds() {
  final base = Directory('lib/presentation/pages');
  if (!base.existsSync()) {
    throw StateError(
      'Diretório de páginas não encontrado a partir de ${Directory.current.path}.',
    );
  }

  const suffix = '_page.dart';
  final ids = <String>{};
  for (final entity in base.listSync(recursive: true)) {
    if (entity is! File) {
      continue;
    }
    final fileName = entity.uri.pathSegments.last;
    if (!fileName.endsWith(suffix)) {
      continue;
    }
    final parts = entity.path.replaceAll('\\', '/').split('/');
    final pagesIndex = parts.indexOf('pages');
    if (pagesIndex < 0 || pagesIndex + 1 >= parts.length) {
      continue;
    }
    if (!componentPageDirs.contains(parts[pagesIndex + 1])) {
      continue;
    }
    // Ignora páginas internas/legado (ex.: focused_outline, portal, tappable).
    if (excludedCatalogTerms.any(fileName.contains)) {
      continue;
    }
    final slug = fileName.substring(0, fileName.length - suffix.length);
    ids.add(slug.replaceAll('_', '-'));
  }
  return ids;
}

void main() {
  void setDesktopViewport(WidgetTester tester) {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  Future<GoRouter> pumpApp(WidgetTester tester) async {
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
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    return router;
  }

  group('T6 — Integridade do menu inicial e das rotas do catálogo', () {
    testWidgets(
      'T6-CT-001 — menu_ids_and_routes_unique_and_resolve_in_router',
      (tester) async {
        setDesktopViewport(tester);
        final router = await pumpApp(tester);

        final leaves = _collectMenuLeaves();
        expect(leaves, isNotEmpty);

        final ids = leaves.map((item) => item.id).toList();
        final routes = leaves
            .map((item) => RouteMapping.getPath(item.id))
            .toList();

        expect(
          routes.every((route) => route != null),
          isTrue,
          reason: 'Todo item do menu deve possuir rota em RouteMapping.',
        );
        final resolvedRoutes = routes.cast<String>();

        // Unicidade de IDs e de rotas.
        expect(
          findDuplicateValues(ids),
          isEmpty,
          reason: 'IDs de menu duplicados.',
        );
        expect(
          findDuplicateValues(resolvedRoutes),
          isEmpty,
          reason: 'Rotas de menu duplicadas.',
        );

        // Nenhum termo proibido em IDs ou rotas.
        expect(
          findExcludedTermViolations(<String>[
            ...ids,
            ...resolvedRoutes,
          ], excludedCatalogTerms),
          isEmpty,
          reason: 'Menu contém item interno/legado/utilitário proibido.',
        );

        // Cada rota resolve no GoRouter real sem exceção.
        for (final route in resolvedRoutes) {
          router.go('/$route');
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 300));
          expect(
            tester.takeException(),
            isNull,
            reason: 'Rota "/$route" não resolveu no GoRouter.',
          );
        }
      },
    );

    testWidgets(
      'T6-CT-002 — router_rejects_broken_route_and_auditor_blocks_excluded',
      (tester) async {
        setDesktopViewport(tester);
        final router = await pumpApp(tester);

        // Rota inexistente não deve renderizar página de componente.
        router.go('/categoria/rota-inexistente-qa');
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        expect(
          find.byType(ComponentDocTabsScaffold),
          findsNothing,
          reason:
              'Rota inexistente não pode renderizar ComponentDocTabsScaffold.',
        );

        // Auditor rejeita termos proibidos.
        final violations = findExcludedTermViolations(const <String>[
          '/_internal/foo',
          '/utils/portal',
        ], excludedCatalogTerms);
        expect(violations, hasLength(2));
        expect(
          violations,
          containsAll(<String>['/_internal/foo', '/utils/portal']),
        );

        // Prova de sensibilidade: rota inexistente é detectada como quebrada.
        expect(
          findUnresolvableRoutes(router, const <String>[
            '/categoria/rota-inexistente-qa',
          ]),
          hasLength(1),
        );
      },
    );
  });

  group('T7 — Integridade ponta-a-ponta do catálogo (menu + router + filesystem + 5 abas)', () {
    testWidgets(
      'T7-CT-001 — catalog_integrity_end_to_end_real_menu_router_filesystem',
      (tester) async {
        setDesktopViewport(tester);
        final router = await pumpApp(tester);

        final componentIds = _collectComponentMenuIds();
        expect(componentIds, isNotEmpty);

        // 1. Unicidade de IDs e de rotas das entradas de componente.
        expect(
          findDuplicateValues(componentIds),
          isEmpty,
          reason: 'IDs de componente duplicados no menu.',
        );

        final routes = <String>[];
        for (final id in componentIds) {
          final path = RouteMapping.getPath(id);
          expect(
            path,
            isNotNull,
            reason: 'Componente "$id" sem rota em RouteMapping.',
          );
          routes.add(path!);
        }
        expect(
          findDuplicateValues(routes),
          isEmpty,
          reason: 'Rotas de componente duplicadas.',
        );
        expect(
          findExcludedTermViolations(<String>[
            ...componentIds,
            ...routes,
          ], excludedCatalogTerms),
          isEmpty,
          reason: 'Componente contém item interno/legado/utilitário proibido.',
        );

        // 2. Cruzamento com o filesystem real: zero páginas órfãs e zero
        // componentes sem página.
        final filesystemIds = scanComponentPageIds();
        final orphanIds =
            filesystemIds.difference(componentIds.toSet()).toList()..sort();
        expect(
          orphanIds,
          isEmpty,
          reason: 'Páginas órfãs (sem entrada no menu): $orphanIds',
        );
        final missingIds =
            componentIds.toSet().difference(filesystemIds).toList()..sort();
        expect(
          missingIds,
          isEmpty,
          reason: 'Componentes sem página no filesystem: $missingIds',
        );

        // 3. Navega no GoRouter real em cada componente e valida as 5 abas.
        //    As entradas legadas (T5 §8) abrem a página plana e não expõem
        //    `ComponentDocTabsScaffold`; as demais exigem as 5 abas padrão.
        expect(
          componentIds.toSet(),
          containsAll(nonStandardizedComponentIds),
          reason: 'IDs legados ausentes do menu de componentes.',
        );

        for (final route in routes) {
          final id = RouteMapping.getId('/$route');
          final isStandardized = !nonStandardizedComponentIds.contains(id);

          router.go('/$route');
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 300));

          expect(
            tester.takeException(),
            isNull,
            reason: 'Rota "/$route" lançou exceção.',
          );

          final scaffoldFinder = find.byType(ComponentDocTabsScaffold);
          if (!isStandardized) {
            expect(
              scaffoldFinder,
              findsNothing,
              reason:
                  'Rota "/$route" foi padronizada: remova "$id" de '
                  'nonStandardizedComponentIds.',
            );
            continue;
          }

          expect(
            scaffoldFinder,
            findsOneWidget,
            reason: 'Rota "/$route" não abriu ComponentDocTabsScaffold.',
          );
          final scaffold = tester.widget<ComponentDocTabsScaffold>(
            scaffoldFinder,
          );
          expect(
            scaffold.tabs.map((tab) => tab.id).toList(),
            equals(canonicalTabIds),
            reason: 'Rota "/$route" não expõe as 5 abas padrão.',
          );
        }

        // Desmonta a árvore para cancelar timers/animações residuais
        // (ex.: autoplay de carrossel) antes do fim do teste.
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(milliseconds: 300));
      },
    );

    testWidgets(
      'T7-CT-002 — integrity_validator_fails_on_duplicate_or_broken_route',
      (tester) async {
        // Prova de sensibilidade: duplicata de rota é detectada.
        final duplicatas = findDuplicateValues(const <String>[
          '/layout/divider',
          '/layout/divider',
        ]);
        expect(duplicatas, hasLength(1));
        expect(duplicatas, equals(const <String>['/layout/divider']));

        // Controle positivo: rotas distintas não são marcadas como duplicata.
        expect(
          findDuplicateValues(const <String>[
            '/layout/divider',
            '/layout/resizable',
          ]),
          isEmpty,
        );

        final router = createAppRouter(
          themeModeBuilder: () => ThemeMode.light,
          onThemeModeChanged: () {},
        );
        addTearDown(router.dispose);

        // Prova de sensibilidade: rota inexistente é detectada como quebrada.
        final quebradas = findUnresolvableRoutes(router, const <String>[
          '/layout/nao-existe',
        ]);
        expect(quebradas, hasLength(1));
        expect(quebradas, equals(const <String>['/layout/nao-existe']));

        // Controle positivo: rota real resolve sem ser marcada como quebrada.
        expect(
          findUnresolvableRoutes(router, <String>['/${AppRoutes.divider}']),
          isEmpty,
        );
      },
    );
  });
}
