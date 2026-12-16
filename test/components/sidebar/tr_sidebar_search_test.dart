import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

/// Grupos do catálogo conhecido dos CTs de busca (1º resultado: `fila`).
List<TrSidebarGroup> _searchGroups({VoidCallback? filaOnPress}) {
  return [
    TrSidebarGroup(
      id: 'atendimento',
      label: 'Atendimento',
      children: [
        TrSidebarItem(
          id: 'fila',
          label: 'Fila',
          description: 'Operacional',
          icon: TrIcons.home,
          onPress: filaOnPress,
        ),
        const TrSidebarItem(
          id: 'conversas',
          label: 'Conversas',
          icon: TrIcons.chat,
        ),
      ],
    ),
    const TrSidebarGroup(
      id: 'admin',
      label: 'Administração',
      children: [
        TrSidebarItem(
          id: 'relatorios',
          label: 'Relatórios',
          description: 'Indicadores',
          icon: TrIcons.chart,
        ),
      ],
    ),
  ];
}

/// Harness público sob [TrSidebarShortcuts] via `MaterialApp.builder`
/// (caminho legítimo dos cards §6.6 — sem símbolo novo só para teste).
Widget _searchHarness({
  required TrSidebarController controller,
  required List<String> selecoes,
  required List<String> assistantIntencoes,
  VoidCallback? filaOnPress,
}) {
  void recordAssistant() => assistantIntencoes.add('toggle');

  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: TrTheme.light(),
    builder: (context, child) => TrSidebarShortcuts(
      controller: controller,
      onAssistantToggle: recordAssistant,
      child: child ?? const SizedBox.shrink(),
    ),
    home: Scaffold(
      body: Row(
        children: [
          TrSidebar(
            groups: _searchGroups(filaOnPress: filaOnPress),
            controller: controller,
            onDestinationSelected: selecoes.add,
            onAssistantToggle: recordAssistant,
          ),
        ],
      ),
    ),
  );
}

/// Envia um atalho com Ctrl como eventos físicos derivados (down/up).
/// Abre a paleta pelo gatilho desktop (TrTappable + AbsorbPointer).
Future<void> _tapDesktopSearchTrigger(WidgetTester tester) async {
  await tester.tap(find.bySemanticsLabel('Buscar...').first);
  await tester.pumpAndSettle();
}

Future<void> _sendCtrlKey(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
  await tester.sendKeyDownEvent(key);
  await tester.sendKeyUpEvent(key);
  await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
  await tester.pump();
}

/// Raiz (`Container`) da superfície da paleta: `Container` ancestral
/// mais próximo do campo da paleta.
Finder _paletteRoot() {
  final paletteField = find.byType(TrSearchField).last;
  return find
      .ancestor(of: paletteField, matching: find.byType(Container))
      .first;
}

/// Rótulos primários das entradas exibidas na paleta (sem hint, sem
/// secundários categoria/descrição e sem o estado vazio).
List<String> _paletteEntryLabels(WidgetTester tester) {
  return tester
      .widgetList<Text>(
        find.descendant(of: _paletteRoot(), matching: find.byType(Text)),
      )
      .map((widget) => widget.data)
      .whereType<String>()
      .where(
        (text) =>
            text != 'Buscar...' &&
            text != 'Nenhum resultado' &&
            !text.contains('•'),
      )
      .toList();
}

/// `true` se a entrada [label] da paleta está com `Semantics(selected:)`.
bool _paletteEntryIsSelected(WidgetTester tester, String label) {
  final finder = find.descendant(
    of: _paletteRoot(),
    matching: find.byWidgetPredicate(
      (widget) => widget is Semantics && widget.properties.label == label,
    ),
  );
  return tester
      .getSemantics(finder.first)
      .flagsCollection
      .isSelected
      .toString()
      .contains('isTrue');
}

