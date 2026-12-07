import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  group(
    'CT-031 — Renderização, redimensionamento proporcional e variantes de TrDivider, TrResizable, TrScaffold, TrLegacyScaffold, TrAlert e TrProgress',
    () {
      testWidgets(
        'TrDivider respeita orientação horizontal/vertical e alterna cor entre TrTheme.light e TrTheme.dark',
        (tester) async {
          await tester.pumpWidget(
            buildTestApp(
              themeMode: ThemeMode.light,
              child: const Center(
                child: SizedBox(
                  width: 200,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[TrDivider()],
                  ),
                ),
              ),
            ),
          );

          final horizontalSize = tester.getSize(find.byType(TrDivider));
          expect(horizontalSize.width, equals(200.0));
          expect(horizontalSize.height, lessThan(10.0));
          expect(horizontalSize.width, greaterThan(horizontalSize.height));

          final lightLine = tester.widget<DecoratedBox>(
            find.descendant(
              of: find.byType(TrDivider),
              matching: find.byType(DecoratedBox),
            ),
          );
          final lightColor = (lightLine.decoration as BoxDecoration).color!;
          expect(lightColor, equals(TrColors.light().outlineVariant));

          await tester.pumpWidget(
            buildTestApp(
              themeMode: ThemeMode.dark,
              child: const Center(
                child: SizedBox(
                  height: 100,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[TrDivider(axis: Axis.vertical)],
                  ),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          final verticalSize = tester.getSize(find.byType(TrDivider));
          expect(verticalSize.height, equals(100.0));
          expect(verticalSize.width, lessThan(10.0));
          expect(verticalSize.height, greaterThan(verticalSize.width));

          final darkLine = tester.widget<DecoratedBox>(
            find.descendant(
              of: find.byType(TrDivider),
              matching: find.byType(DecoratedBox),
            ),
          );
          final darkColor = (darkLine.decoration as BoxDecoration).color!;
          expect(darkColor, equals(TrColors.dark().outlineVariant));
          expect(lightColor, isNot(equals(darkColor)));
        },
      );

      testWidgets(
        'TrResizable atualiza proporções ao arrastar preservando soma 1.0 e suporta redimensionamento por teclado',
        (tester) async {
          final controller = TrResizableController(
            initialRatios: const <double>[0.5, 0.5],
          );
          addTearDown(controller.dispose);

          const panel0Key = Key('resizable-panel-0');
          const panel1Key = Key('resizable-panel-1');

          await tester.pumpWidget(
            buildTestApp(
              child: Center(
                child: SizedBox(
                  width: 400,
                  height: 200,
                  child: TrResizable(
                    controller: controller,
                    children: const <Widget>[
                      ColoredBox(key: panel0Key, color: Color(0xFFE0E7FF)),
                      ColoredBox(key: panel1Key, color: Color(0xFFEDE9FE)),
                    ],
                  ),
                ),
              ),
            ),
          );

          expect(tester.getSize(find.byKey(panel0Key)).width, equals(200.0));
          expect(tester.getSize(find.byKey(panel1Key)).width, equals(200.0));

          final handleFinder = find.bySemanticsLabel(
            'Divisor redimensionável 1',
          );
          expect(handleFinder, findsOneWidget);

          await tester.drag(handleFinder, const Offset(40, 0));
          await tester.pumpAndSettle();

          expect(controller.ratios[0], closeTo(0.6, 0.01));
          expect(controller.ratios[1], closeTo(0.4, 0.01));
          expect(
            controller.ratios[0] + controller.ratios[1],
            closeTo(1.0, 0.001),
          );
          expect(
            tester.getSize(find.byKey(panel0Key)).width,
            closeTo(240.0, 2.0),
          );
          expect(
            tester.getSize(find.byKey(panel1Key)).width,
            closeTo(160.0, 2.0),
          );

          // Redimensionamento acessível via teclado (seta para esquerda reduz painel 0).
          final focusFinder = find.descendant(
            of: handleFinder,
            matching: find.byType(Focus),
          );
          final focusWidget = tester.widget<Focus>(focusFinder);
          focusWidget.focusNode!.requestFocus();
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
          await tester.pumpAndSettle();

          expect(controller.ratios[0], lessThan(0.6));
          expect(
            controller.ratios[0] + controller.ratios[1],
            closeTo(1.0, 0.001),
          );
        },
      );

      testWidgets(
        'TrScaffold integra slots, TrScrollController e TrFixedBottomBar com callbacks e preserva TrLegacyScaffold funcional',
        (tester) async {
          final scrollController = TrScrollController();
          addTearDown(scrollController.dispose);

          var positiveCount = 0;
          var negativeCount = 0;

          await tester.pumpWidget(
            buildTestApp(
              wrapInScaffold: false,
              child: TrScaffold(
                controller: scrollController,
                header: const Text('Cabeçalho Estrutural'),
                sidebar: const SizedBox(
                  width: 96,
                  child: Text('Sidebar Lateral'),
                ),
                footer: const Text('Rodapé Estrutural'),
                body: ListView(
                  children: const <Widget>[Text('Conteúdo Principal')],
                ),
                fixedBottomBar: TrFixedBottomBar(
                  style: TrFixedBottomBarStyle.row,
                  textPositive: 'Salvar',
                  onPressedPositive: () => positiveCount++,
                  textNegative: 'Cancelar',
                  onPressedNegative: () => negativeCount++,
                ),
              ),
            ),
          );

          expect(find.text('Cabeçalho Estrutural'), findsOneWidget);
          expect(find.text('Sidebar Lateral'), findsOneWidget);
          expect(find.text('Conteúdo Principal'), findsOneWidget);
          expect(find.text('Rodapé Estrutural'), findsOneWidget);

          await tester.tap(find.text('Salvar'));
          await tester.pump();
          expect(positiveCount, equals(1));
          expect(negativeCount, equals(0));

          await tester.tap(find.text('Cancelar'));
          await tester.pump();
          expect(negativeCount, equals(1));
          expect(positiveCount, equals(1));

          await tester.pumpWidget(
            buildTestApp(
              wrapInScaffold: false,
              // ignore: deprecated_member_use
              child: const TrLegacyScaffold(
                body: Center(child: Text('Legado Ativo')),
              ),
            ),
          );

          expect(find.text('Legado Ativo'), findsOneWidget);
        },
      );

      testWidgets(
        'TrAlert diferencia as 4 variantes semânticas via TrTheme e expõe Semantics liveRegion',
        (tester) async {
          final semanticsHandle = tester.ensureSemantics();
          try {
            const defaultKey = Key('alert-default');
            const destructiveKey = Key('alert-destructive');
            const warningKey = Key('alert-warning');
            const successKey = Key('alert-success');

            await tester.pumpWidget(
              buildTestApp(
                themeMode: ThemeMode.light,
                child: const SingleChildScrollView(
                  child: Column(
                    children: <Widget>[
                      TrAlert(
                        key: defaultKey,
                        title: Text('Informação'),
                        subtitle: Text('Mensagem padrão'),
                      ),
                      TrAlert(
                        key: destructiveKey,
                        variant: TrAlertVariant.destructive,
                        title: Text('Erro'),
                        subtitle: Text('Mensagem destrutiva'),
                      ),
                      TrAlert(
                        key: warningKey,
                        variant: TrAlertVariant.warning,
                        title: Text('Aviso'),
                        subtitle: Text('Mensagem de atenção'),
                      ),
                      TrAlert(
                        key: successKey,
                        variant: TrAlertVariant.success,
                        title: Text('Sucesso'),
                        subtitle: Text('Mensagem positiva'),
                      ),
                    ],
                  ),
                ),
              ),
            );

            final lightColors = TrColors.light();

            (Color bg, Color border, Color iconColor) readAlertColors(Key key) {
              final box = tester.widget<DecoratedBox>(
                find.descendant(
                  of: find.byKey(key),
                  matching: find.byType(DecoratedBox),
                ),
              );
              final decoration = box.decoration as BoxDecoration;
              final border = decoration.border! as Border;
              final icon = tester.widget<TrIcon>(
                find.descendant(
                  of: find.byKey(key),
                  matching: find.byType(TrIcon),
                ),
              );
              return (decoration.color!, border.top.color, icon.color!);
            }

            final defaultColors = readAlertColors(defaultKey);
            final destructiveColors = readAlertColors(destructiveKey);
            final warningColors = readAlertColors(warningKey);
            final successColors = readAlertColors(successKey);

            expect(defaultColors.$1, equals(lightColors.surface));
            expect(defaultColors.$2, equals(lightColors.outline));
            expect(defaultColors.$3, equals(lightColors.primary));

            expect(destructiveColors.$1, equals(lightColors.errorContainer));
            expect(destructiveColors.$2, equals(lightColors.error));
            expect(destructiveColors.$3, equals(lightColors.onErrorContainer));

            expect(warningColors.$1, equals(lightColors.warningContainer));
            expect(warningColors.$2, equals(lightColors.warning));
            expect(warningColors.$3, equals(lightColors.onWarningContainer));

            expect(successColors.$1, equals(lightColors.successContainer));
            expect(successColors.$2, equals(lightColors.success));
            expect(successColors.$3, equals(lightColors.onSuccessContainer));

            // Todas as cores de borda e ícone são distintas entre as 4 variantes.
            expect(
              <Color>{
                defaultColors.$2,
                destructiveColors.$2,
                warningColors.$2,
                successColors.$2,
              },
              hasLength(4),
            );
            expect(
              <Color>{
                defaultColors.$3,
                destructiveColors.$3,
                warningColors.$3,
                successColors.$3,
              },
              hasLength(4),
            );

            final semanticsData = tester
                .getSemantics(find.byKey(destructiveKey))
                .getSemanticsData();
            expect(semanticsData.flagsCollection.isLiveRegion, isTrue);
          } finally {
            semanticsHandle.dispose();
          }
        },
      );

      testWidgets(
        'TrProgress(value: 0.5) apresenta preenchimento de 100.0 em trilha de 200.0 e suporta variante circular e indeterminada',
        (tester) async {
          await tester.pumpWidget(
            buildTestApp(
              themeMode: ThemeMode.light,
              child: const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    SizedBox(width: 200, child: TrProgress(value: 0.5)),
                    SizedBox(height: 16),
                    TrProgress.circular(value: 0.5, size: 32),
                    SizedBox(height: 16),
                    SizedBox(width: 200, child: TrProgress()),
                  ],
                ),
              ),
            ),
          );

          final linearProgress = find.byType(TrProgress).first;
          final trackSize = tester.getSize(linearProgress);
          expect(trackSize.width, equals(200.0));

          final fillFinder = find.descendant(
            of: linearProgress,
            matching: find.byType(FractionallySizedBox),
          );
          expect(fillFinder, findsOneWidget);
          expect(tester.getSize(fillFinder).width, closeTo(100.0, 2.0));

          final fillBox = tester.widget<DecoratedBox>(
            find.descendant(
              of: fillFinder,
              matching: find.byType(DecoratedBox),
            ),
          );
          expect(
            (fillBox.decoration as BoxDecoration).color,
            equals(TrColors.light().primary),
          );

          final circularSize = tester.getSize(find.byType(TrProgress).at(1));
          expect(circularSize, equals(const Size(32, 32)));
        },
      );
    },
  );

  group(
    'CT-032 — Limites de domínio em TrProgress fora de [0..1], minExtent em TrResizable e bloqueio de clique em TrFixedBottomBar carregando',
    () {
      testWidgets(
        'TrProgress faz clamp determinístico de -0.5 para 0.0 e de 1.8 para 200.0 sem FlutterError de layout',
        (tester) async {
          final errors = <FlutterErrorDetails>[];
          final originalOnError = FlutterError.onError;
          FlutterError.onError = errors.add;

          try {
            await tester.pumpWidget(
              buildTestApp(
                child: const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      SizedBox(
                        width: 200,
                        child: TrProgress(
                          key: Key('progress-negative'),
                          value: -0.5,
                        ),
                      ),
                      SizedBox(height: 16),
                      SizedBox(
                        width: 200,
                        child: TrProgress(
                          key: Key('progress-overflow'),
                          value: 1.8,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );

            expect(tester.takeException(), isNull);
            expect(errors, isEmpty);

            final negativeFill = find.descendant(
              of: find.byKey(const Key('progress-negative')),
              matching: find.byType(FractionallySizedBox),
            );
            final overflowFill = find.descendant(
              of: find.byKey(const Key('progress-overflow')),
              matching: find.byType(FractionallySizedBox),
            );

            expect(tester.getSize(negativeFill).width, equals(0.0));
            expect(tester.getSize(overflowFill).width, equals(200.0));
            expect(TrProgress.clampValue(double.nan), equals(0.0));
            expect(TrProgress.clampValue(double.negativeInfinity), equals(0.0));
            expect(TrProgress.clampValue(double.infinity), equals(1.0));
          } finally {
            FlutterError.onError = originalOnError;
          }
        },
      );

      testWidgets(
        'TrResizable respeita rigidamente minExtent: 100.0 sob arraste extremo -350px mantendo soma constante de 400.0',
        (tester) async {
          final controller = TrResizableController(
            initialRatios: const <double>[0.5, 0.5],
            minExtents: const <double>[100.0, 0.0],
          );
          var notifications = 0;
          controller.addListener(() => notifications++);
          addTearDown(controller.dispose);

          const panel0Key = Key('min-panel-0');
          const panel1Key = Key('min-panel-1');

          await tester.pumpWidget(
            buildTestApp(
              child: Center(
                child: SizedBox(
                  width: 400,
                  height: 200,
                  child: TrResizable(
                    controller: controller,
                    minExtents: const <double>[100.0, 0.0],
                    children: const <Widget>[
                      ColoredBox(key: panel0Key, color: Color(0xFFE0E7FF)),
                      ColoredBox(key: panel1Key, color: Color(0xFFFEE2E2)),
                    ],
                  ),
                ),
              ),
            ),
          );

          final handleFinder = find.bySemanticsLabel(
            'Divisor redimensionável 1',
          );
          await tester.drag(handleFinder, const Offset(-350, 0));
          await tester.pumpAndSettle();

          final width0 = tester.getSize(find.byKey(panel0Key)).width;
          final width1 = tester.getSize(find.byKey(panel1Key)).width;

          expect(width0, greaterThanOrEqualTo(100.0));
          expect(width0, closeTo(100.0, 1.0));
          expect(width0 + width1, closeTo(400.0, 0.001));
          expect(
            controller.ratios[0] + controller.ratios[1],
            closeTo(1.0, 0.001),
          );

          // Nova tentativa de reduzir além do mínimo não dispara notificação espúria.
          final countAtBoundary = notifications;
          controller.resize(0, -0.2, totalExtent: 400.0);
          expect(notifications, equals(countAtBoundary));
          expect(controller.ratios[0], closeTo(0.25, 0.001));
        },
      );

      testWidgets(
        'TrFixedBottomBar com isLoadingPositive: true exibe indicador de carregamento e bloqueia onPressedPositive',
        (tester) async {
          var positiveTapCount = 0;

          await tester.pumpWidget(
            buildTestApp(
              wrapInScaffold: false,
              child: TrScaffold(
                body: const Center(child: Text('Formulário')),
                fixedBottomBar: TrFixedBottomBar(
                  textPositive: 'Salvar',
                  isLoadingPositive: true,
                  onPressedPositive: () => positiveTapCount++,
                ),
              ),
            ),
          );

          expect(find.byType(TrProgress), findsOneWidget);

          final positiveButton = find.byType(TrButton);
          expect(positiveButton, findsOneWidget);

          await tester.tap(positiveButton);
          await tester.pump();
          await tester.tap(positiveButton);
          await tester.pump();

          expect(positiveTapCount, equals(0));
        },
      );

      testWidgets(
        'TrFixedBottomBar com isLoadingNegative: true bloqueia onPressedNegative',
        (tester) async {
          var negativeTapCount = 0;

          await tester.pumpWidget(
            buildTestApp(
              wrapInScaffold: false,
              child: TrScaffold(
                body: const Center(child: Text('Formulário')),
                fixedBottomBar: TrFixedBottomBar(
                  textNegative: 'Cancelar',
                  isLoadingNegative: true,
                  onPressedNegative: () => negativeTapCount++,
                ),
              ),
            ),
          );

          expect(find.byType(TrProgress), findsOneWidget);
          await tester.tap(find.byType(TrButton));
          await tester.pump();
          expect(negativeTapCount, equals(0));
        },
      );
    },
  );

  group(
    'Estilos, responsividade e controller de Layout & Feedback',
    () {
      test(
        'Tr<Comp>Style.inherit deriva tokens do TrTheme customizado e copyWith preserva imutabilidade',
        () {
          final customTheme = buildCustomTrTheme(
            primary: const Color(0xFF0EA5E9),
            surface: const Color(0xFFF0F9FF),
            radiusMd: 20,
          ).extension<TrTheme>()!;

          final dividerStyle = TrDividerStyle.inherit(customTheme);
          expect(dividerStyle.color, equals(customTheme.colors.outlineVariant));
          expect(
            dividerStyle.copyWith(width: 2.5).width,
            equals(2.5),
          );

          final resizableStyle = TrResizableStyle.inherit(customTheme);
          expect(
            resizableStyle.activeDividerColor,
            equals(const Color(0xFF0EA5E9)),
          );
          expect(
            resizableStyle.copyWith(keyboardStep: 24.0).keyboardStep,
            equals(24.0),
          );

          final scaffoldStyle = TrScaffoldStyle.inherit(customTheme);
          expect(
            scaffoldStyle.sidebarBackgroundColor,
            equals(const Color(0xFFF0F9FF)),
          );
          expect(
            scaffoldStyle.copyWith(backgroundColor: const Color(0xFF123456)).backgroundColor,
            equals(const Color(0xFF123456)),
          );

          final alertStyle = TrAlertStyle.inherit(customTheme);
          expect(alertStyle.iconColor, equals(const Color(0xFF0EA5E9)));
          expect(
            alertStyle.backgroundColor,
            equals(const Color(0xFFF0F9FF)),
          );
          expect(
            alertStyle.borderRadius,
            equals(BorderRadius.circular(20)),
          );
          expect(
            alertStyle.copyWith(borderWidth: 2.0).borderWidth,
            equals(2.0),
          );

          final progressStyle = TrProgressStyle.inherit(customTheme);
          expect(progressStyle.fillColor, equals(const Color(0xFF0EA5E9)));
          expect(
            progressStyle.copyWith(height: 12.0).height,
            equals(12.0),
          );
        },
      );

      test(
        'TrResizableController normaliza proporções, suporta reset() sem notificações espúrias e valida entradas inválidas',
        () {
          final controller = TrResizableController(
            initialRatios: const <double>[2.0, 2.0],
          );
          addTearDown(controller.dispose);

          expect(controller.ratios, equals(<double>[0.5, 0.5]));

          var notifications = 0;
          controller.addListener(() => notifications++);

          controller.reset();
          expect(notifications, equals(0));

          controller.resize(0, 0.1);
          expect(controller.ratios[0], closeTo(0.6, 0.0001));
          expect(controller.ratios[1], closeTo(0.4, 0.0001));
          expect(notifications, equals(1));

          controller.reset();
          expect(controller.ratios[0], closeTo(0.5, 0.0001));
          expect(controller.ratios[1], closeTo(0.5, 0.0001));
          expect(notifications, equals(2));

          expect(
            () => TrResizableController(initialRatios: const <double>[1.0]),
            throwsArgumentError,
          );
          expect(
            () => controller.resize(1, 0.1),
            throwsRangeError,
          );
        },
      );

      testWidgets(
        'TrResizable vertical e TrAlert/TrScaffold sob 320px e TextScaler 2.0x renderizam sem RenderFlex overflow',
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
            final vController = TrResizableController(
              initialRatios: const <double>[0.5, 0.5],
            );
            addTearDown(vController.dispose);

            await tester.pumpWidget(
              buildTestApp(
                wrapInScaffold: false,
                textScaler: const TextScaler.linear(2.0),
                disableAnimations: true,
                child: TrScaffold(
                  header: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Text('Cabeçalho compacto responsivo'),
                  ),
                  body: SingleChildScrollView(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      children: <Widget>[
                        const TrAlert.warning(
                          title: Text(
                            'Título extenso de alerta para validar quebra segura em telas pequenas',
                          ),
                          subtitle: Text(
                            'Descrição detalhada que deve quebrar linhas sem causar overflow horizontal em 320px.',
                          ),
                        ),
                        const SizedBox(height: 12),
                        const TrProgress(),
                        const SizedBox(height: 12),
                        const TrProgress.circular(),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 160,
                          child: TrResizable(
                            axis: Axis.vertical,
                            controller: vController,
                            children: const <Widget>[
                              ColoredBox(color: Color(0xFFE0E7FF)),
                              ColoredBox(color: Color(0xFFF1F5F9)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );

            // Garante que o handle esteja visível na viewport antes do drag.
            final handleFinder = find.bySemanticsLabel(
              'Divisor redimensionável 1',
            );
            await tester.ensureVisible(handleFinder);
            await tester.pumpAndSettle();

            await tester.drag(handleFinder, const Offset(0, 32));
            await tester.pumpAndSettle();

            expect(vController.ratios[0], closeTo(0.7, 0.02));
            expect(errors, isEmpty);
            expect(tester.takeException(), isNull);
          } finally {
            FlutterError.onError = originalOnError;
          }
        },
      );
    },
  );
}
