import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

/// Fluxos E2E mobile completos (CT-028/CT-029) sobre a árvore real:
/// [TrSidebarShortcuts] na raiz via `MaterialApp.builder` + [TrSidebar]
/// com grupos, perfil, utilitários e destinos principais. O harness
/// simula o app consumidor: a cada seleção troca a página exibida e
/// confirma o novo `currentDestinationId` na sidebar.

const _mobileBarKey = ValueKey<String>('TrSidebarMobileBar');
const _drawerKey = ValueKey<String>('TrSidebarDrawer');
const _drawerSearchKey = ValueKey<String>('TrSidebarDrawerSearchField');
const _hostPageKey = ValueKey<String>('host_page_marker');

/// Par canônico do harness mobile para a folha do grupo Atendimento.
const _filaId = 'fila-de-atendimento';
const _filaLabel = 'Fila de atendimento';
const _conversasId = 'conversas';
const _conversasLabel = 'Conversas';

/// Perfil da conta exibido ao fim da gaveta.
const _e2eProfile = TrSidebarUserProfile(
  name: 'Marina Duarte',
  subtitle: 'Operacional',
  badgeText: 'Ativa',
);

/// Grupos do harness E2E mobile (folha canônica: `fila-de-atendimento`).
List<TrSidebarGroup> _e2eGroups() {
  return const [
    TrSidebarGroup(
      id: 'atendimento',
      label: 'Atendimento',
      children: [
        TrSidebarItem(id: _filaId, label: _filaLabel, icon: TrIcons.home),
        TrSidebarItem(
          id: _conversasId,
          label: _conversasLabel,
          icon: TrIcons.chat,
        ),
      ],
    ),
    TrSidebarGroup(
      id: 'admin',
      label: 'Administração',
      children: [
        TrSidebarItem(
          id: 'relatorios',
          label: 'Relatórios',
          icon: TrIcons.chart,
        ),
      ],
    ),
  ];
}

/// Harness completo de app consumidor: guarda o destino corrente
/// confirmado ([currentDestinationId] da sidebar) e exibe a página
/// correspondente (marcada por [_hostPageKey] com o id como texto).
class _MobileE2eApp extends StatefulWidget {
  const _MobileE2eApp({required this.controller, required this.selecoes});

  final TrSidebarController controller;

  /// Contador/registro de seleções emitidas por [TrSidebar].
  final List<String> selecoes;

  @override
  State<_MobileE2eApp> createState() => _MobileE2eAppState();
}

class _MobileE2eAppState extends State<_MobileE2eApp> {
  /// Destino inicial confirmado pelo app (diferente da folha dos fluxos,
  /// para evidenciar a troca de página e o destaque na barra ao fim).
  String _currentDestinationId = _conversasId;

