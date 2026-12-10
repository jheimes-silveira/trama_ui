// ignore_for_file: deprecated_member_use_from_same_package

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

const List<TrSelectSection<String>> _techSections = <TrSelectSection<String>>[
  TrSelectSection<String>(
    label: 'Linguagens',
    options: <TrSelectOption<String>>[
      TrSelectOption<String>(value: 'Dart', label: 'Dart'),
      TrSelectOption<String>(value: 'Kotlin', label: 'Kotlin'),
    ],
  ),
  TrSelectSection<String>(
    label: 'Frameworks',
    options: <TrSelectOption<String>>[
      TrSelectOption<String>(value: 'Flutter', label: 'Flutter'),
      TrSelectOption<String>(value: 'Compose', label: 'Compose'),
    ],
  ),
];

void main() {
  group('CT-047 — Seletores agrupados, chips removíveis, select group e autocomplete', () {
    testWidgets(
      'TrSelect exibe cabeçalhos de grupo, filtra por busca e seleciona opção',
      (tester) async {
        final controller = TrSelectController<String>();
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          buildTestApp(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TrSelect<String>.search(
                controller: controller,
                placeholder: 'Escolha uma tecnologia',
                sections: _techSections,
              ),
            ),
          ),
        );

        await tester.tap(find.text('Escolha uma tecnologia'));
        await tester.pumpAndSettle();

        expect(find.text('Linguagens'), findsOneWidget);
        expect(find.text('Frameworks'), findsOneWidget);
        expect(find.text('Compose'), findsOneWidget);

        await tester.enterText(find.byType(TextField), 'Kot');
        await tester.pumpAndSettle();

        expect(find.text('Kotlin'), findsOneWidget);
        expect(find.text('Compose'), findsNothing);

        await tester.tap(find.text('Kotlin'));
        await tester.pumpAndSettle();

        expect(controller.value, equals('Kotlin'));
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'TrMultiSelect seleciona múltiplos itens, renderiza chips e remove chip',
      (tester) async {
        final controller = TrMultiSelectController<String>();
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          buildTestApp(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TrMultiSelect<String>.search(
                controller: controller,
                placeholder: 'Escolha tecnologias',
                sections: _techSections,
              ),
            ),
          ),
        );

        await tester.tap(find.text('Escolha tecnologias'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Dart'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Flutter'));
        await tester.pumpAndSettle();

        expect(controller.value, equals(<String>{'Dart', 'Flutter'}));

        // Fecha o popover via Escape para validar apenas os chips no trigger.
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();

        expect(find.text('Dart'), findsOneWidget);
        expect(find.text('Flutter'), findsOneWidget);

        await tester.tap(find.byTooltip('Remover Flutter'));
        await tester.pumpAndSettle();

        expect(controller.value, equals(<String>{'Dart'}));
        expect(find.text('Flutter'), findsNothing);
        expect(find.text('Dart'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'TrSelectGroup opera em modo rádio e checkbox aprovando FormState.validate()',
      (tester) async {
        final formKey = GlobalKey<FormState>();
        final radioController = TrSelectGroupController<String>.radio();
        final checkboxController = TrSelectGroupController<String>.checkbox();
        addTearDown(radioController.dispose);
        addTearDown(checkboxController.dispose);

        await tester.pumpWidget(
          buildTestApp(
            child: Form(
              key: formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: <Widget>[
                  TrSelectGroup<String>.radio(
                    controller: radioController,
                    label: const Text('Plano'),
                    validator: (value) =>
                        (value == null || value.isEmpty) ? 'Obrigatório' : null,
                    items: const <TrSelectGroupItem<String>>[
                      TrSelectGroupItem<String>(
                        value: 'Mensal',
                        label: Text('Mensal'),
                      ),
                      TrSelectGroupItem<String>(
                        value: 'Anual',
                        label: Text('Anual'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TrSelectGroup<String>.checkbox(
                    controller: checkboxController,
                    label: const Text('Canais'),
                    validator: (value) =>
                        (value == null || value.isEmpty) ? 'Obrigatório' : null,
                    items: const <TrSelectGroupItem<String>>[
                      TrSelectGroupItem<String>(
                        value: 'Email',
                        label: Text('Email'),
                      ),
                      TrSelectGroupItem<String>(
                        value: 'Push',
                        label: Text('Push'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );

        await tester.tap(find.text('Anual'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Email'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Push'));
        await tester.pumpAndSettle();

        expect(radioController.value, equals(<String>{'Anual'}));
        expect(checkboxController.value, equals(<String>{'Email', 'Push'}));
        expect(formKey.currentState!.validate(), isTrue);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'TrAutocomplete filtra em tempo real e seleciona por clique e teclado (ArrowDown + Enter)',
      (tester) async {
        final controller = TrAutocompleteController();
        addTearDown(controller.dispose);
        final selectedLog = <String>[];

        await tester.pumpWidget(
          buildTestApp(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TrAutocomplete(
                controller: controller,
                hint: 'Cidade',
                options: const <String>[
                  'Brasília',
                  'Belo Horizonte',
                  'Curitiba',
                ],
                onSelected: selectedLog.add,
              ),
            ),
          ),
        );

        await tester.enterText(find.byType(TextField), 'B');
        await tester.pumpAndSettle();

        expect(find.text('Brasília'), findsOneWidget);
        expect(find.text('Belo Horizonte'), findsOneWidget);
        expect(find.text('Curitiba'), findsNothing);

        // Seleção por clique
        await tester.tap(find.text('Brasília'));
        await tester.pumpAndSettle();

        expect(controller.text, equals('Brasília'));
        expect(selectedLog, equals(<String>['Brasília']));
        expect(find.text('Belo Horizonte'), findsNothing);

        // Limpa, digita 'B' novamente e seleciona via teclado (ArrowDown + Enter)
        await tester.enterText(find.byType(TextField), 'B');
        await tester.pumpAndSettle();
        expect(find.text('Brasília'), findsOneWidget);
        expect(find.text('Belo Horizonte'), findsOneWidget);

        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();

        expect(controller.text, equals('Brasília'));
        expect(selectedLog, equals(<String>['Brasília', 'Brasília']));
        expect(find.text('Belo Horizonte'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Legados @Deprecated TrChosen e TrSelectionGroup continuam operando sob TrTheme.dark()',
      (tester) async {
        String? chosenValue;
        String? selectionGroupValue = 'A';

        await tester.pumpWidget(
          buildTestApp(
            themeMode: ThemeMode.dark,
            child: StatefulBuilder(
              builder: (context, setState) {
                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: <Widget>[
                    TrChosen<String>(
                      value: chosenValue,
                      options: const <TrChosenOption<String>>[
                        TrChosenOption<String>(value: 'Dart', label: 'Dart'),
                        TrChosenOption<String>(
                          value: 'Kotlin',
                          label: 'Kotlin',
                        ),
                      ],
                      onChanged: (v) => setState(() => chosenValue = v),
                    ),
                    const SizedBox(height: 16),
                    TrSelectionGroup<String>(
                      selectedValue: selectionGroupValue,
                      items: <TrSelectionItem<String>>[
                        TrSelectionItem<String>(value: 'A', label: 'Opção A'),
                        TrSelectionItem<String>(value: 'B', label: 'Opção B'),
                      ],
                      onChanged: (v) => setState(() => selectionGroupValue = v),
                    ),
                  ],
                );
              },
            ),
          ),
        );

        await tester.tap(find.text('Opção B'));
        await tester.pumpAndSettle();

        expect(selectionGroupValue, equals('B'));
        expect(tester.takeException(), isNull);
      },
    );
  });

  group(
    'CT-048 — Estado vazio localizado e validação obrigatória em TrSelectGroup',
    () {
      testWidgets(
        'TrSelect, TrMultiSelect e TrAutocomplete exibem estado vazio localizado sem alterar seleção prévia',
        (tester) async {
          final expectedEmpty = TrLocalizations.fromLocale(
            const Locale('pt', 'BR'),
          ).emptySearchResults;
          final selectController = TrSelectController<String>(value: 'Dart');
          final multiController = TrMultiSelectController<String>(
            value: const <String>{'Dart'},
          );
          final autocompleteController = TrAutocompleteController();
          addTearDown(selectController.dispose);
          addTearDown(multiController.dispose);
          addTearDown(autocompleteController.dispose);

          await tester.pumpWidget(
            buildTestApp(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: <Widget>[
                  TrSelect<String>.search(
                    key: const Key('select-empty'),
                    controller: selectController,
                    sections: _techSections,
                  ),
                  const SizedBox(height: 16),
                  TrMultiSelect<String>.search(
                    key: const Key('multi-empty'),
                    controller: multiController,
                    sections: _techSections,
                  ),
                  const SizedBox(height: 16),
                  TrAutocomplete(
                    key: const Key('auto-empty'),
                    controller: autocompleteController,
                    hint: 'Buscar cidade',
                    options: const <String>['Brasília', 'Curitiba'],
                  ),
                ],
              ),
            ),
          );

          // 1. TrSelect
          await tester.tap(find.byKey(const Key('select-empty')));
          await tester.pumpAndSettle();
          await tester.enterText(
            find.widgetWithText(TextField, 'Buscar...'),
            'zzz-inexistente',
          );
          await tester.pumpAndSettle();
          expect(find.text(expectedEmpty), findsOneWidget);
          expect(selectController.value, equals('Dart'));
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await tester.pumpAndSettle();

          // 2. TrMultiSelect
          await tester.tap(find.byKey(const Key('multi-empty')));
          await tester.pumpAndSettle();
          await tester.enterText(
            find.widgetWithText(TextField, 'Buscar...'),
            'zzz-inexistente',
          );
          await tester.pumpAndSettle();
          expect(find.text(expectedEmpty), findsOneWidget);
          expect(multiController.value, equals(<String>{'Dart'}));
          await tester.sendKeyEvent(LogicalKeyboardKey.escape);
          await tester.pumpAndSettle();

          // 3. TrAutocomplete
          await tester.enterText(
            find.descendant(
              of: find.byKey(const Key('auto-empty')),
              matching: find.byType(TextField),
            ),
            'zzz-inexistente',
          );
          await tester.pumpAndSettle();
          expect(find.text(expectedEmpty), findsOneWidget);
          expect(find.text('Brasília'), findsNothing);
          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'TrSelectGroup vazio reprova FormState.validate() exibindo erro com TrColors.light().error',
        (tester) async {
          final formKey = GlobalKey<FormState>();

          await tester.pumpWidget(
            buildTestApp(
              child: Form(
                key: formKey,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: TrSelectGroup<String>.checkbox(
                    label: const Text('Preferências'),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Selecione ao menos uma opção';
                      }
                      return null;
                    },
                    items: const <TrSelectGroupItem<String>>[
                      TrSelectGroupItem<String>(
                        value: 'Email',
                        label: Text('Email'),
                      ),
                      TrSelectGroupItem<String>(
                        value: 'Push',
                        label: Text('Push'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );

          expect(formKey.currentState!.validate(), isFalse);
          await tester.pump();

          final errorFinder = find.text('Selecione ao menos uma opção');
          expect(errorFinder, findsOneWidget);

          final errorText = tester.widget<Text>(errorFinder);
          expect(errorText.style?.color, equals(TrColors.light().error));
          expect(tester.takeException(), isNull);
        },
      );
    },
  );

  group('Contratos de estilo (inherit, copyWith, lerp)', () {
    test('TrSelectStyle, TrMultiSelectStyle, TrSelectGroupStyle e TrAutocompleteStyle', () {
      final lightTheme = TrTheme.light().extension<TrTheme>()!;
      final darkTheme = TrTheme.dark().extension<TrTheme>()!;

      final selectLight = TrSelectStyle.inherit(lightTheme);
      final selectDark = TrSelectStyle.inherit(darkTheme);
      expect(selectLight.backgroundColor, equals(TrColors.light().surface));
      expect(selectDark.backgroundColor, equals(TrColors.dark().surface));
      expect(selectLight.copyWith(popoverMaxHeight: 320).popoverMaxHeight, 320);
      expect(
        selectLight.lerp(selectDark, 1.0).backgroundColor,
        equals(selectDark.backgroundColor),
      );

      final multiLight = TrMultiSelectStyle.inherit(lightTheme);
      final multiDark = TrMultiSelectStyle.inherit(darkTheme);
      expect(multiLight.backgroundColor, equals(TrColors.light().surface));
      expect(multiDark.backgroundColor, equals(TrColors.dark().surface));
      expect(multiLight.copyWith(chipSpacing: 12).chipSpacing, 12);
      expect(
        multiLight.lerp(multiDark, 1.0).backgroundColor,
        equals(multiDark.backgroundColor),
      );

      final groupLight = TrSelectGroupStyle.inherit(lightTheme);
      final groupDark = TrSelectGroupStyle.inherit(darkTheme);
      expect(groupLight.errorTextStyle.color, equals(TrColors.light().error));
      expect(groupDark.errorTextStyle.color, equals(TrColors.dark().error));
      expect(groupLight.copyWith(itemSpacing: 16).itemSpacing, 16);
      expect(
        groupLight.lerp(groupDark, 1.0).errorTextStyle.color,
        equals(groupDark.errorTextStyle.color),
      );

      final autoLight = TrAutocompleteStyle.inherit(lightTheme);
      final autoDark = TrAutocompleteStyle.inherit(darkTheme);
      expect(
        autoLight.optionTextStyle.color,
        equals(TrColors.light().onSurface),
      );
      expect(autoDark.optionTextStyle.color, equals(TrColors.dark().onSurface));
      expect(autoLight.copyWith(popoverMaxHeight: 300).popoverMaxHeight, 300);
      expect(
        autoLight.lerp(autoDark, 1.0).optionTextStyle.color,
        equals(autoDark.optionTextStyle.color),
      );
    });
  });
}
