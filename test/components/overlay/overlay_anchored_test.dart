import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  group('Anchored Overlays — Styles (inherit, copyWith, lerp)', () {
    test('TrPopoverStyle, TrPopoverMenuStyle, TrContextMenuStyle and '
        'TrTooltipStyle interpolate cleanly between light and dark themes', () {
      final lightTheme = TrTheme.light().extension<TrTheme>()!;
      final darkTheme = TrTheme.dark().extension<TrTheme>()!;

      final popLight = TrPopoverStyle.inherit(lightTheme);
      final popDark = TrPopoverStyle.inherit(darkTheme);
      final popMid = TrPopoverStyle.lerp(popLight, popDark, 0.5);
      expect(popMid.backgroundColor, isNot(equals(popLight.backgroundColor)));
      expect(popLight.copyWith(borderWidth: 2.0).borderWidth, equals(2.0));

      final menuLight = TrPopoverMenuStyle.inherit(lightTheme);
      final menuDark = TrPopoverMenuStyle.inherit(darkTheme);
      final menuMid = TrPopoverMenuStyle.lerp(menuLight, menuDark, 0.5);
      expect(
        menuMid.popoverStyle.backgroundColor,
        equals(popMid.backgroundColor),
      );
      expect(menuLight.copyWith(minWidth: 240).minWidth, equals(240));

      final ctxLight = TrContextMenuStyle.inherit(lightTheme);
      final ctxDark = TrContextMenuStyle.inherit(darkTheme);
      final ctxMid = TrContextMenuStyle.lerp(ctxLight, ctxDark, 0.5);
      expect(
        ctxMid.popoverStyle.backgroundColor,
        equals(popMid.backgroundColor),
      );
      expect(ctxLight.copyWith(maxWidth: 360).maxWidth, equals(360));

      final tipLight = TrTooltipStyle.inherit(lightTheme);
      final tipDark = TrTooltipStyle.inherit(darkTheme);
      final tipMid = TrTooltipStyle.lerp(tipLight, tipDark, 0.5);
      expect(tipMid.backgroundColor, isNot(equals(tipLight.backgroundColor)));
      expect(tipLight.copyWith(maxWidth: 180).maxWidth, equals(180));
    });
  });

  group('CT-039 — Abertura ancorada e seleção de itens nos 4 overlays', () {
    testWidgets(
      'TrPopover abre ancorado e atualiza cores ao alternar TrTheme light -> dark',
      (tester) async {
        final controller = TrPopoverController();
        addTearDown(controller.dispose);

        Widget buildSubject(ThemeMode mode) {
          return buildTestApp(
            themeMode: mode,
            child: Center(
              child: TrPopover(
                controller: controller,
                semanticsLabel: 'Popover de detalhes',
                popoverBuilder: (context, _) =>
                    const Text('Detalhes do Popover'),
                builder: (context, ctrl, _) =>
                    TrButton(label: 'Abrir Popover', onPressed: ctrl.toggle),
              ),
            ),
          );
        }

        await tester.pumpWidget(buildSubject(ThemeMode.light));
        expect(find.text('Detalhes do Popover'), findsNothing);

        await tester.tap(find.text('Abrir Popover'));
        await tester.pumpAndSettle();
        expect(find.text('Detalhes do Popover'), findsOneWidget);

        final lightDecorated = tester.widget<DecoratedBox>(
          find
              .ancestor(
                of: find.text('Detalhes do Popover'),
                matching: find.byType(DecoratedBox),
              )
              .first,
        );
        final lightColor = (lightDecorated.decoration as BoxDecoration).color;
        expect(
          lightColor,
          equals(TrTheme.light().extension<TrTheme>()!.colors.surface),
        );

        await tester.pumpWidget(buildSubject(ThemeMode.dark));
        await tester.pumpAndSettle();
        expect(find.text('Detalhes do Popover'), findsOneWidget);

        final darkDecorated = tester.widget<DecoratedBox>(
          find
              .ancestor(
                of: find.text('Detalhes do Popover'),
                matching: find.byType(DecoratedBox),
              )
              .first,
        );
        final darkColor = (darkDecorated.decoration as BoxDecoration).color;
        expect(
          darkColor,
          equals(TrTheme.dark().extension<TrTheme>()!.colors.surface),
        );
        expect(darkColor, isNot(equals(lightColor)));
      },
    );

    testWidgets(
      'TrPopoverMenu executa callback do item selecionado e fecha automaticamente',
      (tester) async {
        var editCount = 0;

        await tester.pumpWidget(
          buildTestApp(
            child: Center(
              child: TrPopoverMenu(
                menu: <Widget>[
                  TrItemGroup(
                    children: <Widget>[
                      TrItem(
                        title: const Text('Editar registro'),
                        onPress: () => editCount++,
                      ),
                    ],
                  ),
                ],
                builder: (context, controller, _) =>
                    TrButton(label: 'Abrir Menu', onPressed: controller.toggle),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Abrir Menu'));
        await tester.pumpAndSettle();
        expect(find.text('Editar registro'), findsOneWidget);

        await tester.tap(find.text('Editar registro'));
        await tester.pumpAndSettle();

        expect(editCount, equals(1));
        expect(find.text('Editar registro'), findsNothing);
      },
    );

    testWidgets(
      'TrContextMenu abre por long-press e por kSecondaryMouseButton, executa item e fecha',
      (tester) async {
        var copyCount = 0;

        await tester.pumpWidget(
          buildTestApp(
            child: Center(
              child: TrContextMenu(
                menu: <Widget>[
                  TrItemGroup(
                    children: <Widget>[
                      TrItem(
                        title: const Text('Copiar texto'),
                        onPress: () => copyCount++,
                      ),
                    ],
                  ),
                ],
                child: const SizedBox(
                  width: 200,
                  height: 80,
                  child: Center(child: Text('Área Contexto')),
                ),
              ),
            ),
          ),
        );

        // 1. Long-press
        await tester.longPress(find.text('Área Contexto'));
        await tester.pumpAndSettle();
        expect(find.text('Copiar texto'), findsOneWidget);

        await tester.tap(find.text('Copiar texto'));
        await tester.pumpAndSettle();
        expect(copyCount, equals(1));
        expect(find.text('Copiar texto'), findsNothing);

        // 2. Secondary mouse button
        final center = tester.getCenter(find.text('Área Contexto'));
        final gesture = await tester.createGesture(
          kind: PointerDeviceKind.mouse,
          buttons: kSecondaryMouseButton,
        );
        await gesture.down(center);
        await gesture.up();
        await tester.pumpAndSettle();

        expect(find.text('Copiar texto'), findsOneWidget);
      },
    );

    testWidgets(
      'TrTooltip exibe após hover de 600ms, oculta após saída e exibe via long-press',
      (tester) async {
        await tester.pumpWidget(
          buildTestApp(
            child: const Center(
              child: TrTooltip(
                hoverEnterDuration: Duration(milliseconds: 500),
                hoverExitDuration: Duration(milliseconds: 100),
                semanticsTooltip: 'Atalho Ctrl+K',
                tip: Text('Atalho Ctrl+K'),
                child: SizedBox(
                  width: 120,
                  height: 48,
                  child: Center(child: Text('Alvo Tooltip')),
                ),
              ),
            ),
          ),
        );

        final targetCenter = tester.getCenter(find.text('Alvo Tooltip'));
        final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
        await mouse.addPointer(location: Offset.zero);
        addTearDown(mouse.removePointer);

        await mouse.moveTo(targetCenter);
        await tester.pump();
        expect(find.text('Atalho Ctrl+K'), findsNothing);

        await tester.pump(const Duration(milliseconds: 600));
        expect(find.text('Atalho Ctrl+K'), findsOneWidget);

        await mouse.moveTo(const Offset(5, 5));
        await tester.pump(const Duration(milliseconds: 150));
        expect(find.text('Atalho Ctrl+K'), findsNothing);

        // Long-press
        await tester.longPress(find.text('Alvo Tooltip'));
        await tester.pumpAndSettle();
        expect(find.text('Atalho Ctrl+K'), findsOneWidget);
      },
    );
  });

  group(
    'CT-040 — Dismiss externo (clique fora/Escape) e descarte de timer',
    () {
      testWidgets(
        'Clique fora e Escape fecham TrPopover, TrPopoverMenu e TrContextMenu sem acionar itens',
        (tester) async {
          var actionCount = 0;

          // 1. TrPopover — tap outside
          final popoverController = TrPopoverController(initialShowing: true);
          addTearDown(popoverController.dispose);

          await tester.pumpWidget(
            buildTestApp(
              child: Center(
                child: TrPopover(
                  controller: popoverController,
                  popoverBuilder: (context, _) =>
                      const Text('Conteúdo Popover Externo'),
                  child: const Text('Gatilho Popover'),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(find.text('Conteúdo Popover Externo'), findsOneWidget);

          await tester.tapAt(const Offset(5, 5));
          await tester.pumpAndSettle();
          expect(find.text('Conteúdo Popover Externo'), findsNothing);

          // 2. TrPopoverMenu — Escape
          final menuController = TrPopoverController(initialShowing: true);
          addTearDown(menuController.dispose);

          await tester.pumpWidget(
            buildTestApp(
              child: Center(
                child: TrPopoverMenu(
                  controller: menuController,
                  menu: <Widget>[
                    TrItemGroup(
                      children: <Widget>[
                        TrItem(
                          title: const Text('Ação Menu'),
                          onPress: () => actionCount++,
                        ),
                      ],
                    ),
                  ],
                  child: const Text('Gatilho Menu'),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(find.text('Ação Menu'), findsOneWidget);

          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await tester.pumpAndSettle();
          expect(find.text('Ação Menu'), findsNothing);
          expect(actionCount, equals(0));

          // 3. TrContextMenu — secondary tap + tap outside
          await tester.pumpWidget(
            buildTestApp(
              child: Center(
                child: TrContextMenu(
                  menu: <Widget>[
                    TrItemGroup(
                      children: <Widget>[
                        TrItem(
                          title: const Text('Ação Contexto'),
                          onPress: () => actionCount++,
                        ),
                      ],
                    ),
                  ],
                  child: const SizedBox(
                    width: 180,
                    height: 80,
                    child: Center(child: Text('Alvo Contexto')),
                  ),
                ),
              ),
            ),
          );

          final center = tester.getCenter(find.text('Alvo Contexto'));
          final secondary = await tester.createGesture(
            kind: PointerDeviceKind.mouse,
            buttons: kSecondaryMouseButton,
          );
          await secondary.down(center);
          await secondary.up();
          await tester.pumpAndSettle();
          expect(find.text('Ação Contexto'), findsOneWidget);

          await tester.tapAt(const Offset(5, 5));
          await tester.pumpAndSettle();
          expect(find.text('Ação Contexto'), findsNothing);
          expect(actionCount, equals(0));
        },
      );

      testWidgets(
        'Desmontar TrTooltip durante hoverEnterDuration cancela timer sem Pending timers',
        (tester) async {
          await tester.pumpWidget(
            buildTestApp(
              child: const Center(
                child: TrTooltip(
                  hoverEnterDuration: Duration(milliseconds: 500),
                  tip: Text('Atalho Ctrl+K'),
                  child: SizedBox(
                    width: 120,
                    height: 48,
                    child: Center(child: Text('Alvo Descartável')),
                  ),
                ),
              ),
            ),
          );

          final targetCenter = tester.getCenter(find.text('Alvo Descartável'));
          final mouse = await tester.createGesture(
            kind: PointerDeviceKind.mouse,
          );
          await mouse.addPointer(location: Offset.zero);
          addTearDown(mouse.removePointer);

          await mouse.moveTo(targetCenter);
          await tester.pump(const Duration(milliseconds: 100));

          await tester.pumpWidget(const SizedBox.shrink());
          await tester.pump(const Duration(milliseconds: 1000));

          expect(find.text('Atalho Ctrl+K'), findsNothing);
          expect(tester.takeException(), isNull);
        },
      );
    },
  );
}
