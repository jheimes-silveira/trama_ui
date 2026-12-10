import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/introduction/principles_page.dart';
import 'package:trama_ui_example/presentation/widgets/do_and_dont_widgets.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpPage(WidgetTester tester) async {
    addTearDown(tester.view.reset);
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1280, 3600);

    await tester.pumpWidget(
      MaterialApp(theme: TrTheme.light(), home: const PrinciplesPage()),
    );
    await tester.pumpAndSettle();
  }

  group('PrinciplesPage', () {
    testWidgets(
      'CT-001: exatamente os 4 pilares contratuais, um de cada vez e na ordem especificada',
      (tester) async {
        await pumpPage(tester);

        const titles = <String>[
          'Acessibilidade',
          'Consistência',
          'Performance',
          'Composição',
        ];
        for (final title in titles) {
          expect(find.text(title), findsOneWidget);
        }

        final positions = titles
            .map((title) => tester.getTopLeft(find.text(title)))
            .toList();
        for (var i = 1; i < positions.length; i++) {
          expect(
            positions[i].dy,
            greaterThan(positions[i - 1].dy),
            reason:
                '${titles[i]} deve estar abaixo de ${titles[i - 1]} na página',
          );
        }

        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-002: exatamente 4 DoAndDontList, cada uma com ≥1 do_, ≥1 dont_ e example em todo item',
      (tester) async {
        await pumpPage(tester);

        expect(find.byType(DoAndDontList), findsNWidgets(4));

        final lists = tester
            .widgetList<DoAndDontList>(find.byType(DoAndDontList))
            .toList();
        expect(lists.length, 4);
        for (final list in lists) {
          expect(
            list.items.any((item) => item.type == DoAndDontType.do_),
            isTrue,
          );
          expect(
            list.items.any((item) => item.type == DoAndDontType.dont_),
            isTrue,
          );
          expect(list.items.every((item) => item.example != null), isTrue);
        }
      },
    );

    testWidgets(
      "CT-003: marcadores renderizados 'Do' e \"Don't\" presentes em quantidade mínima de 4 cada",
      (tester) async {
        await pumpPage(tester);

        expect(find.text('Do'), findsAtLeastNWidgets(4));
        expect(find.text("Don't"), findsAtLeastNWidgets(4));
      },
    );

    testWidgets(
      'CT-004: expandir o primeiro item recolhido do acordeão revela o example prático (Evite) da primeira lista',
      (tester) async {
        await pumpPage(tester);

        final firstList = find.byType(DoAndDontList).first;
        final firstListWidget = tester.widget<DoAndDontList>(firstList);
        final firstDont = firstListWidget.items.firstWhere(
          (item) => item.type == DoAndDontType.dont_,
        );
        final example = firstDont.example!;

        final dontHeader = find
            .descendant(of: firstList, matching: find.text("Don't"))
            .first;
        await tester.ensureVisible(dontHeader);
        await tester.pumpAndSettle();

        // SUT_IS_CORRECT_BECAUSE: TrCollapsible recolhe via Align(heightFactor: 0)
        // + ClipRect; o Text e o Align interno do TrAccordion mantêm a altura
        // intrínseca mesmo clipados, logo o sinal de visibilidade é a altura do
        // TrCollapsible ancestral do example, não a do texto.
        Finder collapsing() => find
            .ancestor(
              of: find.text('Exemplo prático (Evite)').first,
              matching: find.byType(TrCollapsible),
            )
            .first;

        final collapsedRect = tester.getRect(collapsing());
        expect(collapsedRect.height, 0);

        await tester.tap(dontHeader);
        await tester.pumpAndSettle();

        expect(find.text('Exemplo prático (Evite)'), findsWidgets);
        final expandedRect = tester.getRect(collapsing());
        expect(expandedRect.height, greaterThan(0));
        expect(
          find.descendant(
            of: firstList,
            matching: find.byType(example.runtimeType),
          ),
          findsAtLeastNWidgets(1),
        );
      },
    );

    testWidgets(
      "CT-005: rodapé terminal 'Fundamentos — Cores' navega para /cores no GoRouter real",
      (tester) async {
        addTearDown(tester.view.reset);
        tester.view.devicePixelRatio = 1.0;
        tester.view.physicalSize = const Size(1280, 3600);

        final router = GoRouter(
          initialLocation: '/principios',
          routes: [
            GoRoute(
              path: '/principios',
              builder: (_, _) => const PrinciplesPage(),
            ),
            GoRoute(
              path: '/cores',
              builder: (_, _) =>
                  const Scaffold(body: Text('SENTINELA_CORES_T5')),
            ),
          ],
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(
          MaterialApp.router(routerConfig: router, theme: TrTheme.light()),
        );
        await tester.pumpAndSettle();

        expect(find.text('SENTINELA_CORES_T5'), findsNothing);
        expect(router.routeInformationProvider.value.uri.path, '/principios');

        // NextStepCard (T1) prefixa o título com 'Próximo passo: ', logo o
        // casamento exato de find.text('Fundamentos — Cores') não se aplica.
        final footer = find.textContaining('Fundamentos — Cores');
        expect(footer, findsOneWidget);
        await tester.ensureVisible(footer);
        await tester.pumpAndSettle();

        await tester.tap(footer);
        await tester.pumpAndSettle();

        expect(find.text('SENTINELA_CORES_T5'), findsOneWidget);
        expect(router.routeInformationProvider.value.uri.path, '/cores');
      },
    );
  });
}