void main() {
  group('TrSidebar assistente (CT-016)', () {
    testWidgets('CT-016: assistente_destacado_so_com_isopen', (tester) async {
      var assistantIsOpen = false;
      var assistantToggleCount = 0;

      await tester.pumpWidget(
        buildTestApp(
          child: StatefulBuilder(
            builder: (context, setState) {
              return Scaffold(
                body: Row(
                  children: [
                    TrSidebar(
                      groups: const [
                        TrSidebarGroup(
                          id: 'main',
                          label: 'Principal',
                          children: [
                            TrSidebarItem(
                              id: 'dashboard',
                              label: 'Dashboard',
                              icon: TrIcons.home,
                            ),
                          ],
                        ),
                      ],
                      assistantIsOpen: assistantIsOpen,
                      onAssistantToggle: () {
                        assistantToggleCount++;
                        // Não confirma o estado aqui (apenas emite intenção)
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Nó do Semantics do botão (label 'Assistente'), não o do Text.
      String assistantSelected() {
        final finder = find.ancestor(
          of: find.text('Assistente'),
          matching: find.byWidgetPredicate(
            (w) => w is Semantics && w.properties.label == 'Assistente',
          ),
        );
        return tester
            .getSemantics(finder.first)
            .flagsCollection
            .isSelected
            .toString();
      }

      // Verificar que o botão do assistente existe
      final assistantFinder = find.text('Assistente');
      expect(assistantFinder, findsOneWidget);

      // Verificar semantics selected inicial (false)
      expect(assistantSelected(), contains('isFalse'));

      // Tocar no assistente com isOpen=false (não deve destacar ainda)
      await tester.tap(assistantFinder);
      await tester.pumpAndSettle();

      expect(assistantToggleCount, 1);

      // Verificar que selected continua false (sem confirmação)
      expect(assistantSelected(), contains('isFalse'));

      // Rebuild com assistantIsOpen=true
      assistantIsOpen = true;
      await tester.pumpWidget(
        buildTestApp(
          child: Scaffold(
            body: Row(
              children: [
                TrSidebar(
                  groups: const [
                    TrSidebarGroup(
                      id: 'main',
                      label: 'Principal',
                      children: [
                        TrSidebarItem(
                          id: 'dashboard',
                          label: 'Dashboard',
                          icon: TrIcons.home,
                        ),
                      ],
                    ),
                  ],
                  assistantIsOpen: true,
                  onAssistantToggle: () {},
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Verificar que selected agora é true
      expect(assistantSelected(), contains('isTrue'));

      // Rebuild com assistantIsOpen=false novamente
      await tester.pumpWidget(
        buildTestApp(
          child: Scaffold(
            body: Row(
              children: [
                TrSidebar(
                  groups: const [
                    TrSidebarGroup(
                      id: 'main',
                      label: 'Principal',
                      children: [
                        TrSidebarItem(
                          id: 'dashboard',
                          label: 'Dashboard',
                          icon: TrIcons.home,
                        ),
                      ],
                    ),
                  ],
                  assistantIsOpen: false,
                  onAssistantToggle: () {},
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Verificar que selected voltou para false
      expect(assistantSelected(), contains('isFalse'));

      // Verificar que nenhum painel próprio foi criado
      // (o assistente não deve ter criado nenhum widget adicional além do botão)
      expect(find.byType(TrSidebar), findsOneWidget);
    });
  });

  group('TrSidebar paleta de busca (CT-011..CT-015)', () {
    testWidgets('CT-011: gatilho_busca_abre_expandido_e_recolhido', (
      tester,
    ) async {
      final selecoes = <String>[];
      final intencoes = <String>[];
      final expandedController = TrSidebarController();
      addTearDown(expandedController.dispose);

      await tester.pumpWidget(
        _searchHarness(
          controller: expandedController,
          selecoes: selecoes,
          assistantIntencoes: intencoes,
        ),
      );
      await tester.pumpAndSettle();

      // Expandido: tap no gatilho abre a paleta (campo da paleta = 2º).
      await _tapDesktopSearchTrigger(tester);

      expect(expandedController.paletteOpen, isTrue);
      expect(find.byType(TrSearchField), findsNWidgets(2));
      expect(selecoes, isEmpty);

      // Recolhido: tap na lupa abre a paleta.
      final collapsedController = TrSidebarController(initiallyExpanded: false);
      addTearDown(collapsedController.dispose);

      selecoes.clear();
      await tester.pumpWidget(
        _searchHarness(
          controller: collapsedController,
          selecoes: selecoes,
          assistantIntencoes: intencoes,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(
        find.byWidgetPredicate(
          (widget) => widget is TrIcon && widget.data == TrIcons.search,
        ),
      );
      await tester.pumpAndSettle();

      expect(collapsedController.paletteOpen, isTrue);
      expect(find.byType(TrSearchField), findsOneWidget);
      expect(selecoes, isEmpty);
    });

    testWidgets('CT-012: ctrl_k_alterna_escape_fecha_sem_navegar', (
      tester,
    ) async {
      final selecoes = <String>[];
      final intencoes = <String>[];
      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _searchHarness(
          controller: controller,
          selecoes: selecoes,
          assistantIntencoes: intencoes,
        ),
      );
      await tester.pumpAndSettle();

      final paletteStates = <bool>[];

      await _sendCtrlKey(tester, LogicalKeyboardKey.keyK);
      await tester.pumpAndSettle();
      paletteStates.add(controller.paletteOpen);

      await _sendCtrlKey(tester, LogicalKeyboardKey.keyK);
      await tester.pumpAndSettle();
      paletteStates.add(controller.paletteOpen);

      await _sendCtrlKey(tester, LogicalKeyboardKey.keyK);
      await tester.pumpAndSettle();
      paletteStates.add(controller.paletteOpen);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      paletteStates.add(controller.paletteOpen);

      expect(paletteStates, [true, false, true, false]);
      expect(selecoes, isEmpty);
      // Página intacta: o destino corrente da sidebar não mudou.
      expect(find.text('Fila'), findsWidgets);

      // Fechar pelo Escape devolve o foco ao gatilho de busca (TrTappable).
      final trigger = tester.widget<TrTappable>(
        find.descendant(
          of: find.bySemanticsLabel('Buscar...').first,
          matching: find.byType(TrTappable),
        ),
      );
      expect(trigger.focusNode?.hasFocus, isTrue);
    });

    testWidgets('CT-013: filtro_destaca_primeiro_sem_match_vazio', (
      tester,
    ) async {
      final selecoes = <String>[];
      final intencoes = <String>[];
      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _searchHarness(
          controller: controller,
          selecoes: selecoes,
          assistantIntencoes: intencoes,
        ),
      );
      await tester.pumpAndSettle();

      await _tapDesktopSearchTrigger(tester);

      // Ao abrir, o 1º resultado (fila) nasce destacado.
      expect(_paletteEntryIsSelected(tester, 'Fila'), isTrue);
      expect(_paletteEntryIsSelected(tester, 'Conversas'), isFalse);

      // ↑/↓ movem o destaque sem sair do teclado.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(_paletteEntryIsSelected(tester, 'Conversas'), isTrue);
      expect(_paletteEntryIsSelected(tester, 'Fila'), isFalse);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(_paletteEntryIsSelected(tester, 'Fila'), isTrue);

      // Filtro por termo mantém só os ids do termo (label Fila -> id fila).
      await tester.enterText(find.byType(TrSearchField).last, 'fila');
      await tester.pumpAndSettle();

      expect(_paletteEntryLabels(tester), ['Fila']);
      expect(_paletteEntryIsSelected(tester, 'Fila'), isTrue);

      // Sem match: zero itens e estado vazio, sem lista residual.
      await tester.enterText(find.byType(TrSearchField).last, 'xyz-sem-match');
      await tester.pumpAndSettle();

      expect(_paletteEntryLabels(tester), isEmpty);
      expect(find.text('Nenhum resultado'), findsOneWidget);
      expect(selecoes, isEmpty);

      // Enter seleciona o destacado, fecha e emite o id exato 1×.
      await tester.enterText(find.byType(TrSearchField).last, 'fila');
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      expect(selecoes, ['fila']);
      expect(controller.paletteOpen, isFalse);
    });

    testWidgets('CT-014: selecionar_fecha_e_navega', (tester) async {
      final selecoes = <String>[];
      final intencoes = <String>[];
      var itemOnPressCount = 0;
      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _searchHarness(
          controller: controller,
          selecoes: selecoes,
          assistantIntencoes: intencoes,
          filaOnPress: () => itemOnPressCount++,
        ),
      );
      await tester.pumpAndSettle();

      await _tapDesktopSearchTrigger(tester);

      await tester.tap(
        find.descendant(of: _paletteRoot(), matching: find.text('Fila')),
      );
      await tester.pumpAndSettle();

      expect(selecoes, ['fila']);
      expect(itemOnPressCount, 1);
      expect(controller.paletteOpen, isFalse);
      // Restou apenas o campo-gatilho da sidebar.
      expect(find.byType(TrSearchField), findsOneWidget);
    });

    testWidgets('CT-015: assistente_botao_e_ctrl_j_intencao', (tester) async {
      final selecoes = <String>[];
      final intencoes = <String>[];
      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _searchHarness(
          controller: controller,
          selecoes: selecoes,
          assistantIntencoes: intencoes,
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Assistente'));
      await tester.pumpAndSettle();
      expect(intencoes, hasLength(1));

      await _sendCtrlKey(tester, LogicalKeyboardKey.keyJ);
      await tester.pumpAndSettle();

      expect(intencoes, hasLength(2));
      expect(selecoes, isEmpty);
      // Página intacta: nenhum destino foi trocado pelas intenções.
      expect(find.text('Fila'), findsWidgets);
    });
  });
}
