import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/layout/resizable/resizable_storybook.dart';
import 'package:trama_ui_example/presentation/pages/layout/resizable_page.dart';
import 'package:trama_ui_example/theme/storybook_theme_config.dart';

Future<void> _waitForStorybookLoaded(WidgetTester tester) async {
  await tester.runAsync(() async {
    for (var i = 0; i < 40; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
      if (find.byType(TrResizable).evaluate().isNotEmpty) {
        break;
      }
      await tester.pump();
    }
  });
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  test(
    'loadResizableStorybookPayload prepara temas em isolate, reutiliza cache e isola atributos',
    () async {
      resetResizableStorybookPayloadCache();

      final first = await loadResizableStorybookPayload();
      final second = await loadResizableStorybookPayload();

      expect(first.lightTheme.brightness, equals(Brightness.light));
      expect(first.darkTheme.brightness, equals(Brightness.dark));
      expect(identical(first.lightTheme, second.lightTheme), isTrue);
      expect(identical(first.darkTheme, second.darkTheme), isTrue);
      expect(identical(first.attributes, second.attributes), isFalse);
      expect(
        first.attributes.map((a) => a.name).toList(),
        equals([
          'axis',
          'panelCount',
          'stylePreset',
          'minExtent',
          'dividerThickness',
          'handleSemanticsPrefix',
        ]),
      );
    },
  );

  testWidgets(
    'ResizablePage exibe loading antes de apresentar a aba Storybook com tema do TrTheme',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final appTheme = TrStorybookThemeConfig.applyTo(TrTheme.light());
      final expectedColors = TrColors.light();

      await tester.pumpWidget(
        MaterialApp(
          theme: appTheme,
          darkTheme: TrStorybookThemeConfig.applyTo(TrTheme.dark()),
          home: const ResizablePage(initialTabId: 'storybook'),
        ),
      );

      expect(find.byType(ResizableStorybookPage), findsOneWidget);
      expect(find.byType(TrProgress), findsOneWidget);
      expect(find.text('Carregando Storybook...'), findsOneWidget);

      await _waitForStorybookLoaded(tester);

      expect(tester.takeException(), isNull);
      expect(
        find.descendant(
          of: find.byType(TabBar),
          matching: find.text('Storybook'),
        ),
        findsOneWidget,
      );
      expect(find.text('Carregando Storybook...'), findsNothing);
      expect(find.byType(TrResizable), findsOneWidget);
      expect(find.text('Explorador'), findsOneWidget);

      final scope = tester.widget<StorybookThemeScope>(
        find.byType(StorybookThemeScope).last,
      );
      expect(
        scope.theme.panelBorderColor,
        equals(expectedColors.outlineVariant),
      );
      expect(scope.theme.checkBackgroundColor, equals(expectedColors.primary));
    },
  );

  testWidgets(
    'ResizableStorybookPage alterna contextos de apresentação mantendo 1 TrResizable',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final errors = <FlutterErrorDetails>[];
      final originalOnError = FlutterError.onError;
      FlutterError.onError = errors.add;
      addTearDown(() => FlutterError.onError = originalOnError);

      await tester.pumpWidget(
        MaterialApp(
          theme: TrStorybookThemeConfig.applyTo(TrTheme.light()),
          home: const Scaffold(body: ResizableStorybookPage()),
        ),
      );
      await _waitForStorybookLoaded(tester);

      // Contexto inicial: Workspace IDE.
      expect(find.byType(TrResizable), findsOneWidget);
      expect(find.text('Explorador'), findsOneWidget);

      // Contexto: Caixa de entrada.
      await tester.tap(find.text('Caixa de entrada').last);
      await tester.pumpAndSettle();
      expect(find.byType(TrResizable), findsOneWidget);
      expect(find.text('Conversas'), findsOneWidget);

      // Contexto: Painel de dados.
      await tester.tap(find.text('Painel de dados'));
      await tester.pumpAndSettle();
      expect(find.byType(TrResizable), findsOneWidget);
      expect(find.text('Indicadores'), findsOneWidget);

      // Contexto: Isolado.
      await tester.tap(find.text('Isolado'));
      await tester.pumpAndSettle();
      expect(find.byType(TrResizable), findsOneWidget);
      expect(find.text('Painel 1'), findsOneWidget);
      expect(find.text('Painel 2'), findsOneWidget);

      expect(errors, isEmpty);
    },
  );

  testWidgets(
    'ResizableStorybookPage aplica cenários prontos e atualiza snippet e casos de borda',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final errors = <FlutterErrorDetails>[];
      final originalOnError = FlutterError.onError;
      FlutterError.onError = errors.add;
      addTearDown(() => FlutterError.onError = originalOnError);

      await tester.pumpWidget(
        MaterialApp(
          theme: TrStorybookThemeConfig.applyTo(TrTheme.dark()),
          home: const Scaffold(body: ResizableStorybookPage()),
        ),
      );
      await _waitForStorybookLoaded(tester);

      // Aplica cenário pronto "Split vertical".
      await tester.tap(find.text('Split vertical'));
      await tester.pumpAndSettle();

      final verticalResizable = tester.widget<TrResizable>(
        find.byType(TrResizable),
      );
      expect(verticalResizable.axis, equals(Axis.vertical));
      expect(verticalResizable.children.length, equals(2));
      expect(verticalResizable.style, isNotNull);
      expect(verticalResizable.style!.dividerThickness, equals(2.0));
      expect(verticalResizable.handleSemanticsLabelBuilder?.call(0), equals('Divisor vertical 1'));

      // Aplica cenário pronto "IDE (3 painéis)".
      await tester.tap(find.text('IDE (3 painéis)'));
      await tester.pumpAndSettle();

      final threePanelsResizable = tester.widget<TrResizable>(
        find.byType(TrResizable),
      );
      expect(threePanelsResizable.axis, equals(Axis.horizontal));
      expect(threePanelsResizable.children.length, equals(3));

      final storybookState = tester.state<Storybook<StatefulWidget>>(
        find.byWidgetPredicate(
          (w) => w.runtimeType.toString() == '_ResizableStorybookContent',
        ),
      );
      // ignore: invalid_use_of_protected_member
      final snippet = storybookState.updatePreviewCode(
        storybookState.attributes,
        selectedConstructor: storybookState.selectedConstructor,
      );
      expect(snippet, contains('TrResizable('));
      expect(snippet, contains('Divisor de painel'));

      // Cenário de borda: prefixo semântico vazio e espessura nula.
      final prefixAttr = storybookState.attributes.firstWhere(
        (a) => a.name == 'handleSemanticsPrefix',
      );
      prefixAttr.selectedValue = VariableOption(value: '');
      final thicknessAttr = storybookState.attributes.firstWhere(
        (a) => a.name == 'dividerThickness',
      );
      thicknessAttr.selectedValue = VariableOption(value: null);
      // ignore: invalid_use_of_protected_member
      storybookState.setState(() {});
      await tester.pumpAndSettle();

      final edgeResizable = tester.widget<TrResizable>(find.byType(TrResizable));
      expect(edgeResizable.handleSemanticsLabelBuilder, isNull);
      expect(errors, isEmpty);
    },
  );

  testWidgets(
    'ResizableStorybookPage exibe erro ao falhar carregamento e permite tentar novamente',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final completer = Completer<ResizableStorybookPayload>();
      var attempts = 0;

      Future<ResizableStorybookPayload> fakeLoader() {
        attempts++;
        if (attempts == 1) {
          return Future<ResizableStorybookPayload>.error(
            StateError('Falha simulada na isolate'),
          );
        }
        return completer.future;
      }

      final appTheme = TrStorybookThemeConfig.applyTo(TrTheme.light());
      await tester.pumpWidget(
        MaterialApp(
          theme: appTheme,
          darkTheme: TrStorybookThemeConfig.applyTo(TrTheme.dark()),
          home: Scaffold(
            body: ResizableStorybookPage(payloadLoader: fakeLoader),
          ),
        ),
      );

      expect(find.byType(TrProgress), findsOneWidget);

      await tester.pump();
      await tester.pump();

      expect(
        find.text('Não foi possível carregar o Storybook.'),
        findsOneWidget,
      );
      expect(find.text('Tentar novamente'), findsOneWidget);

      await tester.tap(find.text('Tentar novamente'));
      await tester.pump();

      expect(find.byType(TrProgress), findsOneWidget);

      final payload = await tester.runAsync(loadResizableStorybookPayload);
      completer.complete(payload!);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(tester.takeException(), isNull);
      expect(find.byType(TrResizable), findsOneWidget);
      expect(find.text('Explorador'), findsOneWidget);
    },
  );
}
