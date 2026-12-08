import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/app_router.dart';
import 'package:trama_ui_example/data/models/menu_model.dart';
import 'package:trama_ui_example/presentation/pages/data_presentation/accordion_page.dart';
import 'package:trama_ui_example/presentation/pages/data_presentation/avatar_page.dart';
import 'package:trama_ui_example/presentation/pages/data_presentation/badge_page.dart';
import 'package:trama_ui_example/presentation/pages/data_presentation/calendar_page.dart';
import 'package:trama_ui_example/presentation/pages/data_presentation/item_group_page.dart';
import 'package:trama_ui_example/presentation/pages/data_presentation/item_page.dart';
import 'package:trama_ui_example/presentation/pages/data_presentation/line_calendar_page.dart';
import 'package:trama_ui_example/presentation/widgets/component_doc_tabs_scaffold.dart';
import 'package:trama_ui_example/theme/storybook_theme_config.dart';

/// Estados de construção das páginas documentais da Onda 2 (data_presentation).
typedef _Wave2Page = ({String name, Widget Function(String? initialTabId) build});

const List<String> _expectedTabIds = <String>[
  'overview',
  'variants',
  'code',
  'accessibility',
  'storybook',
];

List<_Wave2Page> _buildWave2Pages() {
  return <_Wave2Page>[
    (name: 'AccordionPage', build: (id) => AccordionPage(initialTabId: id)),
    (name: 'AvatarPage', build: (id) => AvatarPage(initialTabId: id)),
    (name: 'BadgePage', build: (id) => BadgePage(initialTabId: id)),
    (name: 'CalendarPage', build: (id) => CalendarPage(initialTabId: id)),
    (name: 'ItemPage', build: (id) => ItemPage(initialTabId: id)),
    (name: 'ItemGroupPage', build: (id) => ItemGroupPage(initialTabId: id)),
    (
      name: 'LineCalendarPage',
      build: (id) => LineCalendarPage(initialTabId: id),
    ),
  ];
}

Widget _wrap(Widget page) {
  return MaterialApp(
    theme: TrStorybookThemeConfig.applyTo(TrTheme.light()),
    darkTheme: TrStorybookThemeConfig.applyTo(TrTheme.dark()),
    home: page,
  );
}

/// Avança frames até a UI parar de agendar novos frames ou até um teto seguro.
///
/// Evita travar em animações contínuas (ex.: shimmer de `TrProgress`) que
/// fariam `pumpAndSettle` estourar o timeout.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 30; i++) {
    await tester.pump(const Duration(milliseconds: 40));
    if (!tester.binding.hasScheduledFrame) {
      return;
    }
  }
}

Finder _tabLabel(String label) {
  return find.descendant(of: find.byType(TabBar), matching: find.text(label));
}

/// Extrai o último segmento (slug) de cada entrada e retorna os slugs que
/// aparecem mais de uma vez, de forma ordenada e determinística.
List<String> _duplicateSlugs(Iterable<String> entries) {
  final counts = <String, int>{};
  for (final raw in entries) {
    final segments = raw.split('/').where((s) => s.isNotEmpty).toList();
    if (segments.isEmpty) {
      continue;
    }
    final slug = segments.last;
    counts.update(slug, (value) => value + 1, ifAbsent: () => 1);
  }
  final duplicates =
      counts.entries
          .where((entry) => entry.value > 1)
          .map((entry) => entry.key)
          .toList()
        ..sort();
  return duplicates;
}

void main() {
  group('T2-CT-001 — Onda 2 renderiza as 5 abas e o Storybook com Scaffold', () {
    testWidgets(
      'wave2_data_presentation_5_tabs_and_storybook_scaffold',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final pages = _buildWave2Pages();
        expect(pages, hasLength(7));

        for (final page in pages) {
          await tester.pumpWidget(_wrap(page.build(null)));
          await _settle(tester);

          expect(
            tester.takeException(),
            isNull,
            reason: '${page.name} lançou exceção ao montar',
          );

          final scaffold = tester.widget<ComponentDocTabsScaffold>(
            find.byType(ComponentDocTabsScaffold),
          );
          expect(
            scaffold.tabs.map((tab) => tab.id).toList(),
            equals(_expectedTabIds),
            reason: 'IDs das abas de ${page.name} divergem do padrão',
          );

          // Abre a aba Storybook e valida o Scaffold interno + ausência de erro.
          await tester.tap(_tabLabel('Storybook'));
          await _settle(tester);

          expect(
            tester.takeException(),
            isNull,
            reason: '${page.name} lançou exceção ao abrir a aba Storybook',
          );
          expect(
            find.byType(Scaffold),
            findsWidgets,
            reason: '${page.name} não exibiu Scaffold na aba Storybook',
          );
        }
      },
    );
  });

  group('T2-CT-002 — registro canônico único de `card`', () {
    test('wave2_card_has_single_canonical_entry', () {
      final sections = getMenuSections();
      final realIds = <String>[
        for (final section in sections)
          for (final item in section.items) item.id,
      ];

      // 1) Lista real: exatamente 1 entrada `card`.
      final cardEntries = realIds.where((id) => id == 'card').toList();
      expect(
        cardEntries,
        hasLength(1),
        reason: 'Esperado exatamente 1 registro canônico de `card`.',
      );
      expect(
        RouteMapping.getPath(cardEntries.single),
        equals(AppRoutes.card),
        reason: '`card` deve apontar para a rota canônica containers/card.',
      );
      expect(AppRoutes.card, equals('components/containers/card'));

      // Negative companion (self): a lista real não possui duplicata de `card`.
      expect(_duplicateSlugs(realIds), isNot(contains('card')));

      // 2) Detector sensível a duplicata na fixture.
      const fixture = <String>[
        '/containers/card',
        '/data-presentation/card',
      ];
      expect(_duplicateSlugs(fixture), equals(<String>['card']));
      expect(_duplicateSlugs(fixture), hasLength(1));
    });
  });
}
