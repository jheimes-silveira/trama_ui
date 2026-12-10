import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  group('T11 — Form Texto, Pickers e Data/Hora', () {
    testWidgets(
      'CT-045: Máscaras BR em TrTextField (e TrLegacyTextField), validação de '
      'TrTextFormField, seleção em TrPicker/TrTimePicker (24h/12h) e '
      'input/popover em TrDateField e TrTimeField',
      (tester) async {
        final formKey = GlobalKey<FormState>();
        final cpfController = TextEditingController();
        final cpfOrCnpjController = TextEditingController();
        final phoneController = TextEditingController();
        final emailController = TextEditingController();
        final passwordController = TextEditingController();
        final legacyController = TextEditingController();
        final pickerController = TrPickerController();
        final timePicker24Controller = TrTimePickerController();
        final timePicker12Controller = TrTimePickerController();
        final dateController = TrDateFieldController();
        final timeController = TrTimeFieldController();

        addTearDown(() {
          cpfController.dispose();
          cpfOrCnpjController.dispose();
          phoneController.dispose();
          emailController.dispose();
          passwordController.dispose();
          legacyController.dispose();
          pickerController.dispose();
          timePicker24Controller.dispose();
          timePicker12Controller.dispose();
          dateController.dispose();
          timeController.dispose();
        });

        // 1 & 2. BR factories, TrLegacyTextField, TrTextFormField
        await tester.pumpWidget(
          buildTestApp(
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    TrTextField.cpf(
                      key: const Key('cpf'),
                      controller: cpfController,
                    ),
                    TrTextField.cpfOrCnpj(
                      key: const Key('cpfOrCnpj'),
                      controller: cpfOrCnpjController,
                    ),
                    TrTextField.phone(
                      key: const Key('phone'),
                      controller: phoneController,
                    ),
                    TrTextField.email(
                      key: const Key('email'),
                      controller: emailController,
                    ),
                    TrTextField.password(
                      key: const Key('password'),
                      controller: passwordController,
                    ),
                    // ignore: deprecated_member_use_from_same_package
                    TrLegacyTextField(
                      key: const Key('legacy'),
                      controller: legacyController,
                    ),
                    TrTextFormField(
                      key: const Key('formField'),
                      label: const Text('Nome'),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Obrigatório'
                          : null,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );

        await tester.enterText(find.byKey(const Key('cpf')), '12345678901');
        await tester.enterText(
          find.byKey(const Key('cpfOrCnpj')),
          '12345678000199',
        );
        await tester.enterText(find.byKey(const Key('phone')), '11987654321');
        await tester.enterText(find.byKey(const Key('email')), 'dev@trama.ui');
        await tester.enterText(
          find.byKey(const Key('password')),
          'Segredo@2026',
        );
        await tester.enterText(find.byKey(const Key('legacy')), 'Legado OK');
        await tester.enterText(find.byKey(const Key('formField')), 'Ana Souza');
        await tester.pump();

        expect(cpfController.text, '123.456.789-01');
        expect(cpfOrCnpjController.text, '12.345.678/0001-99');
        expect(phoneController.text, '(11) 98765-4321');
        expect(emailController.text, 'dev@trama.ui');
        expect(legacyController.text, 'Legado OK');

        final emailTextField = tester.widget<TextField>(
          find.descendant(
            of: find.byKey(const Key('email')),
            matching: find.byType(TextField),
          ),
        );
        expect(emailTextField.keyboardType, TextInputType.emailAddress);

        final passwordFinder = find.descendant(
          of: find.byKey(const Key('password')),
          matching: find.byType(TextField),
        );
        expect(tester.widget<TextField>(passwordFinder).obscureText, isTrue);

        await tester.tap(
          find.descendant(
            of: find.byKey(const Key('password')),
            matching: find.byType(TrIconButton),
          ),
        );
        await tester.pump();
        expect(tester.widget<TextField>(passwordFinder).obscureText, isFalse);

        expect(formKey.currentState!.validate(), isTrue);

        // 3. TrPicker
        await tester.pumpWidget(
          buildTestApp(
            child: TrPicker.items(
              controller: pickerController,
              items: const <String>['Janeiro', 'Fevereiro', 'Março'],
            ),
          ),
        );
        await tester.drag(
          find.byType(ListWheelScrollView),
          const Offset(0, -72),
        );
        await tester.pumpAndSettle();
        expect(pickerController.selectedIndex, 2);

        // 4. TrTimePicker 24h & 12h
        await tester.pumpWidget(
          buildTestApp(
            child: TrTimePicker(
              controller: timePicker24Controller,
              hour24: true,
            ),
          ),
        );
        timePicker24Controller.setTime(TrLocalTime(14, 30));
        await tester.pump();
        expect(timePicker24Controller.value, TrLocalTime(14, 30));

        await tester.pumpWidget(
          buildTestApp(
            child: TrTimePicker(
              controller: timePicker12Controller,
              hour24: false,
            ),
          ),
        );
        timePicker12Controller.setTime(TrLocalTime(14, 30));
        await tester.pump();
        expect(timePicker12Controller.value, TrLocalTime(14, 30));
        expect(find.text('PM'), findsOneWidget);

        // 5. TrDateField (input + popover TrCalendar)
        await tester.pumpWidget(
          buildTestApp(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TrDateField(
                key: const Key('dateField'),
                controller: dateController,
                today: TrLocalDate(2026, 7, 20),
              ),
            ),
          ),
        );
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('dateField')),
            matching: find.byType(TextField),
          ),
          '20/07/2026',
        );
        await tester.pump();
        expect(dateController.value, TrLocalDate(2026, 7, 20));

        await tester.tap(
          find.descendant(
            of: find.byKey(const Key('dateField')),
            matching: find.byType(TrIconButton),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byType(TrCalendar), findsOneWidget);

        await tester.tap(find.text('25'));
        await tester.pumpAndSettle();
        expect(dateController.value, TrLocalDate(2026, 7, 25));

        // 6. TrTimeField (input + popover TrTimePicker) + TrTheme.dark()
        await tester.pumpWidget(
          buildTestApp(
            themeMode: ThemeMode.dark,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TrTimeField(
                key: const Key('timeField'),
                controller: timeController,
                hour24: true,
              ),
            ),
          ),
        );
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('timeField')),
            matching: find.byType(TextField),
          ),
          '16:45',
        );
        await tester.pump();
        expect(timeController.value, TrLocalTime(16, 45));

        await tester.tap(
          find.descendant(
            of: find.byKey(const Key('timeField')),
            matching: find.byType(TrIconButton),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byType(TrTimePicker), findsOneWidget);

        // Scroll hour wheel inside popover by 1 step (16 -> 17)
        await tester.drag(
          find.byType(ListWheelScrollView).first,
          const Offset(0, -36),
        );
        await tester.pumpAndSettle();
        expect(timeController.value, TrLocalTime(17, 45));

        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-046: Rejeição de data/hora malformadas (31/02/2026 e 25:99) em '
      'TrDateField/TrTimeField e bloqueio de edição em TrTextField '
      'readOnly/disabled',
      (tester) async {
        final formKey = GlobalKey<FormState>();
        final dateController = TrDateFieldController();
        final timeController = TrTimeFieldController();
        final readOnlyController = TextEditingController(text: 'Imutável');
        final disabledController = TextEditingController(text: 'Imutável');
        var changedCount = 0;

        addTearDown(() {
          dateController.dispose();
          timeController.dispose();
          readOnlyController.dispose();
          disabledController.dispose();
        });

        await tester.pumpWidget(
          buildTestApp(
            locale: const Locale('pt', 'BR'),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: <Widget>[
                    TrDateField(
                      key: const Key('invalidDate'),
                      controller: dateController,
                    ),
                    TrTimeField(
                      key: const Key('invalidTime'),
                      controller: timeController,
                    ),
                    TrTextField(
                      key: const Key('readOnlyField'),
                      controller: readOnlyController,
                      readOnly: true,
                      onChanged: (_) => changedCount++,
                    ),
                    TrTextField(
                      key: const Key('disabledField'),
                      controller: disabledController,
                      enabled: false,
                      onChanged: (_) => changedCount++,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );

        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('invalidDate')),
            matching: find.byType(TextField),
          ),
          '31/02/2026',
        );
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('invalidTime')),
            matching: find.byType(TextField),
          ),
          '25:99',
        );
        await tester.pump();

        expect(formKey.currentState!.validate(), isFalse);
        await tester.pump();

        final l10n = TrLocalizations.fromLanguageTag('pt_BR');
        final lightErrorColor = TrColors.light().error;

        final dateErrorFinder = find.text(l10n.invalidDateError);
        expect(dateErrorFinder, findsOneWidget);
        expect(
          tester.widget<Text>(dateErrorFinder).style?.color,
          lightErrorColor,
        );
        expect(dateController.value, isNull);

        final timeErrorFinder = find.text(l10n.invalidTimeError);
        expect(timeErrorFinder, findsOneWidget);
        expect(
          tester.widget<Text>(timeErrorFinder).style?.color,
          lightErrorColor,
        );
        expect(timeController.value, isNull);

        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('readOnlyField')),
            matching: find.byType(TextField),
          ),
          'Alterado',
        );
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('disabledField')),
            matching: find.byType(TextField),
          ),
          'Alterado',
        );
        await tester.pump();

        expect(readOnlyController.text, 'Imutável');
        expect(disabledController.text, 'Imutável');
        expect(changedCount, 0);
        expect(tester.takeException(), isNull);
      },
    );

    test('Styles inherit(TrTheme), copyWith e lerp funcionam sem erros', () {
      final lightTheme = TrTheme.light().extension<TrTheme>()!;
      final darkTheme = TrTheme.dark().extension<TrTheme>()!;

      final tfLight = TrTextFieldStyle.inherit(lightTheme);
      final tfDark = TrTextFieldStyle.inherit(darkTheme);
      expect(tfLight.copyWith(borderWidth: 2).borderWidth, 2);
      expect(TrTextFieldStyle.lerp(tfLight, tfDark, 0.5), isNotNull);

      final pLight = TrPickerStyle.inherit(lightTheme);
      final pDark = TrPickerStyle.inherit(darkTheme);
      expect(pLight.copyWith(itemExtent: 44).itemExtent, 44);
      expect(TrPickerStyle.lerp(pLight, pDark, 0.5), isNotNull);

      final tpLight = TrTimePickerStyle.inherit(lightTheme);
      final tpDark = TrTimePickerStyle.inherit(darkTheme);
      expect(
        tpLight.copyWith(padding: EdgeInsets.zero).padding,
        EdgeInsets.zero,
      );
      expect(TrTimePickerStyle.lerp(tpLight, tpDark, 0.5), isNotNull);

      final dfLight = TrDateFieldStyle.inherit(lightTheme);
      final dfDark = TrDateFieldStyle.inherit(darkTheme);
      expect(dfLight.copyWith(popoverWidth: 360).popoverWidth, 360);
      expect(TrDateFieldStyle.lerp(dfLight, dfDark, 0.5), isNotNull);

      final tmfLight = TrTimeFieldStyle.inherit(lightTheme);
      final tmfDark = TrTimeFieldStyle.inherit(darkTheme);
      expect(tmfLight.copyWith(popoverWidth: 280).popoverWidth, 280);
      expect(TrTimeFieldStyle.lerp(tmfLight, tmfDark, 0.5), isNotNull);
    });
  });
}
