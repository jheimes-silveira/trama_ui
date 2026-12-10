// ignore_for_file: implementation_imports

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/src/components/button/button.dart';
import 'package:trama_ui/trama_ui.dart' hide TrButton, TrButtonVariant;

import '../../helpers/test_app.dart';

void main() {
  group('Form Base Styles — inherit, copyWith e lerp (light/dark)', () {
    test('todos os 7 estilos herdam TrTheme.light()/dark() e suportam copyWith/lerp', () {
      final lightTheme = TrTheme.light().extension<TrTheme>()!;
      final darkTheme = TrTheme.dark().extension<TrTheme>()!;

      // 1. TrLabelStyle
      final labelLight = TrLabelStyle.inherit(lightTheme);
      final labelDark = TrLabelStyle.inherit(darkTheme);
      expect(labelLight.errorTextStyle.color, lightTheme.colors.error);
      expect(labelDark.errorTextStyle.color, darkTheme.colors.error);
      expect(labelLight.copyWith(labelSpacing: 12.0).labelSpacing, 12.0);
      expect(
        TrLabelStyle.lerp(labelLight, labelDark, 0.5).errorTextStyle.color,
        Color.lerp(lightTheme.colors.error, darkTheme.colors.error, 0.5),
      );

      // 2. TrButtonStyle
      final buttonLight = TrButtonStyle.inherit(lightTheme);
      final buttonDark = TrButtonStyle.inherit(darkTheme);
      expect(buttonLight.backgroundColor, lightTheme.colors.primary);
      expect(buttonDark.backgroundColor, darkTheme.colors.primary);
      expect(buttonLight.copyWith(minHeight: 52.0).minHeight, 52.0);
      expect(
        TrButtonStyle.lerp(buttonLight, buttonDark, 0.5).backgroundColor,
        Color.lerp(lightTheme.colors.primary, darkTheme.colors.primary, 0.5),
      );

      // 3. TrCheckboxStyle
      final checkboxLight = TrCheckboxStyle.inherit(lightTheme);
      final checkboxDark = TrCheckboxStyle.inherit(darkTheme);
      expect(checkboxLight.checkedBackgroundColor, lightTheme.colors.primary);
      expect(checkboxDark.checkedBackgroundColor, darkTheme.colors.primary);
      expect(checkboxLight.copyWith(size: 24.0).size, 24.0);
      expect(
        TrCheckboxStyle.lerp(checkboxLight, checkboxDark, 0.5).size,
        checkboxLight.size,
      );

      // 4. TrRadioStyle
      final radioLight = TrRadioStyle.inherit(lightTheme);
      final radioDark = TrRadioStyle.inherit(darkTheme);
      expect(radioLight.selectedBorderColor, lightTheme.colors.primary);
      expect(radioDark.selectedBorderColor, darkTheme.colors.primary);
      expect(radioLight.copyWith(size: 24.0).size, 24.0);
      expect(
        TrRadioStyle.lerp(radioLight, radioDark, 0.5).dotColor,
        Color.lerp(lightTheme.colors.primary, darkTheme.colors.primary, 0.5),
      );

      // 5. TrSwitchStyle
      final switchLight = TrSwitchStyle.inherit(lightTheme);
      final switchDark = TrSwitchStyle.inherit(darkTheme);
      expect(switchLight.activeTrackColor, lightTheme.colors.primary);
      expect(switchDark.activeTrackColor, darkTheme.colors.primary);
      expect(switchLight.copyWith(trackWidth: 52.0).trackWidth, 52.0);
      expect(
        TrSwitchStyle.lerp(switchLight, switchDark, 0.5).activeTrackColor,
        Color.lerp(lightTheme.colors.primary, darkTheme.colors.primary, 0.5),
      );

      // 6. TrSliderStyle
      final sliderLight = TrSliderStyle.inherit(lightTheme);
      final sliderDark = TrSliderStyle.inherit(darkTheme);
      expect(sliderLight.activeTrackColor, lightTheme.colors.primary);
      expect(sliderDark.activeTrackColor, darkTheme.colors.primary);
      expect(sliderLight.copyWith(trackHeight: 8.0).trackHeight, 8.0);
      expect(
        TrSliderStyle.lerp(sliderLight, sliderDark, 0.5).activeTrackColor,
        Color.lerp(lightTheme.colors.primary, darkTheme.colors.primary, 0.5),
      );

      // 7. TrOtpFieldStyle
      final otpLight = TrOtpFieldStyle.inherit(lightTheme);
      final otpDark = TrOtpFieldStyle.inherit(darkTheme);
      expect(otpLight.focusedBorderColor, lightTheme.colors.primary);
      expect(otpDark.focusedBorderColor, darkTheme.colors.primary);
      expect(otpLight.copyWith(boxWidth: 50.0).boxWidth, 50.0);
      expect(
        TrOtpFieldStyle.lerp(otpLight, otpDark, 0.5).focusedBorderColor,
        Color.lerp(lightTheme.colors.primary, darkTheme.colors.primary, 0.5),
      );
    });
  });

  group(
    'CT-043 — Interações primárias dos 7 controles Form Base e TrLegacyButton',
    () {
      testWidgets(
        'variantes e isLoading de TrButton + TrLegacyButton funcional',
        (tester) async {
          final variants = <TrButtonVariant>[
            TrButtonVariant.primary,
            TrButtonVariant.secondary,
            TrButtonVariant.destructive,
            TrButtonVariant.outline,
            TrButtonVariant.ghost,
          ];
          final counts = <TrButtonVariant, int>{for (final v in variants) v: 0};
          var legacyTaps = 0;
          var iconTaps = 0;

          await tester.pumpWidget(
            buildTestApp(
              child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    for (final v in variants)
                      TrButton(
                        label: 'btn-${v.name}',
                        variant: v,
                        onPressed: () => counts[v] = (counts[v] ?? 0) + 1,
                      ),
                    TrButton(
                      label: 'btn-loading',
                      isLoading: true,
                      onPressed: () {},
                    ),
                    TrButton.icon(
                      semanticsLabel: 'btn-icon',
                      onPressed: () => iconTaps++,
                      child: const Icon(Icons.add),
                    ),
                    // ignore: deprecated_member_use_from_same_package
                    TrLegacyButton(
                      label: 'btn-legacy',
                      onPressed: () => legacyTaps++,
                    ),
                  ],
                ),
              ),
            ),
          );

          for (final v in variants) {
            await tester.tap(find.text('btn-${v.name}'));
            await tester.pump();
            expect(
              counts[v],
              1,
              reason: 'Variante ${v.name} deve incrementar contador em 1',
            );
          }

          expect(find.byType(TrProgress), findsOneWidget);

          await tester.tap(find.byIcon(Icons.add));
          await tester.pump();
          expect(iconTaps, 1);

          await tester.tap(find.text('btn-legacy'));
          await tester.pump();
          expect(legacyTaps, 1);

          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'TrLabel nos estados normal, error e disabled com cores semânticas',
        (tester) async {
          final lightColors = TrColors.light();

          await tester.pumpWidget(
            buildTestApp(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const <Widget>[
                  TrLabel(
                    label: Text('Campo normal'),
                    description: Text('Descrição normal'),
                    child: SizedBox(height: 16),
                  ),
                  TrLabel(
                    state: TrLabelState.error,
                    label: Text('Campo com erro'),
                    error: Text('Campo obrigatório'),
                    child: SizedBox(height: 16),
                  ),
                  TrLabel(
                    state: TrLabelState.disabled,
                    label: Text('Campo desabilitado'),
                    description: Text('Descrição desabilitada'),
                    child: SizedBox(height: 16),
                  ),
                ],
              ),
            ),
          );

          expect(find.text('Campo obrigatório'), findsOneWidget);

          final errorDefaultTextStyle = tester.widget<DefaultTextStyle>(
            find
                .ancestor(
                  of: find.text('Campo obrigatório'),
                  matching: find.byType(DefaultTextStyle),
                )
                .first,
          );
          expect(errorDefaultTextStyle.style.color, lightColors.error);

          final disabledDefaultTextStyle = tester.widget<DefaultTextStyle>(
            find
                .ancestor(
                  of: find.text('Campo desabilitado'),
                  matching: find.byType(DefaultTextStyle),
                )
                .first,
          );
          expect(disabledDefaultTextStyle.style.color, lightColors.disabled);
          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'alternância de TrCheckbox, TrSwitch e TrRadio atualiza estado e Semantics',
        (tester) async {
          final semantics = tester.ensureSemantics();

          var checkboxValue = false;
          var switchValue = false;
          var radioValue = 'pix';

          await tester.pumpWidget(
            buildTestApp(
              child: StatefulBuilder(
                builder: (context, setState) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      TrCheckbox(
                        value: checkboxValue,
                        semanticsLabel: 'aceitar-termos',
                        label: const Text('Aceitar termos'),
                        onChanged: (next) =>
                            setState(() => checkboxValue = next),
                      ),
                      TrSwitch(
                        value: switchValue,
                        semanticsLabel: 'ativar-notificacoes',
                        label: const Text('Notificações'),
                        onChanged: (next) => setState(() => switchValue = next),
                      ),
                      TrRadio<String>(
                        value: 'pix',
                        groupValue: radioValue,
                        semanticsLabel: 'opcao-pix',
                        label: const Text('Pix'),
                        onChanged: (next) => setState(() => radioValue = next),
                      ),
                      TrRadio<String>(
                        value: 'boleto',
                        groupValue: radioValue,
                        semanticsLabel: 'opcao-boleto',
                        label: const Text('Boleto'),
                        onChanged: (next) => setState(() => radioValue = next),
                      ),
                    ],
                  );
                },
              ),
            ),
          );

          await tester.tap(find.text('Aceitar termos'));
          await tester.pumpAndSettle();
          expect(checkboxValue, isTrue);
          expect(
            tester.getSemantics(find.byType(TrCheckbox)),
            matchesSemantics(
              hasCheckedState: true,
              isChecked: true,
              hasEnabledState: true,
              isEnabled: true,
            ),
          );

          await tester.tap(find.text('Notificações'));
          await tester.pumpAndSettle();
          expect(switchValue, isTrue);
          expect(
            tester.getSemantics(find.byType(TrSwitch)),
            matchesSemantics(
              hasToggledState: true,
              isToggled: true,
              hasEnabledState: true,
              isEnabled: true,
            ),
          );

          await tester.tap(find.text('Boleto'));
          await tester.pumpAndSettle();
          expect(radioValue, 'boleto');
          expect(
            tester.getSemantics(
              find.byWidgetPredicate(
                (w) => w is TrRadio<String> && w.value == 'boleto',
              ),
            ),
            matchesSemantics(
              hasSelectedState: true,
              isSelected: true,
              isInMutuallyExclusiveGroup: true,
              hasEnabledState: true,
              isEnabled: true,
            ),
          );

          semantics.dispose();
          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'arraste de TrSlider aumenta valor monotonicamente em (20.0..100.0] e suporta teclado',
        (tester) async {
          final controller = TrSliderController(
            value: 20.0,
            min: 0.0,
            max: 100.0,
            step: 5.0,
          );
          addTearDown(controller.dispose);

          await tester.pumpWidget(
            buildTestApp(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: SizedBox(
                  width: 300,
                  child: TrSlider(
                    controller: controller,
                    marks: const <double>[0, 25, 50, 75, 100],
                  ),
                ),
              ),
            ),
          );

          await tester.drag(find.byType(TrSlider), const Offset(120, 0));
          await tester.pump();

          expect(controller.value, greaterThan(20.0));
          expect(controller.value, lessThanOrEqualTo(100.0));

          final afterDrag = controller.value;
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
          await tester.pump();
          expect(controller.value, greaterThanOrEqualTo(afterDrag));
          expect(controller.value, lessThanOrEqualTo(100.0));

          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'colagem completa em TrOtpField distribui 6 dígitos e dispara onCompleted uma vez',
        (tester) async {
          final completedCodes = <String>[];

          await tester.pumpWidget(
            buildTestApp(
              child: TrOtpField(length: 6, onCompleted: completedCodes.add),
            ),
          );

          final fields = find.byType(TextField);
          expect(fields, findsNWidgets(6));

          await tester.enterText(fields.first, '593812');
          await tester.pump();

          const expectedDigits = <String>['5', '9', '3', '8', '1', '2'];
          for (var i = 0; i < expectedDigits.length; i++) {
            final textField = tester.widget<TextField>(fields.at(i));
            expect(textField.controller?.text, expectedDigits[i]);
          }

          expect(completedCodes, <String>['593812']);
          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'todos os 7 controles renderizam sob TrTheme.dark() sem exceções',
        (tester) async {
          await tester.pumpWidget(
            buildTestApp(
              themeMode: ThemeMode.dark,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const TrLabel(
                      label: Text('Label Dark'),
                      child: SizedBox(height: 8),
                    ),
                    TrButton(label: 'Button Dark', onPressed: () {}),
                    TrCheckbox(value: true, onChanged: (_) {}),
                    TrRadio<String>(
                      value: 'a',
                      groupValue: 'a',
                      onChanged: (_) {},
                    ),
                    TrSwitch(value: true, onChanged: (_) {}),
                    const SizedBox(
                      width: 240,
                      child: TrSlider(value: 50, min: 0, max: 100),
                    ),
                    const TrOtpField(length: 6),
                  ],
                ),
              ),
            ),
          );

          expect(tester.takeException(), isNull);
        },
      );
    },
  );

  group(
    'CT-044 — Bloqueios, contenção [min..max] e entradas fora de domínio',
    () {
      testWidgets('TrButton(isLoading: true) bloqueia cliques consecutivos', (
        tester,
      ) async {
        var loadingTaps = 0;

        await tester.pumpWidget(
          buildTestApp(
            child: TrButton(
              label: 'Salvando',
              isLoading: true,
              onPressed: () => loadingTaps++,
            ),
          ),
        );

        await tester.tap(find.byType(TrButton));
        await tester.pump();
        await tester.tap(find.byType(TrButton));
        await tester.pump();

        expect(loadingTaps, 0);
        expect(tester.takeException(), isNull);
      });

      testWidgets(
        'TrSlider aplica clamp estrito em [0.0..100.0] sob arraste extremo e controller',
        (tester) async {
          final controller = TrSliderController(
            value: 50.0,
            min: 0.0,
            max: 100.0,
          );
          addTearDown(controller.dispose);

          await tester.pumpWidget(
            buildTestApp(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: SizedBox(
                  width: 300,
                  child: TrSlider(controller: controller),
                ),
              ),
            ),
          );

          await tester.drag(find.byType(TrSlider), const Offset(2000, 0));
          await tester.pump();
          expect(controller.value, 100.0);

          await tester.drag(find.byType(TrSlider), const Offset(-2000, 0));
          await tester.pump();
          expect(controller.value, 0.0);

          controller.value = 250.0;
          expect(controller.value, 100.0);

          controller.value = -50.0;
          expect(controller.value, 0.0);

          controller.value = double.nan;
          expect(controller.value, 0.0);

          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'TrOtpField numérico descarta caracteres não-numéricos e não dispara onCompleted',
        (tester) async {
          var onCompletedCount = 0;

          await tester.pumpWidget(
            buildTestApp(
              child: TrOtpField(
                length: 6,
                numericOnly: true,
                onCompleted: (_) => onCompletedCount++,
              ),
            ),
          );

          final fields = find.byType(TextField);
          await tester.enterText(fields.first, 'AB!@#z');
          await tester.pump();

          final combined = List<String>.generate(
            6,
            (i) =>
                tester.widget<TextField>(fields.at(i)).controller?.text ?? '',
          ).join();

          expect(combined, '');
          expect(onCompletedCount, 0);
          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'TrCheckbox, TrSwitch e TrRadio desabilitados preservam valor e não disparam onChanged',
        (tester) async {
          var checkboxValue = false;
          var switchValue = false;
          var radioValue = 'pix';
          var callbackCount = 0;

          await tester.pumpWidget(
            buildTestApp(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  TrCheckbox(
                    value: checkboxValue,
                    enabled: false,
                    label: const Text('Check disabled'),
                    onChanged: (next) {
                      callbackCount++;
                      checkboxValue = next;
                    },
                  ),
                  TrSwitch(
                    value: switchValue,
                    enabled: false,
                    label: const Text('Switch disabled'),
                    onChanged: (next) {
                      callbackCount++;
                      switchValue = next;
                    },
                  ),
                  TrRadio<String>(
                    value: 'boleto',
                    groupValue: radioValue,
                    enabled: false,
                    label: const Text('Radio disabled'),
                    onChanged: (next) {
                      callbackCount++;
                      radioValue = next;
                    },
                  ),
                ],
              ),
            ),
          );

          await tester.tap(find.text('Check disabled'));
          await tester.tap(find.text('Switch disabled'));
          await tester.tap(find.text('Radio disabled'));
          await tester.pump();

          expect(checkboxValue, isFalse);
          expect(switchValue, isFalse);
          expect(radioValue, 'pix');
          expect(callbackCount, 0);
          expect(tester.takeException(), isNull);
        },
      );
    },
  );
}
