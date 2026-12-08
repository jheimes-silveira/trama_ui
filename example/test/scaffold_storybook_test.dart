import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/layout/scaffold/scaffold_storybook.dart';
import 'package:trama_ui_example/presentation/pages/layout/scaffold_page.dart';
import 'package:trama_ui_example/theme/storybook_theme_config.dart';

Finder _previewScaffoldFinder() => find.descendant(
  of: find.byType(ScaffoldStorybookPage),
  matching: find.byType(TrScaffold),
);

Future<void> _waitForStorybookLoaded(WidgetTester tester) async {
  await tester.runAsync(() async {
    for (var i = 0; i < 40; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
      if (_previewScaffoldFinder().evaluate().isNotEmpty) {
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
    'loadScaffoldStorybookPayload prepara temas em isolate, reutiliza cache e isola atributos',
    () async {
      resetScaffoldStorybookPayloadCache();

      final first = await loadScaffoldStorybookPayload();
      final second = await loadScaffoldStorybookPayload();

      expect(first.lightTheme.brightness, equals(Brightness.light));
      expect(first.darkTheme.brightness, equals(Brightness.dark));
      expect(identical(first.lightTheme, second.lightTheme), isTrue);
      expect(identical(first.darkTheme, second.darkTheme), isTrue);
      expect(identical(first.attributes, second.attributes), isFalse);
      expect(
        first.attributes.map((a) => a.name).toList(),
        equals([
          'childPad',
          'showHeader',
          'showSidebar',
          'showFooter',
          'fixedBottomBarStyle',
          'showFab',
          'stylePreset',
          'headerTitle',
        ]),
      );
    },
  );

  testWidgets(
    'ScaffoldPage exibe loading antes de apresentar a aba Storybook com tema do TrTheme',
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
          home: const ScaffoldPage(initialTabId: 'storybook'),
        ),
      );

      expect(find.byType(ScaffoldStorybookPage), findsOneWidget);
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
      expect(_previewScaffoldFinder(), findsOneWidget);
      expect(find.text('Assinaturas ativas'), findsOneWidget);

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
    'ScaffoldStorybookPage alterna contextos de apresentação mantendo 1 TrScaffold',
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
          home: const Scaffold(body: ScaffoldStorybookPage()),
        ),
      );
      await _waitForStorybookLoaded(tester);

      // Contexto inicial: Painel administrativo.
      expect(find.byType(TrScaffold), findsOneWidget);
      expect(find.text('Assinaturas ativas'), findsOneWidget);

      // Contexto: Fluxo de checkout.
      await tester.tap(find.text('Fluxo de checkout'));
      await tester.pumpAndSettle();
      expect(find.byType(TrScaffold), findsOneWidget);
      expect(find.text('Plano Equipe (mensal)'), findsOneWidget);

      // Contexto: Editor de cadastro.
      await tester.tap(find.text('Editor de cadastro'));
      await tester.pumpAndSettle();
      expect(find.byType(TrScaffold), findsOneWidget);
      expect(find.text('Nome completo'), findsOneWidget);

      // Contexto: Isolado.
      await tester.tap(find.text('Isolado'));
      await tester.pumpAndSettle();
      expect(find.byType(TrScaffold), findsOneWidget);
      expect(find.text('Slot body / child'), findsOneWidget);

      expect(errors, isEmpty);
    },
  );

  testWidgets(
    'ScaffoldStorybookPage aplica cenários prontos e atualiza snippet e casos de borda',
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
          home: const Scaffold(body: ScaffoldStorybookPage()),
        ),
      );
      await _waitForStorybookLoaded(tester);

      // Aplica cenário pronto "Dashboard completo" (header + sidebar + footer).
      await tester.tap(find.text('Dashboard completo'));
      await tester.pumpAndSettle();

      final dashboardScaffold = tester.widget<TrScaffold>(
        find.byType(TrScaffold),
      );
      expect(dashboardScaffold.header, isNotNull);
      expect(dashboardScaffold.sidebar, isNotNull);
      expect(dashboardScaffold.footer, isNotNull);
      expect(dashboardScaffold.fixedBottomBar, isNull);
      expect(dashboardScaffold.style, isNotNull);

      // Aplica cenário pronto "Checkout (linha)" (TrFixedBottomBar em linha).
      await tester.tap(find.text('Checkout (linha)'));
      await tester.pumpAndSettle();

      final checkoutScaffold = tester.widget<TrScaffold>(
        find.byType(TrScaffold),
      );
      expect(checkoutScaffold.fixedBottomBar, isNotNull);
      expect(
        checkoutScaffold.fixedBottomBar!.style,
        equals(TrFixedBottomBarStyle.row),
      );
      expect(find.text('Finalizar assinatura'), findsOneWidget);

      final storybookState = tester.state<Storybook<StatefulWidget>>(
        find.byWidgetPredicate(
          (w) => w.runtimeType.toString() == '_ScaffoldStorybookContent',
        ),
      );
      // ignore: invalid_use_of_protected_member
      final snippet = storybookState.updatePreviewCode(
        storybookState.attributes,
        selectedConstructor: storybookState.selectedConstructor,
      );
      expect(snippet, contains('TrScaffold('));
      expect(snippet, contains('Finalizar assinatura'));

      // Cenário de borda: título vazio não causa erro e usa fallback seguro.
      final titleAttr = storybookState.attributes.firstWhere(
        (a) => a.name == 'headerTitle',
      );
      titleAttr.selectedValue = VariableOption(value: '');
      // ignore: invalid_use_of_protected_member
      storybookState.setState(() {});
      await tester.pumpAndSettle();

      expect(find.text('Sem título'), findsOneWidget);
      expect(errors, isEmpty);
    },
  );

  testWidgets(
    'ScaffoldStorybookPage exibe erro ao falhar carregamento e permite tentar novamente',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final completer = Completer<ScaffoldStorybookPayload>();
      var attempts = 0;

      Future<ScaffoldStorybookPayload> fakeLoader() {
        attempts++;
        if (attempts == 1) {
          return Future<ScaffoldStorybookPayload>.error(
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
            body: ScaffoldStorybookPage(payloadLoader: fakeLoader),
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

      final payload = await tester.runAsync(loadScaffoldStorybookPayload);
      completer.complete(payload!);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(tester.takeException(), isNull);
      expect(find.byType(TrScaffold), findsOneWidget);
      expect(find.text('Assinaturas ativas'), findsOneWidget);
    },
  );
}
