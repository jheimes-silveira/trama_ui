// ignore_for_file: deprecated_member_use_from_same_package

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../helpers/test_app.dart';

void main() {
  group(
    'CT-015 — Continuidade funcional dos 12 componentes legados preservados na transição',
    () {
      testWidgets(
        '6 legados com colisão (_legacy/TrLegacy*) compilam, renderizam e disparam callbacks',
        (tester) async {
          var buttonTapped = false;
          var cardTapped = false;
          var navIndex = 0;
          var page = 1;
          final textController = TextEditingController();
          addTearDown(textController.dispose);

          await tester.pumpWidget(
            buildTestApp(
              wrapInScaffold: false,
              child: TrLegacyScaffold(
                appBar: const TrAppBar(title: Text('Legado')),
                body: SingleChildScrollView(
                  child: Column(
                    children: [
                      TrLegacyButton(
                        label: 'Botão Legado',
                        onPressed: () => buttonTapped = true,
                      ),
                      TrLegacyCard(
                        onTap: () => cardTapped = true,
                        child: const Text('Card Legado'),
                      ),
                      TrLegacyTextField(
                        controller: textController,
                      ),
                      TrLegacyPagination(
                        state: CSPaginationState(
                          page: page,
                          pageSize: 10,
                          totalCount: 50,
                        ),
                        onPageChanged: (next) => page = next,
                      ),
                    ],
                  ),
                ),
                bottomNavigationBar: TrLegacyBottomNavigationBar(
                  currentIndex: navIndex,
                  onTap: (index) => navIndex = index,
                  items: [
                    TrLegacyBottomNavigationBarItem(
                      icon: TrIcon(TrIcons.home),
                      label: 'Início',
                    ),
                    TrLegacyBottomNavigationBarItem(
                      icon: TrIcon(TrIcons.search),
                      label: 'Buscar',
                    ),
                  ],
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.byType(TrLegacyScaffold), findsOneWidget);
          expect(find.byType(TrLegacyButton), findsOneWidget);
          expect(find.byType(TrLegacyCard), findsOneWidget);
          expect(find.byType(TrLegacyTextField), findsOneWidget);
          expect(find.byType(TrLegacyPagination), findsOneWidget);
          expect(find.byType(TrLegacyBottomNavigationBar), findsOneWidget);

          await tester.tap(find.text('Botão Legado'));
          await tester.pump();
          expect(buttonTapped, isTrue);

          await tester.tap(find.text('Card Legado'));
          await tester.pump();
          expect(cardTapped, isTrue);

          await tester.enterText(find.byType(TrLegacyTextField), 'ok');
          expect(textController.text, equals('ok'));

          await tester.tap(find.text('Buscar'));
          await tester.pump();
          expect(navIndex, equals(1));
        },
      );

      testWidgets(
        '6 legados sem colisão (TrChosen, TrSelectionGroup, TrTopSnackbar, TrSideMenu, TrExpandableSideMenu, TrAppBar) renderizam e operam sem regressão',
        (tester) async {
          String? chosenValue = 'A';
          String? groupValue = 'opt1';
          final sideController = SideMenuController();
          addTearDown(sideController.dispose);

          await tester.pumpWidget(
            buildTestApp(
              wrapInScaffold: false,
              child: Scaffold(
                appBar: const TrAppBar(title: Text('AppBar Legado')),
                body: SingleChildScrollView(
                  child: Column(
                    children: [
                      TrChosen<String>(
                        value: chosenValue,
                        options: const [
                          TrChosenOption(value: 'A', label: 'Opção A'),
                          TrChosenOption(value: 'B', label: 'Opção B'),
                        ],
                        onChanged: (v) => chosenValue = v,
                      ),
                      TrSelectionGroup<String>(
                        selectedValue: groupValue,
                        items: [
                          TrSelectionItem(value: 'opt1', label: 'Um'),
                          TrSelectionItem(value: 'opt2', label: 'Dois'),
                        ],
                        onChanged: (v) => groupValue = v,
                      ),
                      SizedBox(
                        height: 160,
                        child: TrSideMenu(
                          controller: sideController,
                          items: [
                            SideMenuItem(
                              title: 'Início',
                              onTap: (_, _) {},
                            ),
                            SideMenuItem(
                              title: 'Ajustes',
                              onTap: (_, _) {},
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 160,
                        child: TrExpandableSideMenu(
                          selectedId: 'home',
                          sections: [
                            TrMenuSection(
                              id: 'sec',
                              title: 'Seção',
                              items: [
                                TrMenuItem(
                                  id: 'home',
                                  title: 'Home',
                                  icon: TrIcons.home,
                                ),
                              ],
                            ),
                          ],
                          onItemSelected: (_) {},
                        ),
                      ),
                      Builder(
                        builder: (context) => TrButton(
                          label: 'Disparar Snackbar',
                          onPressed: () {
                            TrTopSnackbar.showInfo(
                              context,
                              'Aviso legado',
                              displayDuration: const Duration(milliseconds: 50),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.byType(TrAppBar), findsOneWidget);
          expect(find.byType(TrChosen<String>), findsOneWidget);
          expect(find.byType(TrSelectionGroup<String>), findsOneWidget);
          expect(find.byType(TrSideMenu), findsOneWidget);
          expect(find.byType(TrExpandableSideMenu), findsOneWidget);

          await tester.tap(find.text('Dois'));
          await tester.pump();
          expect(groupValue, equals('opt2'));

          await tester.tap(find.text('Disparar Snackbar'));
          await tester.pump(const Duration(milliseconds: 100));
          await tester.pump(const Duration(seconds: 2));
          expect(tester.takeException(), isNull);
        },
      );
    },
  );
}