  void _handleDestinationSelected(String id) {
    widget.selecoes.add(id);
    setState(() => _currentDestinationId = id);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: TrTheme.light(),
      builder: (context, child) => TrSidebarShortcuts(
        controller: widget.controller,
        child: child ?? const SizedBox.shrink(),
      ),
      home: Scaffold(
        body: Row(
          children: [
            TrSidebar(
              groups: _e2eGroups(),
              controller: widget.controller,
              currentDestinationId: _currentDestinationId,
              onDestinationSelected: _handleDestinationSelected,
              primaryDestinationIds: const [_filaId, _conversasId],
              assistantIsOpen: false,
              onAssistantToggle: () {},
              profile: _e2eProfile,
              utilities: const [
                TrSidebarUtility(
                  id: 'notificacoes',
                  icon: TrIcons.bell,
                  label: 'Notificações',
                ),
              ],
              onUtilityPressed: (_) {},
            ),
            Expanded(
              child: ColoredBox(
                color: const Color(0xFFEEEEEE),
                child: Center(
                  child: Text(_currentDestinationId, key: _hostPageKey),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Viewport mobile de 390px via `tester.view` (padrão dos CTs mobile).
void _setMobile390(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

/// `true` se o destino de [label] na barra inferior mobile está com
/// `Semantics(selected: true)`.
bool _barDestinationIsSelected(WidgetTester tester, String label) {
  final finder = find.descendant(
    of: find.byKey(_mobileBarKey),
    matching: find.byWidgetPredicate(
      (widget) => widget is Semantics && widget.properties.label == label,
    ),
  );
  final flags = tester.getSemantics(finder.first).flagsCollection;
  return flags.isSelected.toString().contains('isTrue');
}

/// Campo editável da paleta (o gatilho da gaveta é `readOnly`).
Finder _paletteField() {
  return find.byWidgetPredicate(
    (widget) => widget is TrSearchField && !widget.readOnly,
  );
}

/// Raiz (`Container`) da superfície da paleta: `Container` ancestral
/// mais próximo do campo editável da paleta.
Finder _paletteRoot() {
  return find
      .ancestor(of: _paletteField(), matching: find.byType(Container))
      .first;
}

void main() {
  group('TrSidebar fluxo mobile E2E (CT-028/CT-029)', () {
    testWidgets('CT-028: barra_gaveta_grupo_folha_troca_pagina_uma_vez', (
      tester,
    ) async {
      _setMobile390(tester);
      final selecoes = <String>[];
      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _MobileE2eApp(controller: controller, selecoes: selecoes),
      );
      await tester.pumpAndSettle();

      // Pré-condição: página inicial confirmada é Conversas; a fila
      // ainda não está destacada na barra.
      expect(find.byKey(_hostPageKey), findsOneWidget);
      expect(find.text(_conversasId), findsOneWidget);
      expect(_barDestinationIsSelected(tester, _filaLabel), isFalse);
      expect(_barDestinationIsSelected(tester, _conversasLabel), isTrue);
      expect(controller.drawerOpen, isFalse);
      expect(controller.paletteOpen, isFalse);
      expect(selecoes, isEmpty);

      // 1) Tap em "Abrir menu" (barra inferior): gaveta abre na raiz.
      await tester.tap(find.bySemanticsLabel('Abrir menu'));
      await tester.pumpAndSettle();
      expect(controller.drawerOpen, isTrue);
      expect(find.byKey(_drawerKey), findsOneWidget);

      // 2) Tap no grupo Atendimento: drill-down sem navegar ainda.
      await tester.tap(find.text('Atendimento'));
      await tester.pumpAndSettle();
      expect(controller.drawerGroupId, 'atendimento');
      expect(controller.drawerOpen, isTrue);
      expect(selecoes, isEmpty);
      expect(find.text(_conversasId), findsOneWidget);

      // 3) Tap na folha "Fila de atendimento": emite 1× e fecha a gaveta.
      await tester.tap(
        find.descendant(
          of: find.byKey(_drawerKey),
          matching: find.text(_filaLabel),
        ),
      );
      await tester.pumpAndSettle();

      // O harness trocou a página e confirmou o destino corrente.
      expect(selecoes, [_filaId]);
      expect(find.text(_filaId), findsOneWidget);
      expect(controller.drawerOpen, isFalse);
      expect(find.byKey(_drawerKey), findsNothing);
      // Barra inferior: fila destacada, Conversas não.
      expect(_barDestinationIsSelected(tester, _filaLabel), isTrue);
      expect(_barDestinationIsSelected(tester, _conversasLabel), isFalse);
      expect(tester.takeException(), isNull);
    });

    testWidgets('CT-029: gesto_borda_busca_paleta_seleciona_uma_vez', (
      tester,
    ) async {
      _setMobile390(tester);
      final selecoes = <String>[];
      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _MobileE2eApp(controller: controller, selecoes: selecoes),
      );
      await tester.pumpAndSettle();
      expect(controller.drawerOpen, isFalse);
      expect(controller.paletteOpen, isFalse);
      expect(selecoes, isEmpty);

      // 1) Drag da borda esquerda (x≈2 → x≈150, y≈400): abre a gaveta.
      await tester.dragFrom(const Offset(2, 400), const Offset(150, 0));
      await tester.pumpAndSettle();
      expect(controller.drawerOpen, isTrue);
      expect(find.byKey(_drawerKey), findsOneWidget);
      expect(selecoes, isEmpty);

      // 2) Tap no campo de busca da gaveta: paleta por cima da gaveta,
      // que continua aberta.
      await tester.tap(find.byKey(_drawerSearchKey));
      await tester.pumpAndSettle();
      expect(controller.paletteOpen, isTrue);
      expect(controller.drawerOpen, isTrue);
      expect(selecoes, isEmpty);

      // 3) Digita 'fila' na paleta e toca no resultado.
      await tester.enterText(_paletteField(), 'fila');
      await tester.pumpAndSettle();
      expect(controller.paletteOpen, isTrue);
      expect(controller.drawerOpen, isTrue);
      expect(selecoes, isEmpty);
      expect(
        find.descendant(of: _paletteRoot(), matching: find.text(_filaLabel)),
        findsOneWidget,
      );

      await tester.tap(
        find.descendant(of: _paletteRoot(), matching: find.text(_filaLabel)),
      );
      await tester.pumpAndSettle();

      // Seleção emite o destino 1× (harness confirma a página) e fecha
      // a paleta.
      expect(selecoes, [_filaId]);
      expect(find.text(_filaId), findsOneWidget);
      expect(controller.paletteOpen, isFalse);
      expect(tester.takeException(), isNull);
    });
  });
}
