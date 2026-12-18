import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../helpers/test_app.dart';

/// Grupos do harness do CT-030 (rótulo do item distinto dos labels
/// estruturais `Buscar`/`Abrir menu`/`Assistente`).
const _ct030Groups = [
  TrSidebarGroup(
    id: 'main',
    label: 'Principal',
    children: [
      TrSidebarItem(id: 'dashboard', label: 'Dashboard', icon: TrIcons.home),
    ],
  ),
];

/// Harness público do CT-030: `TrSidebar` sob [TrSidebarShortcuts] via
/// `MaterialApp.builder` (mesmo caminho legítimo dos CTs de busca/mobile).
Widget _ct030Harness(TrSidebarController controller) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: TrTheme.light(),
    builder: (context, child) => TrSidebarShortcuts(
      controller: controller,
      child: child ?? const SizedBox.shrink(),
    ),
    home: Scaffold(
      body: Row(
        children: [
          TrSidebar(
            groups: _ct030Groups,
            controller: controller,
            primaryDestinationIds: const ['dashboard'],
            onAssistantToggle: () {},
          ),
          const Expanded(child: SizedBox.shrink()),
        ],
      ),
    ),
  );
}

/// Finder do botão estrutural cujo `Semantics` declara exatamente [label].
Finder _buttonWithLabel(String label) {
  return find.byWidgetPredicate(
    (widget) =>
        widget is Semantics &&
        widget.properties.button == true &&
        widget.properties.label == label,
  );
}

/// Exige exatamente um botão com label acessível exato [label] e flag
/// `isButton` no nó semântico correspondente.
void _expectExactButtonLabel(WidgetTester tester, String label) {
  final finder = _buttonWithLabel(label);
  expect(
    finder,
    findsOneWidget,
    reason: 'Botão estrutural com Semantics label exato "$label".',
  );
  expect(
    tester
        .getSemantics(finder.first)
        .getSemanticsData()
        .flagsCollection
        .isButton,
    isTrue,
  );
}

