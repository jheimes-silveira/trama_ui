import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/layout/divider/tabs/divider_storybook.dart';
import 'package:trama_ui_example/presentation/pages/layout/divider/divider_page.dart';
import 'package:trama_ui_example/theme/storybook_theme_config.dart';

Future<void> _waitForStorybookLoaded(WidgetTester tester) async {
  await tester.runAsync(() async {
    for (var i = 0; i < 40; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
      if (find.byType(TrDivider).evaluate().isNotEmpty) {
        break;
      }
      await tester.pump();
    }
  });
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  test('TrStorybookThemeConfig alinha cores light e dark ao TrTheme', () {
    final lightTheme = TrStorybookThemeConfig.applyTo(TrTheme.light());
    final darkTheme = TrStorybookThemeConfig.applyTo(TrTheme.dark());

    final lightColors = TrColors.light();
    final darkColors = TrColors.dark();

    // O StorybookTheme (SDK) viaja dentro de TrStorybookThemeExtension,
    // pois o ThemeData do material_ui não aceita extensões do SDK.
    final lightExt = lightTheme.extension<TrStorybookThemeExtension>();
    final darkExt = darkTheme.extension<TrStorybookThemeExtension>();
    final lightStorybook = lightExt?.storybookTheme;
    final darkStorybook = darkExt?.storybookTheme;

    expect(lightExt, isNotNull);
    expect(darkExt, isNotNull);
    expect(lightStorybook, isNotNull);
    expect(darkStorybook, isNotNull);

    expect(
      lightStorybook!.panelBorderColor,
      equals(lightColors.outlineVariant),
    );
    expect(
      lightStorybook.chipSelectedBackgroundColor,
      equals(lightColors.primaryContainer),
    );
    expect(
      lightStorybook.chipUnselectedBackgroundColor,
      equals(lightColors.surface),
    );
    expect(lightStorybook.checkBackgroundColor, equals(lightColors.primary));
    expect(
      lightExt!.toolPanelTheme.backgroundColor,
      equals(lightColors.background),
    );

    expect(darkStorybook!.panelBorderColor, equals(darkColors.outlineVariant));
    expect(
      darkStorybook.chipSelectedBackgroundColor,
      equals(darkColors.primaryContainer),
    );
    expect(
      darkStorybook.chipUnselectedBackgroundColor,
      equals(darkColors.surface),
    );
    expect(darkStorybook.checkBackgroundColor, equals(darkColors.primary));
    expect(
      darkExt!.toolPanelTheme.backgroundColor,
      equals(darkColors.background),
    );
  });

  test('loadDividerStorybookPayload prepara temas em isolate, reutiliza cache e isola atributos', () async {
    resetDividerStorybookPayloadCache();

    final first = await loadDividerStorybookPayload();
    final second = await loadDividerStorybookPayload();

    expect(first.lightTheme.brightness, equals(Brightness.light));
    expect(first.darkTheme.brightness, equals(Brightness.dark));
    expect(identical(first.lightTheme, second.lightTheme), isTrue);
    expect(identical(first.darkTheme, second.darkTheme), isTrue);
    expect(identical(first.attributes, second.attributes), isFalse);
    expect(
      first.attributes.map((a) => a.name).toList(),
      equals(['axis', 'stylePreset', 'thickness', 'semanticsLabel']),
    );
  });

  testWidgets(
    'DividerPage exibe loading antes de apresentar a aba Storybook com tema do TrTheme',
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
          home: const DividerPage(initialTabId: 'storybook'),
        ),
      );

      // No primeiro frame, exibe o loading sem travar a renderização da aba.
      expect(find.byType(DividerStorybookPage), findsOneWidget);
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
      // Instância única do componente alvo no preview.
      expect(find.byType(TrDivider), findsOneWidget);
      expect(find.text('Notificações por e-mail'), findsOneWidget);

      final scope = tester.widget<StorybookThemeScope>(
        find.byType(StorybookThemeScope).last,
      );
      expect(
        scope.theme.panelBorderColor,
        equals(expectedColors.outlineVariant),
      );
      expect(scope.theme.checkBackgroundColor, equals(expectedColors.primary));
      expect(
        scope.theme.chipSelectedBackgroundColor,
        equals(expectedColors.primaryContainer),
      );
    },
  );

  testWidgets(
    'DividerStorybookPage alterna contextos de apresentação mantendo 1 TrDivider',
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
          home: const Scaffold(body: DividerStorybookPage()),
        ),
      );
      await _waitForStorybookLoaded(tester);

      // Contexto inicial: Configurações.
      expect(find.byType(TrDivider), findsOneWidget);
      expect(find.text('Notificações por e-mail'), findsOneWidget);

      // Contexto: Resumo financeiro (chip do seletor no preview).
      await tester.tap(find.text('Resumo financeiro').last);
      await tester.pumpAndSettle();
      expect(find.byType(TrDivider), findsOneWidget);
      expect(find.text('Resumo do pedido #4821'), findsOneWidget);

      // Contexto: Barra de métricas.
      await tester.tap(find.text('Barra de métricas'));
      await tester.pumpAndSettle();
      expect(find.byType(TrDivider), findsOneWidget);
      expect(find.text('128'), findsOneWidget);

      // Contexto: Isolado.
      await tester.tap(find.text('Isolado'));
      await tester.pumpAndSettle();
      expect(find.byType(TrDivider), findsOneWidget);
      expect(find.text('Seção superior'), findsOneWidget);
      expect(find.text('Seção inferior'), findsOneWidget);

      expect(errors, isEmpty);
    },
  );

  testWidgets(
    'DividerStorybookPage aplica cenários prontos e atualiza construtor e snippet',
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
          home: const Scaffold(body: DividerStorybookPage()),
        ),
      );
      await _waitForStorybookLoaded(tester);

      // Aplica cenário pronto "Métricas (vertical)".
      await tester.tap(find.text('Métricas (vertical)'));
      await tester.pumpAndSettle();

      final verticalDivider = tester.widget<TrDivider>(find.byType(TrDivider));
      expect(verticalDivider.axis, equals(Axis.vertical));
      expect(verticalDivider.semanticsLabel, isNull);
      expect(find.text('Ativos'), findsOneWidget);

      // Aplica cenário pronto "Alerta vertical" (semantics + style).
      await tester.tap(find.text('Alerta vertical'));
      await tester.pumpAndSettle();

      final alertDivider = tester.widget<TrDivider>(find.byType(TrDivider));
      expect(alertDivider.axis, equals(Axis.vertical));
      expect(alertDivider.semanticsLabel, equals('Separador de alerta'));
      expect(alertDivider.style, isNotNull);
      expect(alertDivider.style!.width, equals(2.0));

      // Verifica o snippet gerado pelo Storybook para o construtor nomeado.
      final storybookState = tester.state<Storybook<StatefulWidget>>(
        find.byWidgetPredicate(
          (w) => w.runtimeType.toString() == '_DividerStorybookContent',
        ),
      );
      // ignore: invalid_use_of_protected_member
      final snippet = storybookState.updatePreviewCode(
        storybookState.attributes,
        selectedConstructor: storybookState.selectedConstructor,
      );
      expect(snippet, contains('TrDivider.vertical('));
      expect(snippet, contains('Separador de alerta'));

      // Cenário de borda: semanticsLabel vazio e thickness nulo.
      final semanticsAttr = storybookState.attributes.firstWhere(
        (a) => a.name == 'semanticsLabel',
      );
      semanticsAttr.selectedValue = VariableOption(value: '');
      final thicknessAttr = storybookState.attributes.firstWhere(
        (a) => a.name == 'thickness',
      );
      thicknessAttr.selectedValue = VariableOption(value: null);
      // ignore: invalid_use_of_protected_member
      storybookState.setState(() {});
      await tester.pumpAndSettle();

      final edgeDivider = tester.widget<TrDivider>(find.byType(TrDivider));
      expect(edgeDivider.semanticsLabel, isNull);
      expect(errors, isEmpty);
    },
  );

  testWidgets(
    'DividerStorybookPage exibe erro ao falhar carregamento e permite tentar novamente',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final completer = Completer<DividerStorybookPayload>();
      var attempts = 0;

      Future<DividerStorybookPayload> fakeLoader() {
        attempts++;
        if (attempts == 1) {
          return Future<DividerStorybookPayload>.error(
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
          home: Scaffold(body: DividerStorybookPage(payloadLoader: fakeLoader)),
        ),
      );

      // Loading inicial visível.
      expect(find.byType(TrProgress), findsOneWidget);

      // Dispara o postFrameCallback e resolve o erro da 1ª tentativa.
      await tester.pump();
      await tester.pump();

      expect(
        find.text('Não foi possível carregar o Storybook.'),
        findsOneWidget,
      );
      expect(find.text('Tentar novamente'), findsOneWidget);

      // Toca em tentar novamente e verifica retorno ao estado de loading.
      await tester.tap(find.text('Tentar novamente'));
      await tester.pump();

      expect(find.byType(TrProgress), findsOneWidget);

      // Completa a 2ª tentativa com o payload real.
      final payload = await tester.runAsync(loadDividerStorybookPayload);
      completer.complete(payload!);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(tester.takeException(), isNull);
      expect(find.byType(TrDivider), findsOneWidget);
      expect(find.text('Notificações por e-mail'), findsOneWidget);
    },
  );
}
