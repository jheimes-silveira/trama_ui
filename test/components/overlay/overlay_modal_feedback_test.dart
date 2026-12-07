import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  group(
    'CT-035 — Abertura, fechamento, empilhamento e interação simultânea em TrDialog, TrSheet (bottom/right), TrPersistentSheet, TrToast e legado TrTopSnackbar',
    () {
      testWidgets(
        'TrDialog abre com Semantics modal (scopesRoute/namesRoute), retém foco via Tab e fecha ao acionar Fechar',
        (tester) async {
          final semanticsHandle = tester.ensureSemantics();
          try {
            await tester.pumpWidget(
              buildTestApp(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      TrButton(
                        label: 'Botão Fundo',
                        onPressed: () {},
                      ),
                      Builder(
                        builder: (context) => TrButton(
                          label: 'Abrir Diálogo',
                          onPressed: () {
                            showTrDialog<void>(
                              context: context,
                              builder: (dialogContext) => TrDialog(
                                title: const Text('Confirmar Ação'),
                                body: const Text(
                                  'Deseja confirmar esta operação?',
                                ),
                                actions: <Widget>[
                                  TrButton(
                                    label: 'Cancelar',
                                    variant: TrButtonVariant.outline,
                                    onPressed: () =>
                                        Navigator.of(dialogContext).pop(),
                                  ),
                                  TrButton(
                                    label: 'Fechar',
                                    onPressed: () =>
                                        Navigator.of(dialogContext).pop(),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );

            await tester.tap(find.text('Abrir Diálogo'));
            await tester.pumpAndSettle();

            expect(find.byType(TrDialog), findsOneWidget);
            expect(find.text('Confirmar Ação'), findsOneWidget);

            final dialogSemantics = tester
                .getSemantics(find.byType(TrDialog))
                .getSemanticsData();
            expect(dialogSemantics.flagsCollection.scopesRoute, isTrue);
            expect(dialogSemantics.flagsCollection.namesRoute, isTrue);

            // Focus trap: múltiplas pressões de Tab mantêm o foco dentro do TrDialog.
            final dialogElement = tester.element(find.byType(TrDialog));
            for (var i = 0; i < 4; i++) {
              await tester.sendKeyEvent(LogicalKeyboardKey.tab);
              await tester.pump();
              final focusedNode = FocusManager.instance.primaryFocus;
              expect(focusedNode, isNotNull);
              final focusedContext = focusedNode!.context;
              expect(focusedContext, isNotNull);
              var isInsideDialog = false;
              focusedContext!.visitAncestorElements((ancestor) {
                if (identical(ancestor, dialogElement)) {
                  isInsideDialog = true;
                  return false;
                }
                return true;
              });
              expect(isInsideDialog, isTrue);
            }

            await tester.tap(find.text('Fechar'));
            await tester.pumpAndSettle();

            expect(find.text('Confirmar Ação'), findsNothing);
            expect(find.byType(TrDialog), findsNothing);
          } finally {
            semanticsHandle.dispose();
          }
        },
      );

      testWidgets(
        'TrSheet ancora corretamente em bottom e right e reflete superfície do TrTheme.dark()',
        (tester) async {
          Future<void> pumpSheetLauncher(ThemeMode themeMode) async {
            await tester.pumpWidget(
              buildTestApp(
                themeMode: themeMode,
                child: Builder(
                  builder: (context) => Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        TrButton(
                          label: 'Abrir Bottom',
                          onPressed: () {
                            showTrSheet<void>(
                              context: context,
                              side: TrSheetSide.bottom,
                              builder: (sheetContext) => Column(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  const Text('Sheet Bottom'),
                                  TrButton(
                                    label: 'Fechar Sheet',
                                    onPressed: () =>
                                        Navigator.of(sheetContext).pop(),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        TrButton(
                          label: 'Abrir Right',
                          onPressed: () {
                            showTrSheet<void>(
                              context: context,
                              side: TrSheetSide.right,
                              builder: (sheetContext) => Column(
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  const Text('Sheet Right'),
                                  TrButton(
                                    label: 'Fechar Sheet',
                                    onPressed: () =>
                                        Navigator.of(sheetContext).pop(),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }

          await pumpSheetLauncher(ThemeMode.light);
          final viewportSize = tester.view.physicalSize / tester.view.devicePixelRatio;

          await tester.tap(find.text('Abrir Bottom'));
          await tester.pumpAndSettle();

          expect(find.text('Sheet Bottom'), findsOneWidget);
          final bottomRect = tester.getRect(find.byType(TrSheet));
          expect(bottomRect.bottom, closeTo(viewportSize.height, 2.0));

          final lightSurface = tester.widget<DecoratedBox>(
            find.descendant(
              of: find.byType(TrSheet),
              matching: find.byType(DecoratedBox),
            ).first,
          );
          expect(
            (lightSurface.decoration as BoxDecoration).color,
            equals(TrColors.light().surface),
          );

          await tester.tap(find.text('Fechar Sheet'));
          await tester.pumpAndSettle();
          expect(find.text('Sheet Bottom'), findsNothing);

          // Alterna para TrTheme.dark() e abre pelo lado right.
          await pumpSheetLauncher(ThemeMode.dark);
          await tester.pumpAndSettle();

          await tester.tap(find.text('Abrir Right'));
          await tester.pumpAndSettle();

          expect(find.text('Sheet Right'), findsOneWidget);
          final rightRect = tester.getRect(find.byType(TrSheet));
          expect(rightRect.right, closeTo(viewportSize.width, 2.0));

          final darkSurface = tester.widget<DecoratedBox>(
            find.descendant(
              of: find.byType(TrSheet),
              matching: find.byType(DecoratedBox),
            ).first,
          );
          expect(
            (darkSurface.decoration as BoxDecoration).color,
            equals(TrColors.dark().surface),
          );

          await tester.tap(find.text('Fechar Sheet'));
          await tester.pumpAndSettle();
          expect(find.text('Sheet Right'), findsNothing);
        },
      );

      testWidgets(
        'TrPersistentSheet dentro de TrScaffold permite interação simultânea com Ação no Body e fecha via controller.close()',
        (tester) async {
          final controller = TrPersistentSheetController(initialOpen: true);
          addTearDown(controller.dispose);
          var bodyActionCount = 0;

          await tester.pumpWidget(
            buildTestApp(
              wrapInScaffold: false,
              child: StatefulBuilder(
                builder: (context, setState) {
                  return TrScaffold(
                    body: Center(
                      child: TrButton(
                        label: 'Ação no Body',
                        onPressed: () => setState(() => bodyActionCount++),
                      ),
                    ),
                    bottomSheet: TrPersistentSheet(
                      controller: controller,
                      builder: (sheetContext, ctrl) => Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          const Text('Painel Persistente Ativo'),
                          const SizedBox(height: 8),
                          TrButton(
                            label: 'Minimizar',
                            onPressed: ctrl.close,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          );

          expect(find.text('Painel Persistente Ativo'), findsOneWidget);
          expect(controller.isOpen, isTrue);

          await tester.tap(find.text('Ação no Body'));
          await tester.pump();
          expect(bodyActionCount, equals(1));
          expect(find.text('Painel Persistente Ativo'), findsOneWidget);

          controller.close();
          await tester.pumpAndSettle();

          expect(controller.isOpen, isFalse);
          expect(find.text('Painel Persistente Ativo'), findsNothing);
        },
      );

      testWidgets(
        'TrToast/TrToaster empilha múltiplos avisos simultaneamente com Semantics liveRegion e os remove após a duração',
        (tester) async {
          final semanticsHandle = tester.ensureSemantics();
          try {
            await tester.pumpWidget(
              buildTestApp(
                child: TrToaster(
                  child: Builder(
                    builder: (context) => Center(
                      child: TrButton(
                        label: 'Disparar Toasts',
                        onPressed: () {
                          showTrToast(
                            context: context,
                            title: const Text('Primeiro aviso'),
                            duration: const Duration(milliseconds: 2000),
                          );
                          showTrToast(
                            context: context,
                            title: const Text('Segundo aviso'),
                            variant: TrToastVariant.success,
                            duration: const Duration(milliseconds: 2000),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            );

            await tester.tap(find.text('Disparar Toasts'));
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 250));

            expect(find.text('Primeiro aviso'), findsOneWidget);
            expect(find.text('Segundo aviso'), findsOneWidget);

            final firstToastSemantics = tester
                .getSemantics(find.byType(TrToast).first)
                .getSemanticsData();
            expect(firstToastSemantics.flagsCollection.isLiveRegion, isTrue);

            await tester.pump(const Duration(milliseconds: 2500));
            await tester.pumpAndSettle();

            expect(find.text('Primeiro aviso'), findsNothing);
            expect(find.text('Segundo aviso'), findsNothing);
          } finally {
            semanticsHandle.dispose();
          }
        },
      );

      testWidgets(
        'TrTopSnackbar legado permanece operacional sem exceção',
        (tester) async {
          await tester.pumpWidget(
            buildTestApp(
              child: Builder(
                builder: (context) => Center(
                  child: TrButton(
                    label: 'Disparar Legado',
                    onPressed: () {
                      // ignore: deprecated_member_use
                      TrTopSnackbar.showInfo(
                        context,
                        'Aviso legado ativo',
                        displayDuration: const Duration(milliseconds: 1000),
                      );
                    },
                  ),
                ),
              ),
            ),
          );

          await tester.tap(find.text('Disparar Legado'));
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 300));

          expect(find.text('Aviso legado ativo'), findsOneWidget);
          expect(tester.takeException(), isNull);

          // Aguarda conclusão do timer interno do pacote top_snackbar_flutter.
          await tester.pump(const Duration(seconds: 2));
          await tester.pumpAndSettle();
        },
      );
    },
  );

  group(
    'CT-036 — Bloqueio de scrim (barrierDismissible: false) em TrDialog/TrSheet, limpeza de timer em TrToast desmontado e close idempotente em TrPersistentSheet',
    () {
      testWidgets(
        'TrDialog com barrierDismissible: false ignora toque no scrim em Offset(10, 10) e Escape, fechando apenas via Navigator.pop',
        (tester) async {
          late BuildContext capturedDialogContext;

          await tester.pumpWidget(
            buildTestApp(
              child: Builder(
                builder: (context) => Center(
                  child: TrButton(
                    label: 'Abrir Bloqueado',
                    onPressed: () {
                      showTrDialog<void>(
                        context: context,
                        barrierDismissible: false,
                        builder: (dialogContext) {
                          capturedDialogContext = dialogContext;
                          return const TrDialog(
                            title: Text('Diálogo Bloqueado'),
                            body: Text('Somente fechamento explícito.'),
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          );

          await tester.tap(find.text('Abrir Bloqueado'));
          await tester.pumpAndSettle();
          expect(find.text('Diálogo Bloqueado'), findsOneWidget);

          await tester.tapAt(const Offset(10, 10));
          await tester.pumpAndSettle();
          expect(find.text('Diálogo Bloqueado'), findsOneWidget);

          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await tester.pumpAndSettle();
          expect(find.text('Diálogo Bloqueado'), findsOneWidget);

          Navigator.of(capturedDialogContext).pop();
          await tester.pumpAndSettle();
          expect(find.text('Diálogo Bloqueado'), findsNothing);
        },
      );

      testWidgets(
        'TrSheet com barrierDismissible: false ignora toque no scrim em Offset(10, 10) e fecha apenas explicitamente',
        (tester) async {
          late BuildContext capturedSheetContext;

          await tester.pumpWidget(
            buildTestApp(
              child: Builder(
                builder: (context) => Center(
                  child: TrButton(
                    label: 'Abrir Sheet Bloqueado',
                    onPressed: () {
                      showTrSheet<void>(
                        context: context,
                        side: TrSheetSide.bottom,
                        barrierDismissible: false,
                        builder: (sheetContext) {
                          capturedSheetContext = sheetContext;
                          return const Text('Sheet Bloqueado');
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          );

          await tester.tap(find.text('Abrir Sheet Bloqueado'));
          await tester.pumpAndSettle();
          expect(find.text('Sheet Bloqueado'), findsOneWidget);

          await tester.tapAt(const Offset(10, 10));
          await tester.pumpAndSettle();
          expect(find.text('Sheet Bloqueado'), findsOneWidget);

          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await tester.pumpAndSettle();
          expect(find.text('Sheet Bloqueado'), findsOneWidget);

          Navigator.of(capturedSheetContext).pop();
          await tester.pumpAndSettle();
          expect(find.text('Sheet Bloqueado'), findsNothing);
        },
      );

      testWidgets(
        'TrPersistentSheet ignora chamadas subsequentes de controller.close() de forma idempotente sem lançar exceção',
        (tester) async {
          late TrPersistentSheetController controller;

          await tester.pumpWidget(
            buildTestApp(
              wrapInScaffold: false,
              child: TrScaffold(
                body: Builder(
                  builder: (context) => Center(
                    child: TrButton(
                      label: 'Abrir Persistente',
                      onPressed: () {
                        controller = showTrPersistentSheet(
                          context: context,
                          builder: (sheetContext, ctrl) =>
                              const Text('Conteúdo Persistente'),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          );

          await tester.tap(find.text('Abrir Persistente'));
          await tester.pumpAndSettle();
          expect(find.text('Conteúdo Persistente'), findsOneWidget);
          expect(controller.isOpen, isTrue);

          controller.close();
          await tester.pumpAndSettle();
          expect(find.text('Conteúdo Persistente'), findsNothing);
          expect(controller.isOpen, isFalse);

          // Segunda chamada de close() quando já fechado não pode lançar erro.
          controller.close();
          await tester.pump();
          expect(tester.takeException(), isNull);
          expect(controller.isOpen, isFalse);
        },
      );

      testWidgets(
        'TrToast cancela timers pendentes quando a árvore é desmontada antes do auto-dismiss sem gerar Pending timers',
        (tester) async {
          await tester.pumpWidget(
            buildTestApp(
              child: TrToaster(
                child: Builder(
                  builder: (context) => Center(
                    child: TrButton(
                      label: 'Disparar Longo',
                      onPressed: () {
                        showTrToast(
                          context: context,
                          title: const Text('Aviso Longo'),
                          duration: const Duration(milliseconds: 5000),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          );

          await tester.tap(find.text('Disparar Longo'));
          await tester.pump(const Duration(milliseconds: 100));
          expect(find.text('Aviso Longo'), findsOneWidget);

          await tester.pumpWidget(const SizedBox.shrink());
          await tester.pump(const Duration(milliseconds: 6000));
          expect(tester.takeException(), isNull);

          // Também valida fallback de Overlay raiz (sem TrToaster ancestral).
          await tester.pumpWidget(
            buildTestApp(
              child: Builder(
                builder: (context) => Center(
                  child: TrButton(
                    label: 'Disparar Overlay',
                    onPressed: () {
                      showTrToast(
                        context: context,
                        title: const Text('Overlay Longo'),
                        duration: const Duration(milliseconds: 5000),
                      );
                    },
                  ),
                ),
              ),
            ),
          );

          await tester.tap(find.text('Disparar Overlay'));
          await tester.pump(const Duration(milliseconds: 100));
          expect(find.text('Overlay Longo'), findsOneWidget);

          await tester.pumpWidget(const SizedBox.shrink());
          await tester.pump(const Duration(milliseconds: 6000));
          expect(tester.takeException(), isNull);
        },
      );
    },
  );

  group('Estilos, gestos e responsividade de Overlay Modal & Feedback', () {
    test(
      'TrDialogStyle, TrSheetStyle, TrPersistentSheetStyle e TrToastStyle herdam tokens do TrTheme e suportam copyWith/lerp',
      () {
        final customTheme = buildCustomTrTheme(
          primary: const Color(0xFF0EA5E9),
          surface: const Color(0xFFF0F9FF),
          radiusMd: 20,
        ).extension<TrTheme>()!;

        final dialogStyle = TrDialogStyle.inherit(customTheme);
        expect(dialogStyle.backgroundColor, equals(const Color(0xFFF0F9FF)));
        expect(dialogStyle.borderRadius, equals(BorderRadius.circular(20)));
        expect(dialogStyle.copyWith(maxWidth: 500).maxWidth, equals(500));

        final sheetStyle = TrSheetStyle.inherit(customTheme);
        expect(sheetStyle.backgroundColor, equals(const Color(0xFFF0F9FF)));
        expect(sheetStyle.borderRadius, equals(BorderRadius.circular(20)));
        expect(
          sheetStyle.copyWith(maxHorizontalExtent: 440).maxHorizontalExtent,
          equals(440),
        );

        final persistentStyle = TrPersistentSheetStyle.inherit(customTheme);
        expect(
          persistentStyle.backgroundColor,
          equals(const Color(0xFFF0F9FF)),
        );
        expect(
          persistentStyle.copyWith(borderWidth: 2.0).borderWidth,
          equals(2.0),
        );

        final toastDefault = TrToastStyle.inherit(customTheme);
        expect(toastDefault.backgroundColor, equals(const Color(0xFFF0F9FF)));
        expect(toastDefault.iconColor, equals(const Color(0xFF0EA5E9)));
        expect(
          toastDefault.copyWith(maxWidth: 420).maxWidth,
          equals(420),
        );

        final toastDestructive = TrToastStyle.inherit(
          customTheme,
          variant: TrToastVariant.destructive,
        );
        expect(
          toastDestructive.backgroundColor,
          equals(customTheme.colors.errorContainer),
        );
        expect(
          toastDestructive.borderColor,
          equals(customTheme.colors.error),
        );
      },
    );

    testWidgets(
      'TrSheet fecha ao arrastar na direção da borda e TrToast fecha via swipe horizontal',
      (tester) async {
        await tester.pumpWidget(
          buildTestApp(
            child: TrToaster(
              child: Builder(
                builder: (context) => Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      TrButton(
                        label: 'Sheet Drag',
                        onPressed: () {
                          showTrSheet<void>(
                            context: context,
                            side: TrSheetSide.bottom,
                            builder: (_) => const SizedBox(
                              height: 180,
                              child: Center(child: Text('Arraste para baixo')),
                            ),
                          );
                        },
                      ),
                      TrButton(
                        label: 'Toast Swipe',
                        onPressed: () {
                          showTrToast(
                            context: context,
                            title: const Text('Arraste para dispensar'),
                            duration: const Duration(seconds: 5),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Sheet Drag'));
        await tester.pumpAndSettle();
        expect(find.text('Arraste para baixo'), findsOneWidget);

        await tester.drag(
          find.text('Arraste para baixo'),
          const Offset(0, 140),
        );
        await tester.pumpAndSettle();
        expect(find.text('Arraste para baixo'), findsNothing);

        await tester.tap(find.text('Toast Swipe'));
        await tester.pumpAndSettle();
        expect(find.text('Arraste para dispensar'), findsOneWidget);

        await tester.drag(
          find.text('Arraste para dispensar'),
          const Offset(350, 0),
        );
        await tester.pumpAndSettle();
        expect(find.text('Arraste para dispensar'), findsNothing);
      },
    );

    testWidgets(
      'TrDialog, TrSheet, TrPersistentSheet e TrToast renderizam sem RenderFlex overflow sob 320x568 e TextScaler 2.0x',
      (tester) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final errors = <FlutterErrorDetails>[];
        final originalOnError = FlutterError.onError;
        FlutterError.onError = errors.add;

        try {
          await tester.pumpWidget(
            buildTestApp(
              wrapInScaffold: false,
              textScaler: const TextScaler.linear(2.0),
              disableAnimations: true,
              child: TrToaster(
                child: TrScaffold(
                  body: Builder(
                    builder: (context) => SingleChildScrollView(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        children: <Widget>[
                          TrTappable(
                            onPress: () {
                              showTrDialog<void>(
                                context: context,
                                builder: (dialogContext) => TrDialog.adaptive(
                                  title: const Text(
                                    'Título extenso de diálogo para viewport estreita',
                                  ),
                                  body: const Text(
                                    'Descrição detalhada validando quebra segura sem overflow em 320px.',
                                  ),
                                  actions: <Widget>[
                                    TrTappable(
                                      onPress: () =>
                                          Navigator.of(dialogContext).pop(),
                                      child: const Padding(
                                        padding: EdgeInsets.all(8),
                                        child: Text('Cancelar'),
                                      ),
                                    ),
                                    TrTappable(
                                      onPress: () =>
                                          Navigator.of(dialogContext).pop(),
                                      child: const Padding(
                                        padding: EdgeInsets.all(8),
                                        child: Text('Confirmar'),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                            child: const Padding(
                              padding: EdgeInsets.all(8),
                              child: Text('Abrir'),
                            ),
                          ),
                          const SizedBox(height: 8),
                          TrTappable(
                            onPress: () {
                              showTrSheet<void>(
                                context: context,
                                side: TrSheetSide.right,
                                builder: (sheetContext) => Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    const Text(
                                      'Sheet lateral direito com texto extenso em viewport 320px e TextScaler 2.0x.',
                                    ),
                                    const SizedBox(height: 8),
                                    TrTappable(
                                      onPress: () =>
                                          Navigator.of(sheetContext).pop(),
                                      child: const Padding(
                                        padding: EdgeInsets.all(8),
                                        child: Text('Fechar Sheet'),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                            child: const Padding(
                              padding: EdgeInsets.all(8),
                              child: Text('Abrir Sheet'),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const TrToast.warning(
                            title: Text(
                              'Aviso longo em toast para validar quebra de linha em 320px',
                            ),
                            description: Text(
                              'Descrição extensa sem causar overflow horizontal.',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  bottomSheet: const TrPersistentSheet(
                    child: Text(
                      'Resumo persistente compacto com texto longo para validar largura máxima',
                    ),
                  ),
                ),
              ),
            ),
          );

          await tester.pump();
          await tester.tap(find.text('Abrir'));
          await tester.pump();

          expect(find.byType(TrDialog), findsOneWidget);
          expect(errors, isEmpty);
          expect(tester.takeException(), isNull);

          await tester.tap(find.text('Confirmar'));
          await tester.pump();
          expect(find.byType(TrDialog), findsNothing);

          await tester.tap(find.text('Abrir Sheet'));
          await tester.pump();
          expect(find.byType(TrSheet), findsOneWidget);
          expect(errors, isEmpty);

          await tester.ensureVisible(find.text('Fechar Sheet'));
          await tester.pump();
          await tester.tap(find.text('Fechar Sheet'));
          await tester.pump();
          expect(find.byType(TrSheet), findsNothing);
          expect(errors, isEmpty);
        } finally {
          FlutterError.onError = originalOnError;
        }
      },
    );
  });
}
