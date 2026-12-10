import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../helpers/test_app.dart';

const List<TrSelectSection<String>> _produceSections =
    <TrSelectSection<String>>[
      TrSelectSection<String>(
        label: 'Frutas',
        options: <TrSelectOption<String>>[
          TrSelectOption<String>(value: 'Maçã', label: 'Maçã'),
          TrSelectOption<String>(value: 'Manga', label: 'Manga'),
        ],
      ),
      TrSelectSection<String>(
        label: 'Verduras',
        options: <TrSelectOption<String>>[
          TrSelectOption<String>(value: 'Alface', label: 'Alface'),
        ],
      ),
    ];

void main() {
  group('Preservação de Recursos Extras dos Legados (CT-017 / CT-018)', () {
    testWidgets(
      'CT-017: Máscaras BR, toggle de senha, TrFixedBottomBar em TrScaffold, TrButton.isLoading e busca agrupada em TrSelect/TrMultiSelect',
      (tester) async {
        final cpfController = TextEditingController();
        final cpfOrCnpjController = TextEditingController();
        final phoneController = TextEditingController();
        final passwordController = TextEditingController();
        final selectController = TrSelectController<String>();
        final multiSelectController = TrMultiSelectController<String>();

        addTearDown(() {
          cpfController.dispose();
          cpfOrCnpjController.dispose();
          phoneController.dispose();
          passwordController.dispose();
          selectController.dispose();
          multiSelectController.dispose();
        });

        var positiveClicks = 0;
        var negativeClicks = 0;
        var normalButtonClicks = 0;

        // 1, 2, 3, 4: Máscaras BR, toggle de senha, TrScaffold + TrFixedBottomBar e TrButton(isLoading).
        await tester.pumpWidget(
          buildTestApp(
            wrapInScaffold: false,
            child: TrScaffold(
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    TrTextField.cpf(
                      key: const Key('ct017_cpf'),
                      controller: cpfController,
                    ),
                    TrTextField.cpfOrCnpj(
                      key: const Key('ct017_cpf_cnpj'),
                      controller: cpfOrCnpjController,
                    ),
                    TrTextField.phone(
                      key: const Key('ct017_phone'),
                      controller: phoneController,
                    ),
                    TrTextField.password(
                      key: const Key('ct017_password'),
                      controller: passwordController,
                    ),
                    TrButton(
                      key: const Key('ct017_btn_loading'),
                      label: 'Processando',
                      isLoading: true,
                      onPressed: () {},
                    ),
                    TrButton(
                      key: const Key('ct017_btn_active'),
                      label: 'Confirmar',
                      isLoading: false,
                      onPressed: () => normalButtonClicks++,
                    ),
                  ],
                ),
              ),
              fixedBottomBar: TrFixedBottomBar(
                textPositive: 'Salvar',
                onPressedPositive: () => positiveClicks++,
                textNegative: 'Cancelar',
                onPressedNegative: () => negativeClicks++,
                style: TrFixedBottomBarStyle.row,
              ),
            ),
          ),
        );

        await tester.enterText(
          find.byKey(const Key('ct017_cpf')),
          '12345678901',
        );
        await tester.enterText(
          find.byKey(const Key('ct017_cpf_cnpj')),
          '12345678000199',
        );
        await tester.enterText(
          find.byKey(const Key('ct017_phone')),
          '11987654321',
        );
        await tester.pump();

        expect(cpfController.text, '123.456.789-01');
        expect(cpfOrCnpjController.text, '12.345.678/0001-99');
        expect(phoneController.text, '(11) 98765-4321');

        // Toggle de senha alterna obscureText entre true e false.
        final passwordFieldFinder = find.descendant(
          of: find.byKey(const Key('ct017_password')),
          matching: find.byType(TextField),
        );
        expect(
          tester.widget<TextField>(passwordFieldFinder).obscureText,
          isTrue,
        );

        await tester.tap(
          find.descendant(
            of: find.byKey(const Key('ct017_password')),
            matching: find.byType(IconButton),
          ),
        );
        await tester.pump();
        expect(
          tester.widget<TextField>(passwordFieldFinder).obscureText,
          isFalse,
        );

        // TrFixedBottomBar dispara callbacks positivo e negativo.
        await tester.tap(find.text('Salvar'));
        await tester.tap(find.text('Cancelar'));
        await tester.pump();
        expect(positiveClicks, 1);
        expect(negativeClicks, 1);

        // TrButton(isLoading: true) renderiza indicador de progresso; isLoading: false dispara onPressed.
        expect(
          find.descendant(
            of: find.byKey(const Key('ct017_btn_loading')),
            matching: find.byType(TrProgress),
          ),
          findsOneWidget,
        );
        await tester.tap(find.byKey(const Key('ct017_btn_active')));
        await tester.pump();
        expect(normalButtonClicks, 1);

        // 5. TrSelect com grupos e busca.
        await tester.pumpWidget(
          buildTestApp(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TrSelect<String>.search(
                controller: selectController,
                placeholder: 'Selecionar alimento',
                sections: _produceSections,
              ),
            ),
          ),
        );

        await tester.tap(find.text('Selecionar alimento'));
        await tester.pumpAndSettle();

        expect(find.text('Frutas'), findsOneWidget);
        expect(find.text('Verduras'), findsOneWidget);

        await tester.enterText(find.byType(TextField), 'Man');
        await tester.pumpAndSettle();

        expect(find.text('Manga'), findsOneWidget);
        expect(find.text('Alface'), findsNothing);

        await tester.tap(find.text('Manga'));
        await tester.pumpAndSettle();
        expect(selectController.value, 'Manga');

        // 5b. TrMultiSelect com grupos e busca.
        await tester.pumpWidget(
          buildTestApp(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TrMultiSelect<String>.search(
                controller: multiSelectController,
                placeholder: 'Selecionar alimentos',
                sections: _produceSections,
              ),
            ),
          ),
        );

        await tester.tap(find.text('Selecionar alimentos'));
        await tester.pumpAndSettle();

        expect(find.text('Frutas'), findsOneWidget);
        expect(find.text('Verduras'), findsOneWidget);

        await tester.enterText(find.byType(TextField), 'Man');
        await tester.pumpAndSettle();

        expect(find.text('Manga'), findsOneWidget);
        expect(find.text('Alface'), findsNothing);

        await tester.tap(find.text('Manga'));
        await tester.pumpAndSettle();
        expect(multiSelectController.value, equals(<String>{'Manga'}));
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CT-018: Máscaras BR descartam caracteres inválidos/excedentes, loading bloqueia cliques e busca sem match exibe estado vazio localizado',
      (tester) async {
        final cpfController = TextEditingController();
        final cpfOrCnpjController = TextEditingController();
        final selectController = TrSelectController<String>();
        final multiSelectController = TrMultiSelectController<String>();

        addTearDown(() {
          cpfController.dispose();
          cpfOrCnpjController.dispose();
          selectController.dispose();
          multiSelectController.dispose();
        });

        var buttonCalls = 0;
        var bottomBarCalls = 0;

        // 1 e 2: Máscaras com lixo/excedente + botões em loading.
        await tester.pumpWidget(
          buildTestApp(
            wrapInScaffold: false,
            child: TrScaffold(
              body: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    TrTextField.cpf(
                      key: const Key('ct018_cpf'),
                      controller: cpfController,
                    ),
                    TrTextField.cpfOrCnpj(
                      key: const Key('ct018_cpf_cnpj'),
                      controller: cpfOrCnpjController,
                    ),
                    TrButton(
                      key: const Key('ct018_btn_loading'),
                      label: 'Enviar',
                      isLoading: true,
                      onPressed: () => buttonCalls++,
                    ),
                  ],
                ),
              ),
              fixedBottomBar: TrFixedBottomBar(
                textPositive: 'Salvar',
                isLoadingPositive: true,
                onPressedPositive: () => bottomBarCalls++,
              ),
            ),
          ),
        );

        await tester.enterText(
          find.byKey(const Key('ct018_cpf')),
          'abc123456789019999',
        );
        await tester.enterText(
          find.byKey(const Key('ct018_cpf_cnpj')),
          '123456780001998888',
        );
        await tester.pump();

        expect(cpfController.text, '123.456.789-01');
        expect(cpfOrCnpjController.text, '12.345.678/0001-99');

        await tester.tap(find.byKey(const Key('ct018_btn_loading')));
        await tester.tap(find.byType(TrFixedBottomBar));
        await tester.pump();

        expect(buttonCalls, 0);
        expect(bottomBarCalls, 0);

        final l10n = TrLocalizations.fromLocale(const Locale('pt', 'BR'));

        // 3a. TrSelect busca sem correspondência.
        await tester.pumpWidget(
          buildTestApp(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TrSelect<String>.search(
                controller: selectController,
                placeholder: 'Selecionar alimento',
                sections: _produceSections,
              ),
            ),
          ),
        );

        await tester.tap(find.text('Selecionar alimento'));
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextField), 'zzzz-inexistente');
        await tester.pumpAndSettle();

        expect(find.text(l10n.emptySearchResults), findsOneWidget);

        // 3b. TrMultiSelect busca sem correspondência.
        await tester.pumpWidget(
          buildTestApp(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TrMultiSelect<String>.search(
                controller: multiSelectController,
                placeholder: 'Selecionar alimentos',
                sections: _produceSections,
              ),
            ),
          ),
        );

        await tester.tap(find.text('Selecionar alimentos'));
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextField), 'zzzz-inexistente');
        await tester.pumpAndSettle();

        expect(find.text(l10n.emptySearchResults), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
