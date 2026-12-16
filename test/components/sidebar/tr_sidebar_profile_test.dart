import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  group('TrSidebar perfil (CT-019, CT-020)', () {
    testWidgets('CT-019: perfil_menu_exato_e_item_emite_acao', (tester) async {
      // Aumentar a área visível para o popup não ficar fora da tela
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final profileCallbacks = <String>[];
      final destinationSelections = <String>[];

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
                  profile: const TrSidebarUserProfile(
                    name: 'Maria Silva',
                    subtitle: 'Empresa ACME',
                  ),
                  profileMenuItems: const [
                    TrSidebarProfileMenuItem(id: 'perfil', label: 'Meu perfil'),
                    TrSidebarProfileMenuItem(
                      id: 'darkTheme',
                      label: 'Tema escuro',
                    ),
                    TrSidebarProfileMenuItem(
                      id: 'preferences',
                      label: 'Preferências',
                    ),
                    TrSidebarProfileMenuItem(id: 'signOut', label: 'Sair'),
                  ],
                  onProfileItemPressed: profileCallbacks.add,
                  onDestinationSelected: destinationSelections.add,
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Abrir o menu do perfil
      await tester.tap(find.text('Maria Silva'));
      await tester.pumpAndSettle();

      // Verificar que os 4 itens estão presentes
      expect(find.text('Meu perfil'), findsOneWidget);
      expect(find.text('Tema escuro'), findsOneWidget);
      expect(find.text('Preferências'), findsOneWidget);
      expect(find.text('Sair'), findsOneWidget);

      // Tocar em "Sair"
      await tester.tap(find.text('Sair'));
      await tester.pumpAndSettle();

      // Verificar callbacks: perfil emitiu 1x, sem navegação
      expect(profileCallbacks, ['signOut']);
      expect(destinationSelections, isEmpty);

      // Menu deve estar fechado
      expect(find.text('Meu perfil'), findsNothing);
      expect(find.text('Sair'), findsNothing);
    });

    testWidgets('CT-020: escape_fecha_perfil_sem_efeito', (tester) async {
      final profileCallbacks = <String>[];
      final destinationSelections = <String>[];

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
                  profile: const TrSidebarUserProfile(name: 'João Santos'),
                  profileMenuItems: const [
                    TrSidebarProfileMenuItem(id: 'perfil', label: 'Perfil'),
                    TrSidebarProfileMenuItem(id: 'signOut', label: 'Sair'),
                  ],
                  onProfileItemPressed: profileCallbacks.add,
                  onDestinationSelected: destinationSelections.add,
                ),
              ],
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      // Abrir o menu do perfil
      await tester.tap(find.text('João Santos'));
      await tester.pumpAndSettle();

      // Verificar que o menu está aberto
      expect(find.text('Perfil'), findsOneWidget);
      expect(find.text('Sair'), findsOneWidget);

      // Enviar Escape
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();

      // Verificar: menu fechado, zero callbacks, zero seleções
      expect(find.text('Perfil'), findsNothing);
      expect(find.text('Sair'), findsNothing);
      expect(profileCallbacks, isEmpty);
      expect(destinationSelections, isEmpty);
    });

    testWidgets('CT-033: abrir_paleta_fecha_popup_perfil', (tester) async {
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final profileCallbacks = <String>[];
      final selecoes = <String>[];
      final controller = TrSidebarController();
      addTearDown(controller.dispose);

      // Harness público sob TrSidebarShortcuts via MaterialApp.builder.
      await tester.pumpWidget(
        MaterialApp(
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
                  controller: controller,
                  profile: const TrSidebarUserProfile(name: 'Maria Silva'),
                  profileMenuItems: const [
                    TrSidebarProfileMenuItem(id: 'perfil', label: 'Perfil'),
                    TrSidebarProfileMenuItem(id: 'signOut', label: 'Sair'),
                  ],
                  onProfileItemPressed: profileCallbacks.add,
                  onDestinationSelected: selecoes.add,
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Popup do perfil aberto.
      await tester.tap(find.text('Maria Silva'));
      await tester.pumpAndSettle();
      expect(find.text('Sair'), findsOneWidget);
      expect(controller.paletteOpen, isFalse);

      // Ctrl+K abre a paleta e fecha o popup (§3.3 item 7).
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.keyK);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.keyK);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pumpAndSettle();

      expect(controller.paletteOpen, isTrue);
      expect(find.text('Sair'), findsNothing);
      expect(find.text('Perfil'), findsNothing);
      expect(selecoes, isEmpty);
      expect(profileCallbacks, isEmpty);
    });
  });
}
