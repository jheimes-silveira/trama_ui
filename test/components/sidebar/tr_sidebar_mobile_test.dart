import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

const _desktopRailKey = ValueKey<String>('TrSidebarDesktopRail');
const _mobileBarKey = ValueKey<String>('TrSidebarMobileBar');
const _hostShellKey = ValueKey<String>('host_shell_marker');
const _drawerKey = ValueKey<String>('TrSidebarDrawer');
const _drawerSearchKey = ValueKey<String>('TrSidebarDrawerSearchField');
const _drawerAccountKey = ValueKey<String>('TrSidebarDrawerAccountRow');
const _drawerGroupTitleKey = ValueKey<String>('TrSidebarDrawerGroupTitle');

ValueKey<String> _drawerSectionKey(String groupId) =>
    ValueKey<String>('TrSidebarDrawerSection-$groupId');

/// Perfil da conta exibido ao fim da gaveta (iniciais derivadas: `MD`).
const _drawerProfile = TrSidebarUserProfile(
  name: 'Marina Duarte',
  subtitle: 'Operacional',
  badgeText: 'Ativa',
);

/// Grupos do harness mobile (destino corrente: `fila`).
List<TrSidebarGroup> _mobileGroups() {
  return const [
    TrSidebarGroup(
      id: 'atendimento',
      label: 'Atendimento',
      children: [
        TrSidebarItem(id: 'fila', label: 'Fila', icon: TrIcons.home),
        TrSidebarItem(id: 'conversas', label: 'Conversas', icon: TrIcons.chat),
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

/// Harness público: `TrSidebar` + marcador do shell anfitrião ao lado
/// (apresentação única do anfitrião no CT-022). Com [withShortcuts], o
/// `TrSidebarShortcuts` público envolve a raiz via `MaterialApp.builder`
/// (mesmo caminho dos CTs de busca — sem símbolo novo só para teste).
Widget _mobileHarness({
  required TrSidebarController controller,
  bool mobilePresentationEnabled = true,
  VoidCallback? onAssistantToggle,
  List<String>? selecoes,
  List<TrSidebarGroup>? groups,
  TrSidebarUserProfile? profile,
  bool withShortcuts = false,
}) {
  final content = Scaffold(
    body: Row(
      children: [
        TrSidebar(
          groups: groups ?? _mobileGroups(),
          controller: controller,
          currentDestinationId: 'fila',
          onDestinationSelected: selecoes?.add,
          primaryDestinationIds: const ['fila', 'conversas'],
          assistantIsOpen: false,
          onAssistantToggle: onAssistantToggle ?? () {},
          mobilePresentationEnabled: mobilePresentationEnabled,
          profile: profile,
        ),
        const Expanded(
          child: ColoredBox(
            key: _hostShellKey,
            color: Color(0xFFEEEEEE),
            child: SizedBox.expand(),
          ),
        ),
      ],
    ),
  );
  if (!withShortcuts) {
    return buildTestApp(child: content);
  }
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: TrTheme.light(),
    builder: (context, child) => TrSidebarShortcuts(
      controller: controller,
      child: child ?? const SizedBox.shrink(),
    ),
    home: content,
  );
}

/// Viewport mobile de 390px via `tester.view` (padrão dos CTs mobile).
void _setMobile390(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

/// Abre a gaveta pelo botão de menu da barra inferior.
Future<void> _openDrawerViaMenu(WidgetTester tester) async {
  await tester.tap(find.bySemanticsLabel('Abrir menu'));
  await tester.pumpAndSettle();
}

/// `true` se o nó `Semantics` de [label] está com `selected == true`.
bool _isSelected(WidgetTester tester, String label) {
  final finder = find.byWidgetPredicate(
    (widget) => widget is Semantics && widget.properties.label == label,
  );
  return tester
      .getSemantics(finder.first)
      .flagsCollection
      .isSelected
      .toString()
      .contains('isTrue');
}

/// Harness envolvido por [MediaQuery] (padrão dos exemplos web) em vez de
/// apenas `tester.view.physicalSize`.
Widget _mobileHarnessWithMediaQuery({
  required TrSidebarController controller,
  required Size simulatedSize,
}) {
  return MediaQuery(
    data: MediaQueryData(size: simulatedSize),
    child: _mobileHarness(controller: controller, profile: _drawerProfile),
  );
}

void main() {
  group('TrSidebar modo mobile (CT-021/CT-022)', () {
    testWidgets('CT-021: breakpoint_binario_599_600', (tester) async {
      tester.view.physicalSize = const Size(599, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(_mobileHarness(controller: controller));
      await tester.pumpAndSettle();

      // 599px (< breakpoint default 600): sem faixa, barra presente.
      expect(find.byKey(_desktopRailKey), findsNothing);
      expect(find.byKey(_mobileBarKey), findsOneWidget);
      expect(find.bySemanticsLabel('Abrir menu'), findsOneWidget);
      expect(find.bySemanticsLabel('Assistente'), findsOneWidget);
      // Corrente destacado na barra; demais destinos não.
      expect(_isSelected(tester, 'Fila'), isTrue);
      expect(_isSelected(tester, 'Conversas'), isFalse);

      // 600px (>= breakpoint): faixa desktop de volta, sem barra.
      tester.view.physicalSize = const Size(600, 800);
      await tester.pump();
      await tester.pumpAndSettle();

      expect(find.byKey(_desktopRailKey), findsOneWidget);
      expect(find.byKey(_mobileBarKey), findsNothing);
    });

    testWidgets(
      'CT-021b: media_query_override_alinha_gaveta_e_barra',
      (tester) async {
        tester.view.physicalSize = const Size(1200, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final controller = TrSidebarController();
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          _mobileHarnessWithMediaQuery(
            controller: controller,
            simulatedSize: const Size(390, 844),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(_desktopRailKey), findsNothing);
        expect(find.byKey(_mobileBarKey), findsOneWidget);

        await _openDrawerViaMenu(tester);
        expect(tester.getSize(find.byKey(_drawerSearchKey)).width, 390);
      },
    );

    testWidgets('CT-022: mobile_presentation_enabled_false_suprime_barra', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _mobileHarness(
          controller: controller,
          mobilePresentationEnabled: false,
        ),
      );
      await tester.pumpAndSettle();

      // Nenhuma camada mobile própria (barra/gaveta via portal); a faixa
      // desktop permanece presente em qualquer largura — quem decide onde
      // apresentá-la (inline/Drawer) é o shell anfitrião no harness.
      expect(find.byKey(_mobileBarKey), findsNothing);
      expect(find.byKey(_drawerKey), findsNothing);
      expect(find.byKey(_desktopRailKey), findsOneWidget);
      expect(find.bySemanticsLabel('Abrir menu'), findsNothing);
      expect(controller.drawerOpen, isFalse);
      expect(find.byKey(_hostShellKey), findsOneWidget);
    });
  });

  group('TrSidebar gaveta mobile (CT-023..CT-027, CT-031)', () {
    testWidgets('CT-023: botao_menu_gaveta_completa', (tester) async {
      _setMobile390(tester);
      final selecoes = <String>[];
      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _mobileHarness(
          controller: controller,
          selecoes: selecoes,
          profile: _drawerProfile,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byKey(_drawerKey), findsNothing);

      await _openDrawerViaMenu(tester);

      expect(controller.drawerOpen, isTrue);
      expect(find.byKey(_drawerKey), findsOneWidget);
      // Busca da gaveta em largura total (390px).
      expect(tester.getSize(find.byKey(_drawerSearchKey)).width, 390);
      // Seções = grupos na ordem declarada, exatamente 1× cada.
      expect(find.byKey(_drawerSectionKey('atendimento')), findsOneWidget);
      expect(find.byKey(_drawerSectionKey('admin')), findsOneWidget);
      expect(find.text('Atendimento'), findsOneWidget);
      expect(find.text('Administração'), findsOneWidget);
      // Linha da conta ao fim: após as seções, com iniciais derivadas,
      // nome, subtítulo e selo exato do app.
      expect(find.byKey(_drawerAccountKey), findsOneWidget);
      expect(
        tester.getTopLeft(find.byKey(_drawerAccountKey)).dy,
        greaterThan(
          tester.getTopLeft(find.byKey(_drawerSectionKey('admin'))).dy,
        ),
      );
      expect(find.text('Marina Duarte'), findsOneWidget);
      expect(find.text('Operacional'), findsOneWidget);
      expect(find.text('MD'), findsOneWidget);
      expect(find.text('Ativa'), findsOneWidget);
      expect(selecoes, isEmpty);
      expect(tester.takeException(), isNull);
    });

    testWidgets('CT-024: gesto_borda_abre_centro_nao', (tester) async {
      _setMobile390(tester);
      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(_mobileHarness(controller: controller));
      await tester.pumpAndSettle();
      expect(controller.drawerOpen, isFalse);

      // Drag a partir da borda esquerda (2px) abre a gaveta.
      await tester.dragFrom(const Offset(2, 400), const Offset(150, 0));
      await tester.pumpAndSettle();
      expect(controller.drawerOpen, isTrue);
      expect(find.byKey(_drawerKey), findsOneWidget);

      // Fecha e arrasta do centro da tela: nunca abre.
      await tester.tap(find.bySemanticsLabel('Fechar'));
      await tester.pumpAndSettle();
      expect(controller.drawerOpen, isFalse);

      await tester.dragFrom(const Offset(195, 400), const Offset(145, 0));
      await tester.pumpAndSettle();
      expect(controller.drawerOpen, isFalse);
      expect(find.byKey(_drawerKey), findsNothing);
    });

    testWidgets('CT-025: busca_gaveta_paleta_escape_precedencia', (
      tester,
    ) async {
      _setMobile390(tester);
      final selecoes = <String>[];
      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _mobileHarness(
          controller: controller,
          selecoes: selecoes,
          profile: _drawerProfile,
          withShortcuts: true,
        ),
      );
      await tester.pumpAndSettle();

      await _openDrawerViaMenu(tester);
      expect(controller.drawerOpen, isTrue);
      expect(controller.paletteOpen, isFalse);

      // Tap na busca da gaveta: paleta por cima, gaveta intacta.
      await tester.tap(find.byKey(_drawerSearchKey));
      await tester.pumpAndSettle();
      expect(controller.drawerOpen, isTrue);
      expect(controller.paletteOpen, isTrue);
      expect(selecoes, isEmpty);

      // 1º Escape fecha só a paleta.
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(controller.paletteOpen, isFalse);
      expect(controller.drawerOpen, isTrue);
      expect(selecoes, isEmpty);

      // 2º Escape fecha a gaveta.
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(controller.drawerOpen, isFalse);
      expect(find.byKey(_drawerKey), findsNothing);
      expect(selecoes, isEmpty);
    });

    testWidgets('CT-026: drill_down_sem_navegar_voltar_e_folha', (
      tester,
    ) async {
      _setMobile390(tester);
      final selecoes = <String>[];
      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _mobileHarness(
          controller: controller,
          selecoes: selecoes,
          profile: _drawerProfile,
        ),
      );
      await tester.pumpAndSettle();
      await _openDrawerViaMenu(tester);

      // Tap no grupo: drill-down sem nenhuma seleção (RN-08).
      await tester.tap(find.text('Atendimento'));
      await tester.pumpAndSettle();
      expect(controller.drawerGroupId, 'atendimento');
      expect(controller.drawerOpen, isTrue);
      expect(selecoes, isEmpty);
      expect(find.byKey(_drawerGroupTitleKey), findsOneWidget);
      expect(find.text('Atendimento'), findsOneWidget);

      // Voltar: limpa o grupo sem fechar a gaveta.
      await tester.tap(find.bySemanticsLabel('Voltar'));
      await tester.pumpAndSettle();
      expect(controller.drawerGroupId, isNull);
      expect(controller.drawerOpen, isTrue);
      expect(selecoes, isEmpty);
      expect(find.byKey(_drawerSectionKey('atendimento')), findsOneWidget);

      // Drill de novo e tap na folha: emite 1× e fecha a gaveta.
      await tester.tap(find.text('Atendimento'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byKey(_drawerKey),
          matching: find.text('Fila'),
        ),
      );
      await tester.pumpAndSettle();
      expect(selecoes, ['fila']);
      expect(controller.drawerOpen, isFalse);
      expect(find.byKey(_drawerKey), findsNothing);
    });

    testWidgets('CT-027: mobile_arvore_vazia_grupo_sem_destino_nao_quebra', (
      tester,
    ) async {
      _setMobile390(tester);

      // Subcenário A: groups == [] — gaveta sem seções, sem exceção.
      final controllerA = TrSidebarController();
      addTearDown(controllerA.dispose);
      await tester.pumpWidget(
        _mobileHarness(
          controller: controllerA,
          groups: const [],
          profile: _drawerProfile,
        ),
      );
      await tester.pumpAndSettle();
      await _openDrawerViaMenu(tester);

      expect(controllerA.drawerOpen, isTrue);
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget.key is ValueKey<String> &&
              (widget.key! as ValueKey<String>).value.startsWith(
                'TrSidebarDrawerSection-',
              ),
        ),
        findsNothing,
      );
      expect(tester.takeException(), isNull);

      // Subcenário B: grupo navegável sem destinationId — o drill não
      // navega no tap do grupo; só a folha emite, 1×.
      final selecoes = <String>[];
      final controllerB = TrSidebarController();
      addTearDown(controllerB.dispose);
      await tester.pumpWidget(
        _mobileHarness(
          controller: controllerB,
          selecoes: selecoes,
          profile: _drawerProfile,
          groups: const [
            TrSidebarGroup(
              id: 'suporte',
              label: 'Suporte',
              mode: TrSidebarGroupMode.navigable,
              children: [TrSidebarItem(id: 'chamados', label: 'Chamados')],
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      await _openDrawerViaMenu(tester);

      await tester.tap(find.text('Suporte'));
      await tester.pumpAndSettle();
      expect(controllerB.drawerGroupId, 'suporte');
      expect(selecoes, isEmpty);

      await tester.tap(
        find.descendant(
          of: find.byKey(_drawerKey),
          matching: find.text('Chamados'),
        ),
      );
      await tester.pumpAndSettle();
      expect(selecoes, ['chamados']);
      expect(controllerB.drawerOpen, isFalse);
      expect(tester.takeException(), isNull);
    });

    testWidgets('CT-031: desmontar_com_gaveta_paleta_abertas_limpa_overlay', (
      tester,
    ) async {
      _setMobile390(tester);
      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _mobileHarness(
          controller: controller,
          profile: _drawerProfile,
          withShortcuts: true,
        ),
      );
      await tester.pumpAndSettle();
      await _openDrawerViaMenu(tester);
      await tester.tap(find.byKey(_drawerSearchKey));
      await tester.pumpAndSettle();
      expect(controller.drawerOpen, isTrue);
      expect(controller.paletteOpen, isTrue);
      expect(find.byKey(_drawerKey), findsOneWidget);

      // Desmonta o sidebar com gaveta + paleta abertas: sem exceção e
      // sem overlay órfão.
      await tester.pumpWidget(const MaterialApp(home: SizedBox.shrink()));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byKey(_drawerKey), findsNothing);

      // Remontagem limpa (controller novo) nasce fechada.
      final freshController = TrSidebarController();
      addTearDown(freshController.dispose);
      await tester.pumpWidget(
        _mobileHarness(
          controller: freshController,
          profile: _drawerProfile,
          withShortcuts: true,
        ),
      );
      await tester.pumpAndSettle();
      expect(freshController.drawerOpen, isFalse);
      expect(freshController.paletteOpen, isFalse);
      expect(find.byKey(_drawerKey), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });
}
