import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../helpers/test_app.dart';

void main() {
  group('CT-009: Ciclo de vida interativo de primitivas Foundation e Overlays', () {
    testWidgets(
      'TrTappable dispara onPress e onLongPress exatamente 1 vez e TrCollapsible alterna altura entre 0 e natural',
      (tester) async {
        var pressCount = 0;
        var longPressCount = 0;
        var expanded = false;

        await tester.pumpWidget(
          buildTestApp(
            child: StatefulBuilder(
              builder: (context, setState) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    TrTappable(
                      onPress: () {
                        pressCount += 1;
                        setState(() => expanded = !expanded);
                      },
                      onLongPress: () => longPressCount += 1,
                      child: const Padding(
                        padding: EdgeInsets.all(12),
                        child: Text('Acionar primitiva'),
                      ),
                    ),
                    TrCollapsible(
                      value: expanded ? 1.0 : 0.0,
                      child: const SizedBox(
                        height: 48,
                        child: Center(child: Text('Conteúdo recolhível')),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );

        final collapsibleFinder = find.byType(TrCollapsible);
        expect(tester.getSize(collapsibleFinder).height, 0);

        await tester.tap(find.text('Acionar primitiva'));
        await tester.pumpAndSettle();

        expect(pressCount, 1);
        expect(tester.getSize(collapsibleFinder).height, 48);
        expect(find.text('Conteúdo recolhível'), findsOneWidget);

        await tester.longPress(find.text('Acionar primitiva'));
        await tester.pumpAndSettle();

        expect(longPressCount, 1);
        expect(pressCount, 1);

        await tester.tap(find.text('Acionar primitiva'));
        await tester.pumpAndSettle();

        expect(pressCount, 2);
        expect(tester.getSize(collapsibleFinder).height, 0);
      },
    );

    testWidgets(
      'TrDialog, TrSheet, TrPopover e TrToast abrem sob demanda e fecham de forma determinística',
      (tester) async {
        late BuildContext hostContext;
        final popoverController = TrPopoverController();
        addTearDown(popoverController.dispose);

        await tester.pumpWidget(
          buildTestApp(
            child: TrToaster(
              child: Builder(
                builder: (context) {
                  hostContext = context;
                  return Center(
                    child: TrPopover(
                      controller: popoverController,
                      popoverBuilder: (context, controller) {
                        return const Padding(
                          padding: EdgeInsets.all(12),
                          child: Text('Conteúdo do popover'),
                        );
                      },
                      child: const Text('Âncora popover'),
                    ),
                  );
                },
              ),
            ),
          ),
        );

        // 1. TrDialog: abre e fecha via Escape
        showTrDialog<void>(
          context: hostContext,
          builder: (context) => TrDialog(
            title: const Text('Confirmar ação'),
            body: const Text('Deseja continuar?'),
            actions: <Widget>[
              TrButton(
                label: 'Fechar',
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Confirmar ação'), findsOneWidget);

        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
        expect(find.text('Confirmar ação'), findsNothing);

        // 2. TrSheet: abre e fecha via clique no scrim
        showTrSheet<void>(
          context: hostContext,
          builder: (context) => const SizedBox(
            height: 200,
            child: Center(child: Text('Conteúdo do sheet')),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Conteúdo do sheet'), findsOneWidget);

        await tester.tapAt(const Offset(5, 5));
        await tester.pumpAndSettle();
        expect(find.text('Conteúdo do sheet'), findsNothing);

        // 3. TrPopover: abre e fecha via controller/Escape
        popoverController.show();
        await tester.pumpAndSettle();
        expect(find.text('Conteúdo do popover'), findsOneWidget);

        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
        expect(find.text('Conteúdo do popover'), findsNothing);

        // 4. TrToast: abre e fecha via dismiss()
        final toastEntry = showTrToast(
          context: hostContext,
          title: const Text('Alteração salva'),
          duration: const Duration(seconds: 4),
        );
        await tester.pumpAndSettle();
        expect(find.text('Alteração salva'), findsOneWidget);

        toastEntry.dismiss();
        await tester.pumpAndSettle();
        expect(find.text('Alteração salva'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  });

  group(
    'CT-010: Bloqueio de interação em primitivas desabilitadas, modais não-dismissíveis e descarte seguro',
    () {
      testWidgets(
        'TrTappable com onPress: null e onLongPress: null não dispara interações',
        (tester) async {
          final semanticsHandle = tester.ensureSemantics();
          try {
            final stateTransitions = <Set<WidgetState>>[];
            late Set<WidgetState> lastRenderedStates;

            await tester.pumpWidget(
              buildTestApp(
                child: Center(
                  child: TrTappable(
                    onPress: null,
                    onLongPress: null,
                    onHoverChange: (_) {},
                    onStateChange: (states) {
                      stateTransitions.add(Set<WidgetState>.from(states));
                    },
                    builder: (context, states, child) {
                      lastRenderedStates = Set<WidgetState>.from(states);
                      return child!;
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('Desabilitado'),
                    ),
                  ),
                ),
              ),
            );

            expect(lastRenderedStates, contains(WidgetState.disabled));
            expect(lastRenderedStates, isNot(contains(WidgetState.pressed)));

            final semanticsNode = tester.getSemantics(
              find.text('Desabilitado'),
            );
            expect(
              semanticsNode.getSemanticsData().hasAction(SemanticsAction.tap),
              isFalse,
            );

            await tester.tap(find.text('Desabilitado'));
            await tester.pump();
            await tester.longPress(find.text('Desabilitado'));
            await tester.pumpAndSettle();

            expect(lastRenderedStates, contains(WidgetState.disabled));
            expect(lastRenderedStates, isNot(contains(WidgetState.pressed)));
            expect(
              stateTransitions.any(
                (states) => states.contains(WidgetState.pressed),
              ),
              isFalse,
            );
            expect(tester.takeException(), isNull);
          } finally {
            semanticsHandle.dispose();
          }
        },
      );

      testWidgets(
        'TrDialog e TrSheet com barrierDismissible: false resistem a clique no scrim e tecla Escape',
        (tester) async {
          late BuildContext hostContext;

          await tester.pumpWidget(
            buildTestApp(
              child: Builder(
                builder: (context) {
                  hostContext = context;
                  return const SizedBox.shrink();
                },
              ),
            ),
          );

          // TrDialog não-dismissível
          showTrDialog<void>(
            context: hostContext,
            barrierDismissible: false,
            builder: (context) => TrDialog(
              title: const Text('Dialog bloqueado'),
              body: const Text('Ação obrigatória'),
              actions: <Widget>[
                TrButton(
                  label: 'Confirmar',
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          );
          await tester.pumpAndSettle();
          expect(find.text('Dialog bloqueado'), findsOneWidget);

          await tester.tapAt(const Offset(5, 5));
          await tester.pumpAndSettle();
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await tester.pumpAndSettle();
          expect(find.text('Dialog bloqueado'), findsOneWidget);

          // Fecha explicitamente via ação
          await tester.tap(find.text('Confirmar'));
          await tester.pumpAndSettle();
          expect(find.text('Dialog bloqueado'), findsNothing);

          // TrSheet não-dismissível
          showTrSheet<void>(
            context: hostContext,
            barrierDismissible: false,
            builder: (context) => SizedBox(
              height: 200,
              child: Center(
                child: TrButton(
                  label: 'Fechar sheet',
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(find.text('Fechar sheet'), findsOneWidget);

          await tester.tapAt(const Offset(5, 5));
          await tester.pumpAndSettle();
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await tester.pumpAndSettle();
          expect(find.text('Fechar sheet'), findsOneWidget);

          await tester.tap(find.text('Fechar sheet'));
          await tester.pumpAndSettle();
          expect(find.text('Fechar sheet'), findsNothing);
          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'Descarte abrupto da árvore com TrPopover e TrToast ativos não gera exceções nem timers pendentes',
        (tester) async {
          late BuildContext hostContext;
          final popoverController = TrPopoverController();
          addTearDown(popoverController.dispose);

          await tester.pumpWidget(
            buildTestApp(
              child: TrToaster(
                child: Builder(
                  builder: (context) {
                    hostContext = context;
                    return Center(
                      child: TrPopover(
                        controller: popoverController,
                        popoverBuilder: (context, controller) {
                          return const Padding(
                            padding: EdgeInsets.all(12),
                            child: Text('Popover ativo'),
                          );
                        },
                        child: const Text('Trigger'),
                      ),
                    );
                  },
                ),
              ),
            ),
          );

          popoverController.show();
          showTrToast(
            context: hostContext,
            title: const Text('Toast com timer ativo'),
            duration: const Duration(seconds: 4),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 50));

          expect(find.text('Popover ativo'), findsOneWidget);
          expect(find.text('Toast com timer ativo'), findsOneWidget);

          // Substitui imediatamente a árvore raiz por SizedBox.shrink()
          await tester.pumpWidget(const SizedBox.shrink());
          await tester.pump(const Duration(seconds: 5));
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.text('Popover ativo'), findsNothing);
          expect(find.text('Toast com timer ativo'), findsNothing);
        },
      );
    },
  );
}
