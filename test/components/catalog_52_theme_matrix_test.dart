import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/trama_ui.dart';

import '../helpers/test_app.dart';

typedef _CatalogEntry = ({
  String wave,
  String name,
  Widget Function(BuildContext context) builder,
});

List<_CatalogEntry> _buildCatalog52() {
  final today = TrLocalDate(2026, 6, 15);
  return <_CatalogEntry>[
    // Onda 1 — Foundation (4) + Layout (3) + Feedback (2) = 9
    (
      wave: 'Onda 1',
      name: 'TrCollapsible',
      builder: (_) => const TrCollapsible(
        value: 1.0,
        child: Text('Conteúdo expansível'),
      ),
    ),
    (
      wave: 'Onda 1',
      name: 'TrFocusedOutline',
      builder: (_) => const TrFocusedOutline(
        focused: true,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Text('Foco'),
        ),
      ),
    ),
    (
      wave: 'Onda 1',
      name: 'TrPortal',
      builder: (_) => TrPortal(
        portalBuilder: (_, _) => const SizedBox.shrink(),
        child: const Text('Âncora Portal'),
      ),
    ),
    (
      wave: 'Onda 1',
      name: 'TrTappable',
      builder: (_) => TrTappable(
        onPress: () {},
        child: const Padding(
          padding: EdgeInsets.all(8),
          child: Text('Tocável'),
        ),
      ),
    ),
    (
      wave: 'Onda 1',
      name: 'TrDivider',
      builder: (_) => const TrDivider(),
    ),
    (
      wave: 'Onda 1',
      name: 'TrResizable',
      builder: (_) => SizedBox(
        height: 120,
        child: TrResizable(
          children: const [
            Text('Painel A'),
            Text('Painel B'),
          ],
        ),
      ),
    ),
    (
      wave: 'Onda 1',
      name: 'TrScaffold',
      builder: (_) => const SizedBox(
        height: 200,
        child: TrScaffold(
          header: Text('Cabeçalho'),
          child: Text('Corpo'),
        ),
      ),
    ),
    (
      wave: 'Onda 1',
      name: 'TrAlert',
      builder: (_) => const TrAlert(
        title: Text('Aviso'),
        subtitle: Text('Descrição do alerta'),
      ),
    ),
    (
      wave: 'Onda 1',
      name: 'TrProgress',
      builder: (_) => const TrProgress(value: 0.6),
    ),

    // Onda 2 — Overlay (8) + Tile (4) + Data Presentation (8) = 20
    (
      wave: 'Onda 2',
      name: 'TrContextMenu',
      builder: (_) => TrContextMenu(
        menu: [
          TrItemGroup(
            children: [
              TrItem(
                title: const Text('Copiar'),
                onPress: () {},
              ),
            ],
          ),
        ],
        child: const Text('Alvo ContextMenu'),
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrDialog',
      builder: (_) => TrDialog(
        title: const Text('Título Dialog'),
        body: const Text('Corpo do diálogo'),
        actions: [
          TrButton(label: 'OK', onPressed: () {}),
        ],
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrPersistentSheet',
      builder: (_) => const SizedBox(
        height: 160,
        child: TrPersistentSheet(
          child: Text('Conteúdo PersistentSheet'),
        ),
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrPopover',
      builder: (_) => TrPopover(
        popoverBuilder: (_, _) => const Text('Popover'),
        child: const Text('Âncora Popover'),
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrPopoverMenu',
      builder: (_) => TrPopoverMenu(
        menu: [
          TrItemGroup(
            children: [
              TrItem(
                title: const Text('Editar'),
                onPress: () {},
              ),
            ],
          ),
        ],
        child: const Text('Âncora PopoverMenu'),
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrSheet',
      builder: (_) => const SizedBox(
        height: 160,
        child: TrSheet(
          child: Text('Conteúdo Sheet'),
        ),
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrToast',
      builder: (_) => const TrToast(
        title: Text('Salvo com sucesso'),
        description: Text('Alterações gravadas'),
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrTooltip',
      builder: (_) => const TrTooltip(
        tipBuilder: _tooltipTipBuilder,
        child: Text('Alvo Tooltip'),
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrTile',
      builder: (_) => TrTile(
        title: const Text('Item Tile'),
        subtitle: const Text('Subtítulo'),
        onPress: () {},
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrTileGroup',
      builder: (_) => TrTileGroup(
        children: [
          TrTile(title: const Text('Tile 1'), onPress: () {}),
          TrTile(title: const Text('Tile 2'), onPress: () {}),
        ],
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrSelectTileGroup',
      builder: (_) => TrSelectTileGroup<String>(
        initialValue: const <String>{'a'},
        onChange: (_) {},
        children: const [
          TrSelectTile<String>(value: 'a', title: Text('Opção A')),
          TrSelectTile<String>(value: 'b', title: Text('Opção B')),
        ],
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrSelectMenuTile',
      builder: (_) => TrSelectMenuTile<String>(
        title: const Text('Idioma'),
        value: 'pt',
        onChange: (_) {},
        options: const [
          TrSelectMenuTileOption<String>(
            value: 'pt',
            title: Text('Português'),
          ),
          TrSelectMenuTileOption<String>(
            value: 'en',
            title: Text('English'),
          ),
        ],
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrAccordion',
      builder: (_) => const TrAccordion(
        children: [
          TrAccordionItem(
            title: Text('Pergunta 1'),
            child: Text('Resposta 1'),
          ),
        ],
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrAvatar',
      builder: (_) => const TrAvatar(fallback: Text('AB')),
    ),
    (
      wave: 'Onda 2',
      name: 'TrBadge',
      builder: (_) => const TrBadge(child: Text('Novo')),
    ),
    (
      wave: 'Onda 2',
      name: 'TrCalendar',
      builder: (_) => TrCalendar(
        initialMonth: today,
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrCard',
      builder: (_) => const TrCard(
        title: Text('Card'),
        subtitle: Text('Descrição'),
        child: Text('Corpo do card'),
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrItem',
      builder: (_) => TrItem(
        title: const Text('Item'),
        subtitle: const Text('Detalhe'),
        onPress: () {},
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrItemGroup',
      builder: (_) => TrItemGroup(
        children: [
          TrItem(title: const Text('Item 1'), onPress: () {}),
          TrItem(title: const Text('Item 2'), onPress: () {}),
        ],
      ),
    ),
    (
      wave: 'Onda 2',
      name: 'TrLineCalendar',
      builder: (_) => TrLineCalendar(
        today: today,
      ),
    ),

    // Onda 3 — Form (17)
    (
      wave: 'Onda 3',
      name: 'TrAutocomplete',
      builder: (_) => const TrAutocomplete(
        options: ['Flutter', 'Dart', 'Trama'],
      ),
    ),
    (
      wave: 'Onda 3',
      name: 'TrButton',
      builder: (_) => TrButton(label: 'Salvar', onPressed: () {}),
    ),
    (
      wave: 'Onda 3',
      name: 'TrCheckbox',
      builder: (_) => TrCheckbox(
        value: true,
        label: const Text('Aceito'),
        onChanged: (_) {},
      ),
    ),
    (
      wave: 'Onda 3',
      name: 'TrDateField',
      builder: (_) => const TrDateField(label: Text('Data')),
    ),
    (
      wave: 'Onda 3',
      name: 'TrLabel',
      builder: (_) => const TrLabel(
        label: Text('Campo'),
        child: Text('Valor'),
      ),
    ),
    (
      wave: 'Onda 3',
      name: 'TrMultiSelect',
      builder: (_) => const TrMultiSelect<String>(
        options: [
          TrSelectOption<String>(value: 'a', label: 'A'),
          TrSelectOption<String>(value: 'b', label: 'B'),
        ],
      ),
    ),
    (
      wave: 'Onda 3',
      name: 'TrOtpField',
      builder: (_) => const TrOtpField(length: 4),
    ),
    (
      wave: 'Onda 3',
      name: 'TrPicker',
      builder: (_) => SizedBox(
        height: 150,
        child: TrPicker(
          wheels: [
            TrPickerWheel(
              children: const [Text('Um'), Text('Dois'), Text('Três')],
            ),
          ],
        ),
      ),
    ),
    (
      wave: 'Onda 3',
      name: 'TrRadio',
      builder: (_) => TrRadio<String>(
        value: 'a',
        groupValue: 'a',
        label: const Text('Opção'),
        onChanged: (_) {},
      ),
    ),
    (
      wave: 'Onda 3',
      name: 'TrSelect',
      builder: (_) => const TrSelect<String>(
        options: [
          TrSelectOption<String>(value: 'a', label: 'A'),
          TrSelectOption<String>(value: 'b', label: 'B'),
        ],
      ),
    ),
    (
      wave: 'Onda 3',
      name: 'TrSelectGroup',
      builder: (_) => TrSelectGroup<String>(
        initialValue: const <String>{'a'},
        onChanged: (_) {},
        items: const [
          TrSelectGroupItem<String>(value: 'a', label: Text('A')),
          TrSelectGroupItem<String>(value: 'b', label: Text('B')),
        ],
      ),
    ),
    (
      wave: 'Onda 3',
      name: 'TrSlider',
      builder: (_) => TrSlider(value: 0.5, onChanged: (_) {}),
    ),
    (
      wave: 'Onda 3',
      name: 'TrSwitch',
      builder: (_) => TrSwitch(
        value: true,
        label: const Text('Ativo'),
        onChanged: (_) {},
      ),
    ),
    (
      wave: 'Onda 3',
      name: 'TrTextField',
      builder: (_) => const TrTextField(label: Text('Nome')),
    ),
    (
      wave: 'Onda 3',
      name: 'TrTextFormField',
      builder: (_) => TrTextFormField(label: const Text('E-mail')),
    ),
    (
      wave: 'Onda 3',
      name: 'TrTimeField',
      builder: (_) => const TrTimeField(label: Text('Horário')),
    ),
    (
      wave: 'Onda 3',
      name: 'TrTimePicker',
      builder: (_) => const SizedBox(
        height: 160,
        child: TrTimePicker(),
      ),
    ),

    // Onda 4 — Navigation (6)
    (
      wave: 'Onda 4',
      name: 'TrBottomNavigationBar',
      builder: (_) => TrBottomNavigationBar(
        index: 0,
        onChange: (_) {},
        children: [
          TrBottomNavigationBarItem(
            icon: TrIcons.home,
            label: 'Início',
          ),
          TrBottomNavigationBarItem(
            icon: TrIcons.search,
            label: 'Busca',
          ),
        ],
      ),
    ),
    (
      wave: 'Onda 4',
      name: 'TrBreadcrumb',
      builder: (_) => TrBreadcrumb(
        children: [
          TrBreadcrumbItem(onPress: () {}, child: const Text('Início')),
          const TrBreadcrumbItem(current: true, child: Text('Atual')),
        ],
      ),
    ),
    (
      wave: 'Onda 4',
      name: 'TrHeader',
      builder: (_) => const TrHeader(title: Text('Cabeçalho')),
    ),
    (
      wave: 'Onda 4',
      name: 'TrPagination',
      builder: (_) => TrPagination(
        totalPages: 5,
        initialPage: 1,
        onPageChanged: (_) {},
      ),
    ),
    (
      wave: 'Onda 4',
      name: 'TrSidebar',
      builder: (_) => SizedBox(
        height: 180,
        child: TrSidebar(
          groups: [
            TrSidebarGroup(
              id: 'menu',
              label: 'Menu',
              children: [
                TrSidebarItem(
                  label: 'Início',
                  selected: true,
                  onPress: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    ),
    (
      wave: 'Onda 4',
      name: 'TrTabs',
      builder: (_) => TrTabs(
        children: const [
          TrTabEntry(label: Text('Aba 1'), child: Text('Conteúdo 1')),
          TrTabEntry(label: Text('Aba 2'), child: Text('Conteúdo 2')),
        ],
      ),
    ),
  ];
}

Widget _tooltipTipBuilder(BuildContext context, TrTooltipController controller) {
  return const Text('Dica');
}

void main() {
  group(
    'CT-007 — Matriz parametrizada dos 52 componentes das 4 ondas (light, dark e custom)',
    () {
      testWidgets(
        'Todos os 52 componentes (9+20+17+6) montam sem exceção em light, dark e custom primary',
        (tester) async {
          final catalog = _buildCatalog52();
          expect(catalog, hasLength(52));
          expect(
            catalog.where((e) => e.wave == 'Onda 1').length,
            equals(9),
          );
          expect(
            catalog.where((e) => e.wave == 'Onda 2').length,
            equals(20),
          );
          expect(
            catalog.where((e) => e.wave == 'Onda 3').length,
            equals(17),
          );
          expect(
            catalog.where((e) => e.wave == 'Onda 4').length,
            equals(6),
          );

          const customPrimary = Color(0xFFE11D48);
          final customTheme = buildCustomTrTheme(primary: customPrimary);
          final themes = <({String label, ThemeData theme})>[
            (label: 'light', theme: TrTheme.light()),
            (label: 'dark', theme: TrTheme.dark()),
            (label: 'custom', theme: customTheme),
          ];

          for (final entry in catalog) {
            for (final config in themes) {
              await tester.pumpWidget(
                buildTestApp(
                  theme: config.theme,
                  child: SingleChildScrollView(
                    child: Builder(builder: entry.builder),
                  ),
                ),
              );
              await tester.pump();
              expect(
                tester.takeException(),
                isNull,
                reason:
                    'Falha ao montar ${entry.name} (${entry.wave}) em tema ${config.label}.',
              );
            }
          }

          // Verifica troca dinâmica light -> dark -> custom no mesmo subárvore.
          final themeNotifier = ValueNotifier<ThemeData>(TrTheme.light());
          addTearDown(themeNotifier.dispose);

          late Color resolvedSurface;
          late Color resolvedPrimary;

          await tester.pumpWidget(
            ValueListenableBuilder<ThemeData>(
              valueListenable: themeNotifier,
              builder: (_, activeTheme, _) => buildTestApp(
                theme: activeTheme,
                child: Builder(
                  builder: (context) {
                    final tr = TrTheme.of(context);
                    resolvedSurface = tr.colors.surface;
                    resolvedPrimary = tr.colors.primary;
                    return TrButton(label: 'Ação', onPressed: () {});
                  },
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(resolvedSurface, equals(TrColors.light().surface));

          themeNotifier.value = TrTheme.dark();
          await tester.pumpAndSettle();
          expect(resolvedSurface, equals(TrColors.dark().surface));
          expect(resolvedSurface, isNot(equals(TrColors.light().surface)));

          themeNotifier.value = customTheme;
          await tester.pumpAndSettle();
          expect(resolvedPrimary, equals(customPrimary));
        },
      );
    },
  );

  group(
    'CT-008 — Resiliência de layout dos componentes compostos sob 320px e TextScaler 2.0x',
    () {
      testWidgets(
        'Componentes compostos não sofrem RenderFlex overflow em 320x568 com TextScaler 2.0x (light/dark)',
        (tester) async {
          tester.view.physicalSize = const Size(320, 568);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          final errors = <FlutterErrorDetails>[];
          final originalOnError = FlutterError.onError;
          FlutterError.onError = errors.add;
          addTearDown(() => FlutterError.onError = originalOnError);

          const longTitle =
              'Configurações Avançadas de Notificações e Permissões do Sistema';

          final widgets = <Widget>[
            const TrHeader(title: Text(longTitle)),
            const TrCard(
              title: Text(longTitle),
              subtitle: Text('Descrição detalhada do cartão'),
              child: Text('Conteúdo principal'),
            ),
            TrTile(
              title: const Text(longTitle),
              subtitle: const Text('Subtítulo'),
              onPress: () {},
            ),
            TrTileGroup(
              children: [
                TrTile(title: const Text(longTitle), onPress: () {}),
              ],
            ),
            TrItem(
              title: const Text(longTitle),
              subtitle: const Text('Detalhe'),
              onPress: () {},
            ),
            TrBottomNavigationBar(
              index: 0,
              onChange: (_) {},
              children: [
                TrBottomNavigationBarItem(
                  icon: TrIcons.home,
                  label: 'Início',
                ),
                TrBottomNavigationBarItem(
                  icon: TrIcons.search,
                  label: 'Ajustes',
                ),
              ],
            ),
            TrBreadcrumb(
              children: [
                TrBreadcrumbItem(onPress: () {}, child: const Text('Início')),
                const TrBreadcrumbItem(current: true, child: Text(longTitle)),
              ],
            ),
            TrDialog(
              title: const Text(longTitle),
              body: const Text('Corpo do diálogo'),
              actions: [TrButton(label: 'OK', onPressed: () {})],
            ),
            const SizedBox(
              height: 160,
              child: TrSheet(child: Text(longTitle)),
            ),
            const TrAlert(
              title: Text(longTitle),
              subtitle: Text('Mensagem de aviso'),
            ),
            const SizedBox(
              height: 220,
              child: TrScaffold(
                header: TrHeader(title: Text(longTitle)),
                child: Text('Corpo'),
              ),
            ),
          ];

          for (final mode in <ThemeMode>[ThemeMode.light, ThemeMode.dark]) {
            for (final widget in widgets) {
              await tester.pumpWidget(
                buildTestApp(
                  themeMode: mode,
                  textScaler: const TextScaler.linear(2.0),
                  child: SingleChildScrollView(child: widget),
                ),
              );
              await tester.pump();
            }
          }

          final overflowErrors = errors.where(
            (e) => e.exceptionAsString().contains('RenderFlex overflowed'),
          );
          expect(
            overflowErrors,
            isEmpty,
            reason: overflowErrors.map((e) => e.exceptionAsString()).join('\n'),
          );
          expect(tester.takeException(), isNull);
        },
      );
    },
  );

  group(
    'CT-003 — Renderização dos 52 componentes do catálogo sob TrTheme.light(...) e TrTheme.dark(...) fortemente customizados',
    () {
      const zeroRadii = TrBorderRadius(
        zero: BorderRadius.zero,
        xs: BorderRadius.zero,
        sm: BorderRadius.zero,
        md: BorderRadius.zero,
        lg: BorderRadius.zero,
        xl: BorderRadius.zero,
        full: BorderRadius.zero,
      );
      const compactSpacing = TrSpacing(
        xxs: 2,
        xs: 4,
        sm: 6,
        md: 8,
        lg: 12,
        xl: 16,
        xxl: 24,
        xxxl: 28,
        xxxxl: 32,
      );
      const airySpacing = TrSpacing(
        xxs: 6,
        xs: 12,
        sm: 18,
        md: 24,
        lg: 36,
        xl: 48,
        xxl: 64,
        xxxl: 72,
        xxxxl: 84,
      );

      testWidgets(
        'Todos os 52 componentes montam sem exceção em customLight (reto/compacto) e customDark (reto/arejado) com borderWidth 2.0',
        (tester) async {
          final catalog = _buildCatalog52();
          expect(catalog, hasLength(52));

          final customLight = TrTheme.light(
            borderWidth: 2.0,
            borderRadius: zeroRadii,
            spacing: compactSpacing,
          );
          final customDark = TrTheme.dark(
            borderWidth: 2.0,
            borderRadius: zeroRadii,
            spacing: airySpacing,
          );

          final configs = <({String label, ThemeData theme})>[
            (label: 'customLight', theme: customLight),
            (label: 'customDark', theme: customDark),
          ];

          for (final entry in catalog) {
            for (final config in configs) {
              await tester.pumpWidget(
                buildTestApp(
                  theme: config.theme,
                  child: SingleChildScrollView(
                    child: Builder(builder: entry.builder),
                  ),
                ),
              );
              await tester.pump();
              expect(
                tester.takeException(),
                isNull,
                reason:
                    'Falha ao montar ${entry.name} (${entry.wave}) em ${config.label}.',
              );
            }
          }

          final themeNotifier = ValueNotifier<ThemeData>(customLight);
          addTearDown(themeNotifier.dispose);

          late double resolvedBorderWidth;
          late BorderRadius resolvedRadiusMd;
          late double resolvedSpacingMd;

          await tester.pumpWidget(
            ValueListenableBuilder<ThemeData>(
              valueListenable: themeNotifier,
              builder: (_, activeTheme, _) => buildTestApp(
                theme: activeTheme,
                child: Builder(
                  builder: (context) {
                    final tr = TrTheme.of(context);
                    resolvedBorderWidth = tr.borderWidth;
                    resolvedRadiusMd = tr.borderRadius.md;
                    resolvedSpacingMd = tr.spacing.md;
                    return TrCard(
                      title: const Text('Card'),
                      child: TrButton(label: 'Ação', onPressed: () {}),
                    );
                  },
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();
          expect(resolvedBorderWidth, equals(2.0));
          expect(resolvedRadiusMd, equals(BorderRadius.zero));
          expect(resolvedSpacingMd, equals(8.0));

          themeNotifier.value = customDark;
          await tester.pumpAndSettle();
          expect(resolvedBorderWidth, equals(2.0));
          expect(resolvedRadiusMd, equals(BorderRadius.zero));
          expect(resolvedSpacingMd, equals(24.0));
        },
      );
    },
  );

  group(
    'CT-005 — Resiliência de layout sem RenderFlex overflow sob tema customizado extremo (borderWidth 2.0 + espaçamento arejado + TextScaler 2.0x em 320px)',
    () {
      testWidgets(
        'TrHeader, TrCard, TrTile, TrDialog, TrSheet, TrAlert, TrScaffold e TrButton não sofrem RenderFlex overflow em 320x568',
        (tester) async {
          tester.view.physicalSize = const Size(320, 568);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          final errors = <FlutterErrorDetails>[];
          final originalOnError = FlutterError.onError;
          FlutterError.onError = errors.add;
          addTearDown(() => FlutterError.onError = originalOnError);

          final extremeSpacing = TrSpacing.regular().copyWith(md: 24.0);
          final extremeLight = TrTheme.light(
            borderWidth: 2.0,
            spacing: extremeSpacing,
          );
          final extremeDark = TrTheme.dark(
            borderWidth: 2.0,
            spacing: extremeSpacing,
          );

          const longTitle =
              'Configurações Avançadas de Notificações e Permissões';

          final widgets = <Widget>[
            const TrHeader(title: Text(longTitle)),
            const TrCard(
              title: Text(longTitle),
              subtitle: Text('Descrição detalhada do cartão'),
              child: Text('Conteúdo principal'),
            ),
            TrTile(
              title: const Text(longTitle),
              subtitle: const Text('Subtítulo'),
              onPress: () {},
            ),
            TrDialog(
              title: const Text(longTitle),
              body: const Text('Corpo do diálogo'),
              actions: [TrButton(label: 'Confirmar', onPressed: () {})],
            ),
            const SizedBox(
              height: 180,
              child: TrSheet(child: Text(longTitle)),
            ),
            const TrAlert(
              title: Text(longTitle),
              subtitle: Text('Mensagem de alerta importante'),
            ),
            const SizedBox(
              height: 240,
              child: TrScaffold(
                header: TrHeader(title: Text(longTitle)),
                child: Text('Corpo'),
              ),
            ),
            TrButton(
              label: 'Ação Principal Muito Longa em Viewport Estreita',
              onPressed: () {},
            ),
          ];

          for (final theme in <ThemeData>[extremeLight, extremeDark]) {
            for (final widget in widgets) {
              await tester.pumpWidget(
                buildTestApp(
                  theme: theme,
                  textScaler: const TextScaler.linear(2.0),
                  child: SingleChildScrollView(child: widget),
                ),
              );
              await tester.pump();
            }
          }

          final overflowErrors = errors.where(
            (e) => e.exceptionAsString().contains('RenderFlex overflowed'),
          );
          expect(
            overflowErrors,
            isEmpty,
            reason: overflowErrors.map((e) => e.exceptionAsString()).join('\n'),
          );
          expect(tester.takeException(), isNull);
        },
      );
    },
  );
}