void main() {
  group('CT-023 — Conformidade WCAG 2.1 AA: Semantics, TrFocusedOutline, área de toque e contraste (light/dark)', () {
    for (final mode in <ThemeMode>[ThemeMode.light, ThemeMode.dark]) {
      testWidgets(
        'Controles interativos passam em Semantics, androidTapTargetGuideline e textContrastGuideline (${mode.name})',
        (tester) async {
          final semanticsHandle = tester.ensureSemantics();
          try {
            await tester.pumpWidget(
              buildTestApp(
                themeMode: mode,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 48,
                        child: TrButton(
                          label: 'Confirmar ação',
                          onPressed: () {},
                        ),
                      ),
                      const SizedBox(height: 16),
                      TrTile(
                        title: const Text('Preferências'),
                        subtitle: const Text('Gerenciar conta'),
                        onPress: () {},
                      ),
                      const SizedBox(height: 16),
                      TrItem(
                        title: const Text('Perfil'),
                        subtitle: const Text('Editar dados'),
                        onPress: () {},
                      ),
                    ],
                  ),
                ),
              ),
            );
            await tester.pumpAndSettle();

            expect(tester.takeException(), isNull);

            // Tap target guideline (48x48dp)
            await expectLater(
              tester,
              meetsGuideline(androidTapTargetGuideline),
            );
            // Text contrast guideline (WCAG AA)
            await expectLater(tester, meetsGuideline(textContrastGuideline));

            // Semantics roles
            final buttonSemantics = tester.getSemantics(
              find.widgetWithText(TrButton, 'Confirmar ação'),
            );
            expect(
              buttonSemantics.getSemanticsData().flagsCollection.isButton,
              isTrue,
            );
          } finally {
            semanticsHandle.dispose();
          }
        },
      );
    }

    testWidgets('Foco por teclado ativa TrFocusedOutline em controle focável', (
      tester,
    ) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);

      await tester.pumpWidget(
        buildTestApp(
          child: Center(
            child: TrTappable(
              focusNode: focusNode,
              onPress: () {},
              child: const Padding(
                padding: EdgeInsets.all(12),
                child: Text('Item focável'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();

      expect(focusNode.hasPrimaryFocus, isTrue);
      expect(find.byType(TrFocusedOutline), findsOneWidget);
      final outline = tester.widget<TrFocusedOutline>(
        find.byType(TrFocusedOutline),
      );
      expect(outline.focused, isTrue);
    });
  });

  group('CT-024 — Isolamento de foco em controles desabilitados e focus trap em modais', () {
    testWidgets(
      'Controles desabilitados não adquirem primaryFocus e expõem isEnabled == false',
      (tester) async {
        final semanticsHandle = tester.ensureSemantics();
        try {
          final enabledBefore = FocusNode(debugLabel: 'before');
          final enabledAfter = FocusNode(debugLabel: 'after');
          addTearDown(() {
            enabledBefore.dispose();
            enabledAfter.dispose();
          });

          await tester.pumpWidget(
            buildTestApp(
              child: Column(
                children: [
                  TrButton(
                    label: 'Antes',
                    focusNode: enabledBefore,
                    onPressed: () {},
                  ),
                  const TrButton(label: 'Botão Desabilitado', onPressed: null),
                  const TrCheckbox(
                    value: false,
                    enabled: false,
                    label: Text('Checkbox Desabilitado'),
                  ),
                  TrButton(
                    label: 'Depois',
                    focusNode: enabledAfter,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          );
          await tester.pumpAndSettle();

          enabledBefore.requestFocus();
          await tester.pump();
          expect(enabledBefore.hasPrimaryFocus, isTrue);

          await tester.sendKeyEvent(LogicalKeyboardKey.tab);
          await tester.pump();
          expect(enabledAfter.hasPrimaryFocus, isTrue);

          final disabledButtonSemantics = tester.getSemantics(
            find.widgetWithText(TrButton, 'Botão Desabilitado'),
          );
          expect(
            disabledButtonSemantics
                .getSemanticsData()
                .flagsCollection
                .isEnabled,
            isNot(equals(Tristate.isTrue)),
          );
        } finally {
          semanticsHandle.dispose();
        }
      },
    );

    testWidgets(
      'TrDialog retém o foco dentro do seu FocusScope após múltiplos Tabs (focus trap)',
      (tester) async {
        final backgroundNode = FocusNode(debugLabel: 'background');
        addTearDown(backgroundNode.dispose);

        await tester.pumpWidget(
          buildTestApp(
            child: Builder(
              builder: (context) => TrButton(
                label: 'Abrir diálogo',
                focusNode: backgroundNode,
                onPressed: () {
                  showTrDialog<void>(
                    context: context,
                    builder: (dialogContext) => TrDialog(
                      title: const Text('Confirmar'),
                      body: const Text('Deseja continuar?'),
                      actions: [
                        TrButton(
                          label: 'Cancelar',
                          onPressed: () => Navigator.of(dialogContext).pop(),
                        ),
                        TrButton(
                          label: 'Confirmar',
                          onPressed: () => Navigator.of(dialogContext).pop(),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Abrir diálogo'));
        await tester.pumpAndSettle();
        expect(find.byType(TrDialog), findsOneWidget);

        for (var i = 0; i < 5; i++) {
          await tester.sendKeyEvent(LogicalKeyboardKey.tab);
          await tester.pump();
          expect(
            backgroundNode.hasPrimaryFocus,
            isFalse,
            reason: 'O foco escapou para o botão de fundo na iteração $i.',
          );
        }

        await tester.tap(find.text('Cancelar'));
        await tester.pumpAndSettle();
        expect(find.byType(TrDialog), findsNothing);
      },
    );
  });

  group('CT-030 — Rótulos acessíveis exatos e foco devolvido (Buscar/Abrir menu/Assistente)', () {
    testWidgets('CT-030: rotulos_e_foco_devolvido', (tester) async {
      final semanticsHandle = tester.ensureSemantics();
      try {
        // --- Desktop (>=600), expandido: Assistente exato; Buscar do
        // campo-gatilho presente; paleta foca o campo e Escape devolve
        // o foco ao gatilho de busca de origem.
        tester.view.physicalSize = const Size(1024, 768);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final expandedController = TrSidebarController();
        addTearDown(expandedController.dispose);
        await tester.pumpWidget(_ct030Harness(expandedController));
        await tester.pumpAndSettle();

        _expectExactButtonLabel(tester, 'Assistente');
        // Gatilho expandido é o campo de busca (ícone com label exato).
        expect(find.bySemanticsLabel('Buscar'), findsWidgets);
        expect(tester.takeException(), isNull);

        // Foco: abrir a paleta pelo gatilho foca o campo da paleta;
        // Escape (TrSidebarShortcuts) fecha e devolve o foco ao gatilho.
        await tester.tap(find.bySemanticsLabel('Buscar').first);
        await tester.pumpAndSettle();
        expect(expandedController.paletteOpen, isTrue);
        final editablesOpen = tester
            .widgetList<EditableText>(find.byType(EditableText))
            .toList();
        expect(editablesOpen, hasLength(2));
        expect(editablesOpen.last.focusNode.hasFocus, isTrue);

        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
        expect(expandedController.paletteOpen, isFalse);
        final editablesClosed = tester
            .widgetList<EditableText>(find.byType(EditableText))
            .toList();
        expect(editablesClosed, hasLength(1));
        final triggerNode = tester.getSemantics(
          find.bySemanticsLabel('Buscar').first,
        );
        expect(
          triggerNode.flagsCollection.isFocused.toString(),
          contains('isTrue'),
        );

        // --- Desktop recolhido: botão-ícone de busca com label exato.
        final collapsedController = TrSidebarController(
          initiallyExpanded: false,
        );
        addTearDown(collapsedController.dispose);
        await tester.pumpWidget(_ct030Harness(collapsedController));
        await tester.pumpAndSettle();

        _expectExactButtonLabel(tester, 'Buscar');
        _expectExactButtonLabel(tester, 'Assistente');
        expect(tester.takeException(), isNull);

        // --- Mobile 390px: Abrir menu e Assistente exatos na barra
        // inferior; Buscar exato no campo da gaveta ao abrir o menu.
        tester.view.physicalSize = const Size(390, 844);
        await tester.pump();
        final mobileController = TrSidebarController();
        addTearDown(mobileController.dispose);
        await tester.pumpWidget(_ct030Harness(mobileController));
        await tester.pumpAndSettle();

        _expectExactButtonLabel(tester, 'Abrir menu');
        _expectExactButtonLabel(tester, 'Assistente');
        expect(find.bySemanticsLabel('Abrir menu'), findsOneWidget);
        expect(find.bySemanticsLabel('Assistente'), findsOneWidget);

        await tester.tap(find.bySemanticsLabel('Abrir menu'));
        await tester.pumpAndSettle();
        expect(mobileController.drawerOpen, isTrue);
        expect(find.bySemanticsLabel('Buscar'), findsWidgets);
        expect(tester.takeException(), isNull);
      } finally {
        semanticsHandle.dispose();
      }
    });
  });
}
