import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/pages/specialized/tr_table/tabs/tr_table_storybook.dart';
import 'package:trama_ui_example/presentation/pages/specialized/tr_table/tr_table_page.dart';
import 'package:trama_ui_example/presentation/widgets/storybook_preview_support.dart';
import 'package:trama_ui_example/theme/storybook_theme_config.dart';

Future<void> _waitForStorybookLoaded(WidgetTester tester) async {
  await tester.runAsync(() async {
    for (var i = 0; i < 40; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 50));
      if (find.byType(TrTable<Map<String, String>>).evaluate().isNotEmpty) {
        break;
      }
      await tester.pump();
    }
  });
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
}

Widget _wrapPage(Widget child, {ThemeMode themeMode = ThemeMode.light}) {
  return MaterialApp(
    theme: TrStorybookThemeConfig.applyTo(TrTheme.light()),
    darkTheme: TrStorybookThemeConfig.applyTo(TrTheme.dark()),
    themeMode: themeMode,
    home: child,
  );
}

void main() {
  test(
    'loadTrTableStorybookPayload prepara temas e atributos esperados',
    () async {
      resetTrTableStorybookPayloadCache();

      final first = await loadTrTableStorybookPayload();
      final second = await loadTrTableStorybookPayload();

      expect(first.lightTheme.brightness, equals(Brightness.light));
      expect(first.darkTheme.brightness, equals(Brightness.dark));
      expect(identical(first.lightTheme, second.lightTheme), isTrue);
      expect(identical(first.darkTheme, second.darkTheme), isTrue);
      expect(identical(first.attributes, second.attributes), isFalse);
      expect(
        first.attributes.map((a) => a.name).toList(),
        equals([
          'responsive',
          'compactBreakpoint',
          'caption',
          'showFooter',
          'clickableRows',
          'dataState',
          'stylePreset',
          'semanticLabel',
        ]),
      );
    },
  );

  testWidgets(
    'TrTablePage renderiza abas documentais em tema claro e escuro sem exceções',
    (tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      for (final mode in <ThemeMode>[ThemeMode.light, ThemeMode.dark]) {
        for (final tabId in <String>[
          'overview',
          'variants',
          'code',
          'accessibility',
        ]) {
          await tester.pumpWidget(
            _wrapPage(TrTablePage(initialTabId: tabId), themeMode: mode),
          );
          await tester.pumpAndSettle();

          expect(
            tester.takeException(),
            isNull,
            reason: 'Exceção na aba $tabId (${mode.name})',
          );
        }
      }
    },
  );

  testWidgets(
    'abas documentais do TrTable não estouram em largura estreita (360px)',
    (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      for (final tabId in <String>[
        'overview',
        'variants',
        'code',
        'accessibility',
      ]) {
        await tester.pumpWidget(_wrapPage(TrTablePage(initialTabId: tabId)));
        await tester.pumpAndSettle();

        expect(
          tester.takeException(),
          isNull,
          reason: 'Overflow/exceção na aba $tabId em largura estreita',
        );
      }
    },
  );

  testWidgets(
    'TrTableStorybookPage alterna contextos mantendo 1 TrTable e aplica cenário pronto',
    (tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _wrapPage(const Scaffold(body: TrTableStorybookPage())),
      );
      await _waitForStorybookLoaded(tester);

      expect(find.byType(TrTableStorybookPage), findsOneWidget);
      expect(find.byType(TrTable<Map<String, String>>), findsOneWidget);
      expect(find.text('Pedidos recentes'), findsWidgets);

      StorybookOptionChip contextChip(String label) {
        return tester.widget<StorybookOptionChip>(
          find.byWidgetPredicate(
            (widget) => widget is StorybookOptionChip && widget.label == label,
          ),
        );
      }

      contextChip('Catálogo').onTap();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.byType(TrTable<Map<String, String>>), findsOneWidget);
      final catalogTable = tester.widget<TrTable<Map<String, String>>>(
        find.byType(TrTable<Map<String, String>>),
      );
      expect(catalogTable.responsive, equals(TrTableResponsive.scroll));
      expect(find.text('Notebook Pro 15"'), findsOneWidget);

      contextChip('Financeiro').onTap();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.byType(TrTable<Map<String, String>>), findsOneWidget);

      contextChip('Isolado').onTap();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.byType(TrTable<Map<String, String>>), findsOneWidget);

      final preset = tester.widget<StorybookPresetChip>(
        find.byWidgetPredicate(
          (widget) =>
              widget is StorybookPresetChip && widget.label == 'Sem resultados',
        ),
      );
      preset.onTap();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));

      final emptyTable = tester.widget<TrTable<Map<String, String>>>(
        find.byType(TrTable<Map<String, String>>),
      );
      expect(emptyTable.rows, isEmpty);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('TrTableStorybookPage exibe erro e permite tentar novamente', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final completer = Completer<TrTableStorybookPayload>();
    var attempts = 0;

    Future<TrTableStorybookPayload> fakeLoader() {
      attempts++;
      if (attempts == 1) {
        return Future<TrTableStorybookPayload>.error(
          StateError('Falha simulada na isolate'),
        );
      }
      return completer.future;
    }

    await tester.pumpWidget(
      _wrapPage(
        Scaffold(body: TrTableStorybookPage(payloadLoader: fakeLoader)),
      ),
    );

    expect(find.byType(TrProgress), findsOneWidget);

    await tester.pump();
    await tester.pump();

    expect(find.text('Não foi possível carregar o Storybook.'), findsOneWidget);

    await tester.tap(find.text('Tentar novamente'));
    await tester.pump();
    expect(find.byType(TrProgress), findsOneWidget);

    final payload = await tester.runAsync(loadTrTableStorybookPayload);
    completer.complete(payload!);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(tester.takeException(), isNull);
    expect(find.byType(TrTable<Map<String, String>>), findsOneWidget);
  });
}
