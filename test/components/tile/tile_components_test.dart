import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  group('Tile family styles (inherit, copyWith, lerp)', () {
    test('os 4 estilos derivam cores distintas entre TrTheme.light() e TrTheme.dark() e suportam copyWith/lerp', () {
      final lightTheme = TrTheme.light().extension<TrTheme>()!;
      final darkTheme = TrTheme.dark().extension<TrTheme>()!;

      final tileLight = TrTileStyle.inherit(lightTheme);
      final tileDark = TrTileStyle.inherit(darkTheme);
      expect(tileLight.backgroundColor, isNot(tileDark.backgroundColor));
      expect(tileLight.borderColor, isNot(tileDark.borderColor));
      expect(tileLight.copyWith(minHeight: 60).minHeight, 60);
      expect(
        TrTileStyle.lerp(tileLight, tileDark, 0.5).backgroundColor,
        Color.lerp(tileLight.backgroundColor, tileDark.backgroundColor, 0.5),
      );

      final groupLight = TrTileGroupStyle.inherit(lightTheme);
      final groupDark = TrTileGroupStyle.inherit(darkTheme);
      expect(groupLight.backgroundColor, isNot(groupDark.backgroundColor));
      expect(groupLight.copyWith(borderWidth: 2).borderWidth, 2);
      expect(
        TrTileGroupStyle.lerp(groupLight, groupDark, 0.5).borderColor,
        Color.lerp(groupLight.borderColor, groupDark.borderColor, 0.5),
      );

      final selectGroupLight = TrSelectTileGroupStyle.inherit(lightTheme);
      final selectGroupDark = TrSelectTileGroupStyle.inherit(darkTheme);
      expect(
        selectGroupLight.tileGroupStyle.backgroundColor,
        isNot(selectGroupDark.tileGroupStyle.backgroundColor),
      );
      expect(selectGroupLight.copyWith(checkIconSize: 22).checkIconSize, 22);
      expect(
        TrSelectTileGroupStyle.lerp(
          selectGroupLight,
          selectGroupDark,
          0.5,
        ).checkIconColor,
        Color.lerp(
          selectGroupLight.checkIconColor,
          selectGroupDark.checkIconColor,
          0.5,
        ),
      );

      final menuLight = TrSelectMenuTileStyle.inherit(lightTheme);
      final menuDark = TrSelectMenuTileStyle.inherit(darkTheme);
      expect(
        menuLight.tileStyle.backgroundColor,
        isNot(menuDark.tileStyle.backgroundColor),
      );
      expect(menuLight.copyWith(chevronSize: 20).chevronSize, 20);
      expect(
        TrSelectMenuTileStyle.lerp(menuLight, menuDark, 0.5).chevronColor,
        Color.lerp(menuLight.chevronColor, menuDark.chevronColor, 0.5),
      );
    });
  });

  group('CT-041 — Interação, divisores, seleção, menu popover e tema', () {
    testWidgets(
      'CT-041: TrTile dispara onPress, TrTileGroup renderiza N-1 divisores, TrSelectTileGroup atualiza seleção única/múltipla com Semantics, TrSelectMenuTile seleciona via TrPopoverMenu e reage a TrTheme.dark()',
      (tester) async {
        final semanticsHandle = tester.ensureSemantics();
        try {
          var tileTaps = 0;
          final singleController = TrSelectTileGroupController<String>.radio(
            initialValue: 'Claro',
          );
          final multiController = TrSelectTileGroupController<String>.multi();
          addTearDown(singleController.dispose);
          addTearDown(multiController.dispose);

          String? selectedMenuValue = 'Português';

          Widget buildContent(ThemeMode themeMode) {
            return buildTestApp(
              themeMode: themeMode,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    TrTile(
                      title: const Text('Notificações'),
                      onPress: () => tileTaps++,
                    ),
                    const SizedBox(height: 12),
                    const TrTileGroup(
                      children: <Widget>[
                        TrTile(title: Text('Perfil')),
                        TrTile(title: Text('Segurança')),
                        TrTile(title: Text('Privacidade')),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TrSelectTileGroup<String>(
                      controller: singleController,
                      children: const <TrSelectTile<String>>[
                        TrSelectTile<String>(
                          value: 'Claro',
                          title: Text('Claro'),
                        ),
                        TrSelectTile<String>(
                          value: 'Escuro',
                          title: Text('Escuro'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TrSelectTileGroup<String>(
                      controller: multiController,
                      children: const <TrSelectTile<String>>[
                        TrSelectTile<String>(
                          value: 'Wi-Fi',
                          title: Text('Wi-Fi'),
                        ),
                        TrSelectTile<String>(
                          value: 'Bluetooth',
                          title: Text('Bluetooth'),
                        ),
                        TrSelectTile<String>(value: 'NFC', title: Text('NFC')),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TrSelectMenuTile<String>(
                      title: const Text('Idioma'),
                      initialValue: 'Português',
                      onChange: (value) => selectedMenuValue = value,
                      options: const <TrSelectMenuTileOption<String>>[
                        TrSelectMenuTileOption<String>(
                          value: 'Português',
                          title: Text('Português'),
                        ),
                        TrSelectMenuTileOption<String>(
                          value: 'Inglês',
                          title: Text('Inglês'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }

          await tester.pumpWidget(buildContent(ThemeMode.light));
          await tester.pumpAndSettle();

          // 1. TrTile tap
          await tester.tap(find.text('Notificações'));
          await tester.pumpAndSettle();
          expect(tileTaps, 1);

          // 2. TrTileGroup renders 3 titles and exactly N - 1 = 2 dividers
          final groupFinder = find.byType(TrTileGroup).first;
          expect(find.text('Perfil'), findsOneWidget);
          expect(find.text('Segurança'), findsOneWidget);
          expect(find.text('Privacidade'), findsOneWidget);
          expect(
            find.descendant(of: groupFinder, matching: find.byType(TrDivider)),
            findsNWidgets(2),
          );

          // 3. Single selection TrSelectTileGroup: {'Claro'} -> {'Escuro'}
          expect(singleController.value, equals(<String>{'Claro'}));
          await tester.tap(find.text('Escuro'));
          await tester.pumpAndSettle();
          expect(singleController.value, equals(<String>{'Escuro'}));

          // 4. Multi selection TrSelectTileGroup: {'Wi-Fi', 'Bluetooth'} + Semantics
          await tester.tap(find.text('Wi-Fi'));
          await tester.pumpAndSettle();
          await tester.tap(find.text('Bluetooth'));
          await tester.pumpAndSettle();
          expect(multiController.value, equals(<String>{'Wi-Fi', 'Bluetooth'}));

          final wifiSemantics = tester.getSemantics(find.text('Wi-Fi'));
          final bluetoothSemantics = tester.getSemantics(
            find.text('Bluetooth'),
          );
          bool hasSelectedOrChecked(SemanticsData data) {
            // ignore: deprecated_member_use
            return data.hasFlag(SemanticsFlag.isSelected) ||
                // ignore: deprecated_member_use
                data.hasFlag(SemanticsFlag.isChecked);
          }

          expect(
            hasSelectedOrChecked(wifiSemantics.getSemanticsData()),
            isTrue,
          );
          expect(
            hasSelectedOrChecked(bluetoothSemantics.getSemanticsData()),
            isTrue,
          );

          // 5. TrSelectMenuTile opens TrPopoverMenu, selects 'Inglês', and closes
          expect(find.text('Inglês'), findsNothing);
          await tester.tap(find.text('Idioma'));
          await tester.pumpAndSettle();
          expect(find.text('Inglês'), findsOneWidget);

          await tester.tap(find.text('Inglês'));
          await tester.pumpAndSettle();
          expect(selectedMenuValue, 'Inglês');
          // After closing popover, 'Inglês' appears only once (in tile details)
          expect(find.text('Inglês'), findsOneWidget);

          // 6. Rebuild with TrTheme.dark() and verify no exceptions + distinct colors
          final lightStyle = TrTileStyle.inherit(
            TrTheme.light().extension<TrTheme>()!,
          );
          final darkStyle = TrTileStyle.inherit(
            TrTheme.dark().extension<TrTheme>()!,
          );
          await tester.pumpWidget(buildContent(ThemeMode.dark));
          await tester.pumpAndSettle();
          expect(darkStyle.backgroundColor, isNot(lightStyle.backgroundColor));
          expect(darkStyle.borderColor, isNot(lightStyle.borderColor));
          expect(tester.takeException(), isNull);
        } finally {
          semanticsHandle.dispose();
        }
      },
    );
  });

  group('CT-042 — Bloqueio de desabilitados e TrTileGroup vazio', () {
    testWidgets(
      'CT-042: TrTile desabilitado ignora clique e não tem isEnabled, TrSelectTileGroup bloqueia item desabilitado e TrTileGroup vazio renderiza com 0 divisores',
      (tester) async {
        final semanticsHandle = tester.ensureSemantics();
        try {
          var disabledTaps = 0;
          var selectChanges = 0;
          final controller = TrSelectTileGroupController<String>.radio(
            initialValue: 'Padrão',
          );
          addTearDown(controller.dispose);

          await tester.pumpWidget(
            buildTestApp(
              themeMode: ThemeMode.light,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  TrTile(
                    title: const Text('Conta bloqueada'),
                    enabled: false,
                    onPress: () => disabledTaps++,
                  ),
                  const SizedBox(height: 12),
                  TrSelectTileGroup<String>(
                    controller: controller,
                    onChange: (_) => selectChanges++,
                    children: const <TrSelectTile<String>>[
                      TrSelectTile<String>(
                        value: 'Padrão',
                        title: Text('Padrão'),
                      ),
                      TrSelectTile<String>(
                        value: 'Corporativo',
                        title: Text('Corporativo'),
                        enabled: false,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const TrTileGroup(children: <Widget>[]),
                ],
              ),
            ),
          );
          await tester.pumpAndSettle();

          // 1. Disabled TrTile ignores taps and lacks SemanticsFlag.isEnabled
          await tester.tap(find.text('Conta bloqueada'));
          await tester.pumpAndSettle();
          expect(disabledTaps, 0);

          final disabledNode = tester.getSemantics(
            find.text('Conta bloqueada'),
          );
          expect(
            disabledNode
                .getSemanticsData()
                .flagsCollection
                .isEnabled
                .toBoolOrNull(),
            isFalse,
          );

          // 2. Disabled option in TrSelectTileGroup does not trigger onChange
          await tester.tap(find.text('Corporativo'));
          await tester.pumpAndSettle();
          expect(selectChanges, 0);
          expect(controller.value, equals(<String>{'Padrão'}));

          // 3. Empty TrTileGroup renders safely with 0 dividers and no exception
          final emptyGroupFinder = find.byWidgetPredicate(
            (w) => w is TrTileGroup && w.children.isEmpty,
          );
          expect(emptyGroupFinder, findsOneWidget);
          expect(
            find.descendant(
              of: emptyGroupFinder,
              matching: find.byType(TrDivider),
            ),
            findsNothing,
          );
          expect(tester.takeException(), isNull);
        } finally {
          semanticsHandle.dispose();
        }
      },
    );
  });
}
