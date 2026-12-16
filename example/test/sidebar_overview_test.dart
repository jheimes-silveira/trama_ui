import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trama_ui_example/presentation/pages/navigation/sidebar/sidebar_overview.dart';

void main() {
  Widget buildTestApp() {
    return const MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: 1280,
          height: 1200,
          child: SidebarOverviewPage(),
        ),
      ),
    );
  }

  group('SidebarOverviewPage — níveis, subníveis e expandir/recolher', () {
    testWidgets(
      'abre painel de subníveis ao selecionar CRM e Configurações, e fecha ao voltar para Início',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 1200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(buildTestApp());
        await tester.pumpAndSettle();

        // Estado inicial: Início selecionado, sem subpainel aberto
        expect(find.text('Início'), findsOneWidget);
        expect(find.text('CRM'), findsOneWidget);
        expect(
          find.byKey(const ValueKey<String>('TrSidebarSubPanel-crm')),
          findsNothing,
        );

        // Seleciona CRM -> abre subpainel com subníveis e seção COMISSÕES
        await tester.tap(find.text('CRM'));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('TrSidebarSubPanel-crm')),
          findsOneWidget,
        );
        expect(find.text('Funil de Vendas'), findsOneWidget);
        expect(find.text('Contatos'), findsOneWidget);
        expect(find.text('COMISSÕES'), findsOneWidget);
        expect(find.text('Minhas Comissões'), findsOneWidget);

        // Seleciona um subnível (Minhas Comissões) -> mantém subpainel CRM aberto
        await tester.tap(find.text('Minhas Comissões'));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('TrSidebarSubPanel-crm')),
          findsOneWidget,
        );
        expect(
          find.textContaining('crm-minhas-comissoes'),
          findsWidgets,
        );

        // Troca para Configurações -> rola a lista da sidebar para exibir Configurações e abre subpainel
        final railListView = find.descendant(
          of: find.byKey(const ValueKey<String>('TrSidebarDesktopRail')),
          matching: find.byType(ListView),
        );
        await tester.drag(railListView, const Offset(0, -160));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Configurações'));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('TrSidebarSubPanel-crm')),
          findsNothing,
        );
        expect(
          find.byKey(const ValueKey<String>('TrSidebarSubPanel-configuracoes')),
          findsOneWidget,
        );
        expect(find.text('CANAIS'), findsOneWidget);
        expect(find.text('ADMINISTRAÇÃO'), findsOneWidget);
        expect(find.text('Usuários'), findsOneWidget);

        // Volta para Início -> fecha subpainel
        await tester.drag(railListView, const Offset(0, 160));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Início'));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('TrSidebarSubPanel-configuracoes')),
          findsNothing,
        );
      },
    );

    testWidgets(
      'recolhe e expande o menu lateral pelo botão integrado mantendo subníveis funcionais',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(buildTestApp());
        await tester.pumpAndSettle();

        final railFinder = find.byKey(
          const ValueKey<String>('TrSidebarDesktopRail'),
        );
        final collapseButtonFinder = find.byKey(
          const ValueKey<String>('TrSidebarCollapseButton'),
        );

        expect(collapseButtonFinder, findsOneWidget);

        // Expandido inicialmente (largura 260)
        expect(tester.getSize(railFinder).width, 260);
        expect(find.text('Falar com a IA'), findsOneWidget);

        // Recolhe o menu lateral
        await tester.tap(collapseButtonFinder);
        await tester.pumpAndSettle();

        expect(tester.getSize(railFinder).width, 56);
        expect(find.text('Falar com a IA'), findsNothing);

        // Expande novamente
        await tester.tap(collapseButtonFinder);
        await tester.pumpAndSettle();

        expect(tester.getSize(railFinder).width, 260);
        expect(find.text('Falar com a IA'), findsOneWidget);
      },
    );

    testWidgets(
      'recolhe e expande o painel de submenu e seções internas (COMISSÕES)',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 1200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(buildTestApp());
        await tester.pumpAndSettle();

        // Abre o submenu CRM
        await tester.tap(find.text('CRM'));
        await tester.pumpAndSettle();

        final subPanelFinder = find.byKey(
          const ValueKey<String>('TrSidebarSubPanel-crm'),
        );
        final subPanelCollapseBtn = find.byKey(
          const ValueKey<String>('TrSidebarSubPanelCollapseButton'),
        );
        final comissoesToggle = find.byKey(
          const ValueKey<String>('TrSidebarSubGroupToggle-crm-comissoes'),
        );

        expect(tester.getSize(subPanelFinder).width, 220);
        expect(find.text('Funil de Vendas'), findsOneWidget);
        expect(find.text('Minhas Comissões'), findsOneWidget);

        // Recolhe a seção COMISSÕES dentro do submenu
        await tester.tap(comissoesToggle);
        await tester.pumpAndSettle();

        // Expande novamente a seção COMISSÕES
        await tester.tap(comissoesToggle);
        await tester.pumpAndSettle();
        expect(find.text('Minhas Comissões'), findsOneWidget);

        // Recolhe o painel de submenu inteiro -> mantém mesma largura (56) e exibe ícones com tooltip
        await tester.tap(subPanelCollapseBtn);
        await tester.pumpAndSettle();

        expect(tester.getSize(subPanelFinder).width, 56);
        expect(find.text('Funil de Vendas'), findsNothing);
        expect(find.byTooltip('Funil de Vendas'), findsOneWidget);
        expect(find.byTooltip('Contatos'), findsOneWidget);

        // Expande o painel de submenu novamente
        await tester.tap(subPanelCollapseBtn);
        await tester.pumpAndSettle();

        expect(tester.getSize(subPanelFinder).width, 220);
        expect(find.text('Funil de Vendas'), findsOneWidget);
      },
    );

    testWidgets(
      'abre o menu flutuante do perfil por cima mesmo com o menu lateral recolhido',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 1200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(buildTestApp());
        await tester.pumpAndSettle();

        // Recolhe o menu lateral
        await tester.tap(
          find.byKey(const ValueKey<String>('TrSidebarCollapseButton')),
        );
        await tester.pumpAndSettle();

        // Toca no avatar do perfil (JS) com o menu recolhido
        await tester.tap(find.text('JS'));
        await tester.pumpAndSettle();

        // O menu flutuante deve aparecer por cima com todas as opções legíveis
        expect(find.text('Perfil'), findsOneWidget);
        expect(find.text('Escuro'), findsOneWidget);
        expect(find.text('Preferências'), findsOneWidget);
        expect(find.text('Sair'), findsOneWidget);

        // Seleciona uma opção e confirma o fechamento do menu flutuante
        await tester.tap(find.text('Preferências'));
        await tester.pumpAndSettle();

        expect(find.text('Preferências'), findsNothing);
      },
    );

    testWidgets(
      'alterna entre submenu em painel externo e sublista interna pelo botão do playground',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 1200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(buildTestApp());
        await tester.pumpAndSettle();

        // Alterna para modo sublista interna
        await tester.tap(find.text('Submenu: painel externo'));
        await tester.pumpAndSettle();
        expect(find.text('Submenu: sublista interna'), findsOneWidget);

        // Clica em CRM -> expande sublista interna sem abrir painel externo
        await tester.tap(find.text('CRM'));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('TrSidebarSubPanel-crm')),
          findsNothing,
        );
        expect(
          find.descendant(
            of: find.byKey(const ValueKey<String>('TrSidebarDesktopRail')),
            matching: find.text('Funil de Vendas'),
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'no modo mobile simulado, abre gaveta e faz drill-down em subníveis de CRM',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 1200);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(buildTestApp());
        await tester.pumpAndSettle();

        // Ativa simulação mobile
        await tester.tap(find.text('Simular mobile (390px)'));
        await tester.pumpAndSettle();

        // Barra inferior flutuante presente com botão Menu
        expect(
          find.byKey(const ValueKey<String>('TrSidebarMobileBar')),
          findsOneWidget,
        );

        // Abre a gaveta mobile pelo botão Menu
        await tester.tap(find.bySemanticsLabel('Abrir menu'));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('TrSidebarDrawer')),
          findsOneWidget,
        );

        // Toca em CRM dentro da gaveta -> faz drill-down nos subníveis
        await tester.tap(
          find.descendant(
            of: find.byKey(const ValueKey<String>('TrSidebarDrawer')),
            matching: find.text('CRM'),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(const ValueKey<String>('TrSidebarDrawerGroupTitle')),
          findsOneWidget,
        );
        expect(find.text('Funil de Vendas'), findsOneWidget);
        expect(find.text('COMISSÕES'), findsOneWidget);

        // Volta para a raiz da gaveta
        await tester.tap(find.text('Voltar'));
        await tester.pumpAndSettle();
        expect(find.text('Funil de Vendas'), findsNothing);
      },
    );
  });
}
