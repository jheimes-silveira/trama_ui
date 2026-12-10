import 'dart:ui' show SemanticsAction, Tristate;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  group('CT-029 — Comportamento interativo e tematização dos componentes Foundation', () {
    testWidgets(
      'TrFocusedOutline pinta borda derivada do TrTheme apenas quando focused == true e atualiza light -> dark',
      (tester) async {
        Future<void> pumpOutline({
          required bool focused,
          required ThemeMode themeMode,
          ThemeData? customTheme,
        }) async {
          await tester.pumpWidget(
            buildTestApp(
              theme: customTheme ?? TrTheme.light(),
              darkTheme: TrTheme.dark(),
              themeMode: themeMode,
              child: Center(
                child: TrFocusedOutline(
                  focused: focused,
                  child: const SizedBox(width: 120, height: 48),
                ),
              ),
            ),
          );
        }

        // focused: false -> sem contorno de foco pintado.
        await pumpOutline(focused: false, themeMode: ThemeMode.light);
        expect(
          find.descendant(
            of: find.byType(TrFocusedOutline),
            matching: find.byType(DecoratedBox),
          ),
          findsNothing,
        );

        // focused: true sob TrTheme.light() -> cor derivada de TrColors.light().primary.
        await pumpOutline(focused: true, themeMode: ThemeMode.light);
        final lightDecorated = tester.widget<DecoratedBox>(
          find.descendant(
            of: find.byType(TrFocusedOutline),
            matching: find.byType(DecoratedBox),
          ),
        );
        final lightDecoration = lightDecorated.decoration as BoxDecoration;
        final lightBorder = lightDecoration.border! as Border;
        expect(lightBorder.top.color, equals(TrColors.light().primary));
        expect(
          find.byType(TrFocusedOutline),
          paints..drrect(color: TrColors.light().primary),
        );

        // Alterna light -> dark -> cor do contorno atualiza para TrColors.dark().primary.
        await pumpOutline(focused: true, themeMode: ThemeMode.dark);
        await tester.pumpAndSettle();
        final darkDecorated = tester.widget<DecoratedBox>(
          find.descendant(
            of: find.byType(TrFocusedOutline),
            matching: find.byType(DecoratedBox),
          ),
        );
        final darkDecoration = darkDecorated.decoration as BoxDecoration;
        final darkBorder = darkDecoration.border! as Border;
        expect(darkBorder.top.color, equals(TrColors.dark().primary));
        expect(darkBorder.top.color, isNot(equals(lightBorder.top.color)));

        // Tokens customizados e override via TrFocusedOutlineStyle.copyWith.
        final customTheme = buildCustomTrTheme(
          primary: const Color(0xFF0EA5E9),
          radiusMd: 20,
        );
        final trTheme = customTheme.extension<TrTheme>()!;
        final inherited = TrFocusedOutlineStyle.inherit(trTheme);
        expect(inherited.color, equals(const Color(0xFF0EA5E9)));
        expect(inherited.borderRadius, equals(trTheme.borderRadius.sm));

        final overridden = inherited.copyWith(color: const Color(0xFF10B981));
        expect(overridden.color, equals(const Color(0xFF10B981)));
        expect(overridden.width, equals(inherited.width));
      },
    );

    testWidgets(
      'TrPortal exibe conteúdo ancorado ao target após show() e remove após hide()',
      (tester) async {
        final controller = TrPortalController();
        addTearDown(controller.dispose);
        const targetKey = Key('portal-target');
        const portalBoxKey = Key('portal-content-box');

        await tester.pumpWidget(
          buildTestApp(
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 48, top: 96),
                child: TrPortal(
                  controller: controller,
                  targetAnchor: Alignment.bottomLeft,
                  followerAnchor: Alignment.topLeft,
                  portalBuilder: (context, ctrl) {
                    return Container(
                      key: portalBoxKey,
                      width: 180,
                      height: 44,
                      color: TrTheme.of(context).colors.surface,
                      child: const Text('Conteúdo do Portal'),
                    );
                  },
                  child: const SizedBox(
                    key: targetKey,
                    width: 120,
                    height: 40,
                    child: Text('Âncora'),
                  ),
                ),
              ),
            ),
          ),
        );

        expect(find.text('Conteúdo do Portal'), findsNothing);
        expect(controller.isShowing, isFalse);

        controller.show();
        await tester.pump();

        expect(controller.isShowing, isTrue);
        expect(find.text('Conteúdo do Portal'), findsOneWidget);

        final targetRect = tester.getRect(find.byKey(targetKey));
        final portalRect = tester.getRect(find.byKey(portalBoxKey));
        expect(portalRect.left, closeTo(targetRect.left, 0.5));
        expect(portalRect.top, closeTo(targetRect.bottom, 0.5));

        controller.hide();
        await tester.pump();

        expect(controller.isShowing, isFalse);
        expect(find.text('Conteúdo do Portal'), findsNothing);
      },
    );

    testWidgets(
      'TrPortal realiza flip vertical quando ancoragem inferior excede viewport',
      (tester) async {
        final controller = TrPortalController();
        addTearDown(controller.dispose);
        const targetKey = Key('bottom-portal-target');
        const portalBoxKey = Key('flipped-portal-box');

        await tester.pumpWidget(
          buildTestApp(
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 24, bottom: 16),
                child: TrPortal(
                  controller: controller,
                  overflow: TrPortalOverflowStrategy.flipThenShift,
                  portalBuilder: (context, ctrl) {
                    return const SizedBox(
                      key: portalBoxKey,
                      width: 160,
                      height: 100,
                      child: Text('Menu Flipped'),
                    );
                  },
                  child: const SizedBox(
                    key: targetKey,
                    width: 100,
                    height: 40,
                    child: Text('Trigger Bottom'),
                  ),
                ),
              ),
            ),
          ),
        );

        controller.show();
        await tester.pumpAndSettle();

        final targetRect = tester.getRect(find.byKey(targetKey));
        final portalRect = tester.getRect(find.byKey(portalBoxKey));
        expect(portalRect.bottom, lessThanOrEqualTo(targetRect.top + 0.5));
      },
    );

    testWidgets(
      'TrTappable dispara onPress por tap e Enter incrementando para 2 e expõe Semantics(button: true, enabled: true)',
      (tester) async {
        final semanticsHandle = tester.ensureSemantics();

        try {
          var pressCount = 0;
          var longPressCount = 0;
          final focusNode = FocusNode();
          addTearDown(focusNode.dispose);

          await tester.pumpWidget(
            buildTestApp(
              child: Center(
                child: TrTappable(
                  focusNode: focusNode,
                  onPress: () => pressCount++,
                  onLongPress: () => longPressCount++,
                  child: const SizedBox(
                    width: 180,
                    height: 48,
                    child: Center(child: Text('Acionar Foundation')),
                  ),
                ),
              ),
            ),
          );

          await tester.tap(find.text('Acionar Foundation'));
          await tester.pump();
          expect(pressCount, equals(1));

          focusNode.requestFocus();
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          await tester.pump();
          expect(pressCount, equals(2));

          // Space também ativa TrTappable quando focado.
          await tester.sendKeyEvent(LogicalKeyboardKey.space);
          await tester.pump();
          expect(pressCount, equals(3));

          await tester.longPress(find.text('Acionar Foundation'));
          await tester.pump();
          expect(longPressCount, equals(1));

          final semanticsData = tester
              .getSemantics(find.byType(TrTappable))
              .getSemanticsData();
          expect(semanticsData.flagsCollection.isButton, isTrue);
          expect(
            semanticsData.flagsCollection.isEnabled,
            equals(Tristate.isTrue),
          );
          expect(semanticsData.hasAction(SemanticsAction.tap), isTrue);

          // Verifica TrTappableStyle.inherit derivando tokens do TrTheme.
          final lightStyle = TrTappableStyle.inherit(
            TrTheme.light().extension<TrTheme>()!,
          );
          final darkStyle = TrTappableStyle.inherit(
            TrTheme.dark().extension<TrTheme>()!,
          );
          expect(
            lightStyle.focusedOutlineStyle.color,
            equals(TrColors.light().primary),
          );
          expect(
            darkStyle.focusedOutlineStyle.color,
            equals(TrColors.dark().primary),
          );
          expect(
            lightStyle.cursor.resolve(const <WidgetState>{}),
            equals(SystemMouseCursors.click),
          );
          expect(
            lightStyle.cursor.resolve(const <WidgetState>{
              WidgetState.disabled,
            }),
            equals(SystemMouseCursors.basic),
          );
        } finally {
          semanticsHandle.dispose();
        }
      },
    );

    testWidgets(
      'TrCollapsible transita altura de 0.0 para 80.0 e respeita disableAnimations',
      (tester) async {
        await tester.pumpWidget(
          buildTestApp(
            child: const Align(
              alignment: Alignment.topLeft,
              child: TrCollapsible(
                value: 0.0,
                child: SizedBox(width: 200, height: 80),
              ),
            ),
          ),
        );

        expect(tester.getSize(find.byType(TrCollapsible)).height, equals(0.0));

        await tester.pumpWidget(
          buildTestApp(
            child: const Align(
              alignment: Alignment.topLeft,
              child: TrCollapsible(
                value: 1.0,
                child: SizedBox(width: 200, height: 80),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.getSize(find.byType(TrCollapsible)).height, equals(80.0));

        // Com disableAnimations: true, transita imediatamente em 1 pump sem animação pendente.
        await tester.pumpWidget(
          buildTestApp(
            disableAnimations: true,
            child: const Align(
              alignment: Alignment.topLeft,
              child: TrCollapsible(
                value: 0.0,
                child: SizedBox(width: 200, height: 80),
              ),
            ),
          ),
        );
        await tester.pump();
        expect(tester.getSize(find.byType(TrCollapsible)).height, equals(0.0));

        await tester.pumpWidget(
          buildTestApp(
            disableAnimations: true,
            child: const Align(
              alignment: Alignment.topLeft,
              child: TrCollapsible(
                value: 1.0,
                child: SizedBox(width: 200, height: 80),
              ),
            ),
          ),
        );
        await tester.pump();
        expect(tester.getSize(find.byType(TrCollapsible)).height, equals(80.0));

        // Verifica TrCollapsibleStyle.inherit(TrTheme) e copyWith.
        final defaultStyle = TrCollapsibleStyle.inherit(
          TrTheme.light().extension<TrTheme>()!,
        );
        expect(
          defaultStyle.duration,
          equals(const Duration(milliseconds: 200)),
        );
        final customStyle = defaultStyle.copyWith(
          duration: const Duration(milliseconds: 350),
          clipBehavior: Clip.antiAlias,
        );
        expect(customStyle.duration, equals(const Duration(milliseconds: 350)));
        expect(customStyle.clipBehavior, equals(Clip.antiAlias));
      },
    );
  });

  group('CT-030 — Resiliência de desmontagem em TrPortal e bloqueio de TrTappable desabilitado', () {
    testWidgets(
      'TrPortal tolera hide() quando já fechado e desmontagem abrupta enquanto aberto sem exceções',
      (tester) async {
        final controller = TrPortalController();
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          buildTestApp(
            child: Center(
              child: TrPortal(
                controller: controller,
                portalBuilder: (context, ctrl) =>
                    const Text('Conteúdo do Portal'),
                child: const Text('Alvo do Portal'),
              ),
            ),
          ),
        );

        // Chamar hide() repetidamente enquanto ainda fechado não lança exceção.
        controller.hide();
        controller.hide();
        await tester.pump();
        expect(tester.takeException(), isNull);
        expect(controller.isShowing, isFalse);
        expect(find.text('Conteúdo do Portal'), findsNothing);

        // Abrir e desmontar imediatamente toda a árvore enquanto aberto.
        controller.show();
        await tester.pump();
        expect(find.text('Conteúdo do Portal'), findsOneWidget);

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text('Conteúdo do Portal'), findsNothing);

        // Chamada extra após desmontagem também não lança exceção.
        controller.hide();
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'TrTappable desabilitado (onPress: null) bloqueia tap e Enter e reporta Semantics enabled == false sem SemanticsAction.tap',
      (tester) async {
        final semanticsHandle = tester.ensureSemantics();

        try {
          await tester.pumpWidget(
            buildTestApp(
              child: const Center(
                child: TrTappable(
                  onPress: null,
                  child: SizedBox(
                    width: 160,
                    height: 48,
                    child: Center(child: Text('Bloqueado')),
                  ),
                ),
              ),
            ),
          );

          await tester.tap(find.text('Bloqueado'));
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          await tester.pump();

          expect(tester.takeException(), isNull);

          final semanticsData = tester
              .getSemantics(find.byType(TrTappable))
              .getSemanticsData();
          expect(
            semanticsData.flagsCollection.isEnabled,
            equals(Tristate.isFalse),
          );
          expect(semanticsData.hasAction(SemanticsAction.tap), isFalse);

          // Também bloqueia callback real quando enabled == false explícito.
          var disabledCallbackCount = 0;
          await tester.pumpWidget(
            buildTestApp(
              child: Center(
                child: TrTappable(
                  enabled: false,
                  onPress: () => disabledCallbackCount++,
                  child: const SizedBox(
                    width: 160,
                    height: 48,
                    child: Center(child: Text('Bloqueado Explícito')),
                  ),
                ),
              ),
            ),
          );

          await tester.tap(find.text('Bloqueado Explícito'));
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.tab);
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          await tester.pump();

          expect(disabledCallbackCount, equals(0));
          final explicitSemantics = tester
              .getSemantics(find.byType(TrTappable))
              .getSemanticsData();
          expect(
            explicitSemantics.flagsCollection.isEnabled,
            equals(Tristate.isFalse),
          );
          expect(explicitSemantics.hasAction(SemanticsAction.tap), isFalse);
        } finally {
          semanticsHandle.dispose();
        }
      },
    );
  });
}
