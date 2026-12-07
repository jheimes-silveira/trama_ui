import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../helpers/test_app.dart';

void main() {
  group('Onda 3 — Interação e Validação de Formulários (CT-011 / CT-012)', () {
    testWidgets(
      'CT-011: Entrada válida, seleção e validação de formulário propagam valores e aprovam FormState.validate()',
      (tester) async {
        final formKey = GlobalKey<FormState>();
        var checkboxValue = false;
        var switchValue = false;
        var selectedRadio = 'a';
        var selectedTileGroup = <String>{};
        var sliderValue = 0.25;
        String? completedOtp;
        String? selectedAutocomplete;

        final dateController = TrDateFieldController();
        final timeController = TrTimeFieldController();
        final selectController = TrSelectController<String>();
        final multiSelectController = TrMultiSelectController<String>();
        final autocompleteController = TrAutocompleteController();
        final calendarController = TrCalendarController.date(
          initialDate: TrLocalDate(2026, 6, 10),
        );

        addTearDown(() {
          dateController.dispose();
          timeController.dispose();
          selectController.dispose();
          multiSelectController.dispose();
          autocompleteController.dispose();
          calendarController.dispose();
        });

        await tester.pumpWidget(
          buildTestApp(
            child: StatefulBuilder(
              builder: (context, setState) {
                return Form(
                  key: formKey,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        TrCheckbox(
                          key: const Key('ct011_checkbox'),
                          value: checkboxValue,
                          label: const Text('Aceito os termos'),
                          onChanged: (value) =>
                              setState(() => checkboxValue = value),
                        ),
                        TrSwitch(
                          key: const Key('ct011_switch'),
                          value: switchValue,
                          label: const Text('Receber notificações'),
                          onChanged: (value) =>
                              setState(() => switchValue = value),
                        ),
                        TrRadio<String>(
                          key: const Key('ct011_radio_b'),
                          value: 'b',
                          groupValue: selectedRadio,
                          label: const Text('Plano Pro'),
                          onChanged: (value) =>
                              setState(() => selectedRadio = value),
                        ),
                        TrSelectTileGroup<String>(
                          key: const Key('ct011_tile_group'),
                          initialValue: selectedTileGroup,
                          onChange: (values) =>
                              setState(() => selectedTileGroup = values),
                          children: const <TrSelectTile<String>>[
                            TrSelectTile<String>(
                              value: 'email',
                              title: Text('Canal E-mail'),
                            ),
                          ],
                        ),
                        TrSlider(
                          key: const Key('ct011_slider'),
                          value: sliderValue,
                          onChanged: (value) =>
                              setState(() => sliderValue = value),
                        ),
                        TrTextFormField(
                          key: const Key('ct011_name'),
                          label: const Text('Nome completo'),
                          validator: (value) =>
                              (value == null || value.trim().isEmpty)
                              ? 'Nome obrigatório'
                              : null,
                        ),
                        TrOtpField(
                          key: const Key('ct011_otp'),
                          onCompleted: (code) => completedOtp = code,
                        ),
                        TrDateField(
                          key: const Key('ct011_date'),
                          controller: dateController,
                        ),
                        TrTimeField(
                          key: const Key('ct011_time'),
                          controller: timeController,
                        ),
                        TrAutocomplete(
                          key: const Key('ct011_autocomplete'),
                          controller: autocompleteController,
                          options: const <String>[
                            'Flutter',
                            'Dart',
                            'Firebase',
                          ],
                          onSelected: (value) => selectedAutocomplete = value,
                        ),
                        TrSelect<String>(
                          key: const Key('ct011_select'),
                          controller: selectController,
                          placeholder: 'UF',
                          options: const <TrSelectOption<String>>[
                            TrSelectOption<String>(value: 'SP', label: 'SP'),
                          ],
                        ),
                        TrMultiSelect<String>(
                          key: const Key('ct011_multiselect'),
                          controller: multiSelectController,
                          placeholder: 'Tags',
                          options: const <TrSelectOption<String>>[
                            TrSelectOption<String>(
                              value: 'ui',
                              label: 'UI',
                            ),
                          ],
                        ),
                        TrCalendar(
                          key: const Key('ct011_calendar'),
                          controller: calendarController,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );

        // 1. Alternar TrCheckbox, TrSwitch e selecionar opção em TrRadio / TrSelectTileGroup.
        await tester.tap(find.byKey(const Key('ct011_checkbox')));
        await tester.tap(find.byKey(const Key('ct011_switch')));
        await tester.tap(find.byKey(const Key('ct011_radio_b')));
        await tester.tap(find.text('Canal E-mail'));
        await tester.pump();

        expect(checkboxValue, isTrue);
        expect(switchValue, isTrue);
        expect(selectedRadio, 'b');
        expect(selectedTileGroup, contains('email'));

        // 2. Inserir 'Maria Silva' em TrTextFormField, '482910' em TrOtpField,
        // '15/06/2026' em TrDateField e '14:30' em TrTimeField.
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('ct011_name')),
            matching: find.byType(TextField),
          ),
          'Maria Silva',
        );
        await tester.enterText(
          find
              .descendant(
                of: find.byKey(const Key('ct011_otp')),
                matching: find.byType(TextField),
              )
              .first,
          '482910',
        );
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('ct011_date')),
            matching: find.byType(TextField),
          ),
          '15/06/2026',
        );
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('ct011_time')),
            matching: find.byType(TextField),
          ),
          '14:30',
        );
        await tester.pump();

        // 3. Digitar 'Flut' em TrAutocomplete e selecionar a sugestão 'Flutter'.
        await tester.ensureVisible(find.byKey(const Key('ct011_autocomplete')));
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('ct011_autocomplete')),
            matching: find.byType(TextField),
          ),
          'Flut',
        );
        await tester.pumpAndSettle();

        expect(find.text('Flutter'), findsOneWidget);
        await tester.tap(find.text('Flutter'));
        await tester.pumpAndSettle();

        // 4. Executar FormState.validate() e inspecionar controllers.
        expect(formKey.currentState!.validate(), isTrue);
        expect(completedOtp, '482910');
        expect(dateController.value, TrLocalDate(2026, 6, 15));
        expect(timeController.value, TrLocalTime(14, 30));
        expect(selectedAutocomplete, 'Flutter');
        expect(autocompleteController.text, 'Flutter');
        expect(calendarController.value, TrLocalDate(2026, 6, 10));
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-012: Rejeição de entradas inválidas, exibição de erro visual com TrColors.error e bloqueio de controles desabilitados',
      (tester) async {
        final formKey = GlobalKey<FormState>();
        var disabledCheckboxValue = false;
        var disabledSwitchValue = false;
        var otpCompletedCalls = 0;
        var lastOtpValue = '';

        final dateController = TrDateFieldController();
        final timeController = TrTimeFieldController();

        addTearDown(() {
          dateController.dispose();
          timeController.dispose();
        });

        await tester.pumpWidget(
          buildTestApp(
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    TrTextFormField(
                      key: const Key('ct012_name'),
                      label: const Text('Nome completo'),
                      validator: (value) =>
                          (value == null || value.trim().isEmpty)
                          ? 'Campo obrigatório'
                          : null,
                    ),
                    TrDateField(
                      key: const Key('ct012_date'),
                      controller: dateController,
                    ),
                    TrTimeField(
                      key: const Key('ct012_time'),
                      controller: timeController,
                    ),
                    TrOtpField(
                      key: const Key('ct012_otp'),
                      onChanged: (value) => lastOtpValue = value,
                      onCompleted: (_) => otpCompletedCalls++,
                    ),
                    TrCheckbox(
                      key: const Key('ct012_checkbox_disabled'),
                      value: disabledCheckboxValue,
                      enabled: false,
                      label: const Text('Checkbox desabilitado'),
                      onChanged: (value) => disabledCheckboxValue = value,
                    ),
                    TrSwitch(
                      key: const Key('ct012_switch_disabled'),
                      value: disabledSwitchValue,
                      enabled: false,
                      label: const Text('Switch desabilitado'),
                      onChanged: (value) => disabledSwitchValue = value,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );

        // 1. Deixar TrTextFormField vazio e inserir valores inválidos em Date, Time e OTP.
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('ct012_date')),
            matching: find.byType(TextField),
          ),
          '99/99/9999',
        );
        await tester.enterText(
          find.descendant(
            of: find.byKey(const Key('ct012_time')),
            matching: find.byType(TextField),
          ),
          '29:99',
        );
        await tester.enterText(
          find
              .descendant(
                of: find.byKey(const Key('ct012_otp')),
                matching: find.byType(TextField),
              )
              .first,
          'ABC!@#',
        );
        await tester.pump();

        // 2. Validar formulário e verificar erro visual com TrColors.light().error.
        expect(formKey.currentState!.validate(), isFalse);
        await tester.pump();

        final errorTextFinder = find.text('Campo obrigatório');
        expect(errorTextFinder, findsOneWidget);
        final errorTextWidget = tester.widget<Text>(errorTextFinder);
        expect(errorTextWidget.style?.color, TrColors.light().error);

        // DateField e TimeField não emitem TrLocalDate/TrLocalTime inválidos.
        expect(dateController.value, isNull);
        expect(timeController.value, isNull);

        // OtpField rejeita caracteres não numéricos e não chama onCompleted.
        expect(lastOtpValue, isEmpty);
        expect(otpCompletedCalls, 0);

        // 3. Tocar em TrCheckbox e TrSwitch desabilitados: valores permanecem false.
        await tester.tap(find.byKey(const Key('ct012_checkbox_disabled')));
        await tester.tap(find.byKey(const Key('ct012_switch_disabled')));
        await tester.pump();

        expect(disabledCheckboxValue, isFalse);
        expect(disabledSwitchValue, isFalse);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
