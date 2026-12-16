import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  group('TrSidebar persistência (CT-010)', () {
    testWidgets('CT-010: persistencia_externa_restaura_recolhido', (
      tester,
    ) async {
      // NOTA: o corpo de testWidgets roda em zona FakeAsync; IO real
      // (dart:io) nunca completa nela. Todas as operações de filesystem
      // do harness-app são executadas via tester.runAsync (zona real).
      late Directory tmpDir;
      await tester.runAsync(() async {
        tmpDir = await Directory.systemTemp.createTemp('sidebar_test_');
      });
      addTearDown(() async {
        await tester.runAsync(() async {
          if (await tmpDir.exists()) {
            await tmpDir.delete(recursive: true);
          }
        });
      });

      final stateFile = File('${tmpDir.path}/sidebar_expanded.txt');

      Widget buildSidebar(TrSidebarController controller) {
        return buildTestApp(
          child: Scaffold(
            body: Row(
              children: [
                TrSidebar(
                  controller: controller,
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
                ),
              ],
            ),
          ),
        );
      }

      // === Cenário A: recolher via UI e gravar false ===
      final controllerA = TrSidebarController(initiallyExpanded: true);
      addTearDown(controllerA.dispose);

      await tester.pumpWidget(buildSidebar(controllerA));
      await tester.pumpAndSettle();

      // Verificar expandido inicialmente
      expect(controllerA.expanded, isTrue);
      expect(find.text('Dashboard'), findsOneWidget);

      // Recolher via UI (controller)
      controllerA.collapse();
      await tester.pumpAndSettle();

      expect(controllerA.expanded, isFalse);
      expect(find.text('Dashboard'), findsNothing);

      // Harness-app grava o estado no filesystem real
      await tester.runAsync(() async {
        await stateFile.writeAsString(controllerA.expanded.toString());
      });

      // Desmontar a árvore (simulando restart do app)
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();

      // === Cenário A (continuação): remontar lendo o arquivo ===
      late String savedValue;
      await tester.runAsync(() async {
        savedValue = await stateFile.readAsString();
      });
      final restoredExpanded = savedValue == 'true';

      final controllerA2 = TrSidebarController(
        initiallyExpanded: restoredExpanded,
      );
      addTearDown(controllerA2.dispose);

      await tester.pumpWidget(buildSidebar(controllerA2));
      await tester.pumpAndSettle();

      // Verificar restauração: recolhido
      expect(controllerA2.expanded, isFalse);
      expect(find.text('Dashboard'), findsNothing);

      // Desmontar
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();

      // === Cenário B: montar sem arquivo (default expandido) ===
      // (stateFile existe no cenário A, mas o harness-app B inicia sem
      // persistência prévia: controller novo com default expandido.)
      final controllerB = TrSidebarController(initiallyExpanded: true);
      addTearDown(controllerB.dispose);

      await tester.pumpWidget(buildSidebar(controllerB));
      await tester.pumpAndSettle();

      // Verificar: expandido por padrão
      expect(controllerB.expanded, isTrue);
      expect(find.text('Dashboard'), findsOneWidget);
    });
  });
}
