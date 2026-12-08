import 'dart:ui' show Tristate;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';
import 'package:trama_ui_example/presentation/widgets/theme_selector_button.dart';
import 'package:trama_ui_example/shell_page.dart';
import 'package:trama_ui_example/theme/catalog_theme_preset.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('ThemeSelectorButton', () {
    testWidgets(
      'CT-001: abre popover com os 4 temas, seleciona outro preservando ThemeMode e fecha',
      (tester) async {
        final selectedCalls = <CatalogThemeId>[];
        final editorialPreset = catalogThemePresetById(
          CatalogThemeId.editorial,
        );

        await tester.pumpWidget(
          MaterialApp(
            theme: TrTheme.light(),
            darkTheme: TrTheme.dark(),
            themeMode: ThemeMode.dark,
            home: Scaffold(
              body: Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: ThemeSelectorButton(
                    selectedTheme: CatalogThemeId.tramaDefault,
                    onThemeSelected: selectedCalls.add,
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byType(ThemeSelectorButton));
        await tester.pumpAndSettle();

        for (final preset in catalogThemePresets) {
          expect(
            find.byKey(ValueKey<String>('theme_option_${preset.id.name}')),
            findsOneWidget,
          );
          expect(find.text(preset.name), findsWidgets);
          expect(find.text(preset.description), findsOneWidget);
        }

        await tester.tap(
          find.byKey(const ValueKey<String>('theme_option_editorial')),
        );
        await tester.pumpAndSettle();

        expect(selectedCalls, <CatalogThemeId>[CatalogThemeId.editorial]);
        expect(find.text(editorialPreset.description), findsNothing);

        final buttonContext = tester.element(find.byType(ThemeSelectorButton));
        expect(Theme.of(buttonContext).brightness, Brightness.dark);
      },
    );

    testWidgets(
      'CT-002: pressionar Escape ou tocar fora fecha popover sem alterar tema',
      (tester) async {
        final selectedCalls = <CatalogThemeId>[];
        final editorialPreset = catalogThemePresetById(
          CatalogThemeId.editorial,
        );

        await tester.pumpWidget(
          MaterialApp(
            theme: TrTheme.light(),
            home: Scaffold(
              body: SizedBox.expand(
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: ThemeSelectorButton(
                      selectedTheme: CatalogThemeId.corporate,
                      onThemeSelected: selectedCalls.add,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // 1. Fechar via Escape
        await tester.tap(find.byType(ThemeSelectorButton));
        await tester.pumpAndSettle();
        expect(find.text(editorialPreset.description), findsOneWidget);

        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();

        expect(find.text(editorialPreset.description), findsNothing);
        expect(selectedCalls, isEmpty);

        // 2. Reabrir e fechar via tap fora
        await tester.tap(find.byType(ThemeSelectorButton));
        await tester.pumpAndSettle();
        expect(find.text(editorialPreset.description), findsOneWidget);

        await tester.tapAt(const Offset(10, 500));
        await tester.pumpAndSettle();

        expect(find.text(editorialPreset.description), findsNothing);
        expect(selectedCalls, isEmpty);
      },
    );

    testWidgets(
      'CT-003: DocumentationShellPage renderiza ThemeSelectorButton ao lado do toggle claro/escuro sem overflow em 360px e 1440px',
      (tester) async {
        addTearDown(tester.view.reset);
        tester.view.devicePixelRatio = 1.0;

        for (final size in const <Size>[Size(360, 800), Size(1440, 900)]) {
          tester.view.physicalSize = size;

          await tester.pumpWidget(
            MaterialApp(
              theme: TrTheme.light(),
              home: DocumentationShellPage(
                themeMode: ThemeMode.light,
                onThemeModeChanged: () {},
                selectedTheme: CatalogThemeId.tramaDefault,
                onThemeSelected: (_) {},
                child: const SizedBox.expand(),
              ),
            ),
          );
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);

          final selectorFinder = find.byType(ThemeSelectorButton);
          final toggleFinder = find.byTooltip(
            'Tema claro - Clique para escuro',
          );

          expect(selectorFinder, findsOneWidget);
          expect(toggleFinder, findsOneWidget);
          expect(tester.getRect(selectorFinder).bottom, lessThanOrEqualTo(52));
          expect(tester.getRect(toggleFinder).bottom, lessThanOrEqualTo(52));
        }
      },
    );

    testWidgets(
      'CT-004: header do DocumentationShellPage em largura estreita (320px) não gera RenderFlex overflow',
      (tester) async {
        addTearDown(tester.view.reset);
        tester.view.devicePixelRatio = 1.0;
        tester.view.physicalSize = const Size(320, 800);

        await tester.pumpWidget(
          MaterialApp(
            theme: TrTheme.light(),
            home: DocumentationShellPage(
              themeMode: ThemeMode.light,
              onThemeModeChanged: () {},
              selectedTheme: CatalogThemeId.organic,
              onThemeSelected: (_) {},
              child: const SizedBox.expand(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.byType(ThemeSelectorButton), findsOneWidget);
      },
    );

    testWidgets(
      'CT-005: ThemeSelectorButton e popover expõem Tooltip e Semantics com tema ativo e isSelected',
      (tester) async {
        final handle = tester.ensureSemantics();
        try {
          final organicPreset = catalogThemePresetById(CatalogThemeId.organic);

          await tester.pumpWidget(
            MaterialApp(
              theme: TrTheme.light(),
              home: Scaffold(
                body: Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: ThemeSelectorButton(
                      selectedTheme: CatalogThemeId.organic,
                      onThemeSelected: (_) {},
                    ),
                  ),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          final tooltip = tester.widget<Tooltip>(find.byType(Tooltip));
          expect(tooltip.message, contains(organicPreset.name));

          final buttonSemantics = tester.getSemantics(
            find.descendant(
              of: find.byType(ThemeSelectorButton),
              matching: find.byType(TrTappable),
            ),
          );
          expect(buttonSemantics.label, contains(organicPreset.name));

          await tester.tap(find.byType(ThemeSelectorButton));
          await tester.pumpAndSettle();

          final organicSemantics = tester.getSemantics(
            find.byKey(const ValueKey<String>('theme_option_organic')),
          );
          expect(
            organicSemantics.flagsCollection.isSelected,
            Tristate.isTrue,
          );
        } finally {
          handle.dispose();
        }
      },
    );

    testWidgets(
      'CT-006: opções não selecionadas no popover têm SemanticsFlag.isSelected == false',
      (tester) async {
        final handle = tester.ensureSemantics();
        try {
          await tester.pumpWidget(
            MaterialApp(
              theme: TrTheme.light(),
              home: Scaffold(
                body: Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: ThemeSelectorButton(
                      selectedTheme: CatalogThemeId.organic,
                      onThemeSelected: (_) {},
                    ),
                  ),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          await tester.tap(find.byType(ThemeSelectorButton));
          await tester.pumpAndSettle();

          var selectedCount = 0;
          for (final preset in catalogThemePresets) {
            final node = tester.getSemantics(
              find.byKey(ValueKey<String>('theme_option_${preset.id.name}')),
            );
            final isSelected =
                node.flagsCollection.isSelected == Tristate.isTrue;
            if (isSelected) {
              selectedCount++;
            }
            if (preset.id == CatalogThemeId.organic) {
              expect(isSelected, isTrue);
            } else {
              expect(isSelected, isFalse);
            }
          }

          expect(selectedCount, 1);
        } finally {
          handle.dispose();
        }
      },
    );
  });
}
