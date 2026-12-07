import 'dart:ui' show SemanticsAction, Tristate;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: implementation_imports
import 'package:trama_ui/src/components/card/card.dart';
import 'package:trama_ui/trama_ui.dart' hide TrCard;

import '../../helpers/test_app.dart';

void main() {
  group(
    'CT-037 — Interação, tematização e seleção de datas nos 8 componentes de Data Presentation e compatibilidade de TrLegacyCard',
    () {
      testWidgets(
        'TrAccordion alterna expansão e recolhimento ao tocar no cabeçalho, atualiza Semantics e respeita min/max',
        (tester) async {
          final semanticsHandle = tester.ensureSemantics();
          try {
            final controller = TrAccordionController();
            addTearDown(controller.dispose);
            Set<int>? latestExpanded;

            await tester.pumpWidget(
              buildTestApp(
                child: TrAccordion(
                  controller: controller,
                  onExpandedChanged: (indices) => latestExpanded = indices,
                  children: const <TrAccordionItem>[
                    TrAccordionItem(
                      title: Text('Pergunta 1'),
                      child: Text('Resposta 1'),
                    ),
                    TrAccordionItem(
                      title: Text('Pergunta 2'),
                      child: Text('Resposta 2'),
                    ),
                  ],
                ),
              ),
            );

            // Inicialmente recolhido: altura 0 e não hit-testable.
            expect(
              tester.getSize(find.byType(TrCollapsible).first).height,
              equals(0.0),
            );
            expect(find.text('Resposta 1').hitTestable(), findsNothing);
            expect(controller.isExpanded(0), isFalse);
            expect(
              tester
                  .getSemantics(find.text('Pergunta 1'))
                  .getSemanticsData()
                  .flagsCollection
                  .isExpanded,
              equals(Tristate.isFalse),
            );

            // 1º toque -> expande e exibe 'Resposta 1'.
            await tester.tap(find.text('Pergunta 1'));
            await tester.pumpAndSettle();

            expect(controller.isExpanded(0), isTrue);
            expect(latestExpanded, equals(<int>{0}));
            expect(find.text('Resposta 1'), findsOneWidget);
            expect(find.text('Resposta 1').hitTestable(), findsOneWidget);
            expect(
              tester.getSize(find.byType(TrCollapsible).first).height,
              greaterThan(0.0),
            );
            expect(
              tester
                  .getSemantics(find.text('Pergunta 1'))
                  .getSemanticsData()
                  .flagsCollection
                  .isExpanded,
              equals(Tristate.isTrue),
            );

            // 2º toque -> recolhe e oculta 'Resposta 1'.
            await tester.tap(find.text('Pergunta 1'));
            await tester.pumpAndSettle();

            expect(controller.isExpanded(0), isFalse);
            expect(latestExpanded, isEmpty);
            expect(
              tester.getSize(find.byType(TrCollapsible).first).height,
              equals(0.0),
            );
            expect(find.text('Resposta 1').hitTestable(), findsNothing);
            expect(
              tester
                  .getSemantics(find.text('Pergunta 1'))
                  .getSemanticsData()
                  .flagsCollection
                  .isExpanded,
              equals(Tristate.isFalse),
            );
          } finally {
            semanticsHandle.dispose();
          }
        },
      );

      testWidgets(
        'TrAvatar exibe iniciais de fallback estilizadas pelo TrTheme quando image é null',
        (tester) async {
          await tester.pumpWidget(
            buildTestApp(
              themeMode: ThemeMode.light,
              child: const Center(
                child: TrAvatar(
                  fallback: Text('JD'),
                ),
              ),
            ),
          );

          expect(find.text('JD'), findsOneWidget);
          final size = tester.getSize(find.byType(TrAvatar));
          expect(size, equals(const Size(40.0, 40.0)));

          final lightBox = tester.widget<DecoratedBox>(
            find.descendant(
              of: find.byType(TrAvatar),
              matching: find.byType(DecoratedBox),
            ),
          );
          expect(
            (lightBox.decoration as BoxDecoration).color,
            equals(TrColors.light().surfaceContainerHighest),
          );

          await tester.pumpWidget(
            buildTestApp(
              themeMode: ThemeMode.dark,
              child: const Center(
                child: TrAvatar(
                  fallback: Text('JD'),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          final darkBox = tester.widget<DecoratedBox>(
            find.descendant(
              of: find.byType(TrAvatar),
              matching: find.byType(DecoratedBox),
            ),
          );
          expect(
            (darkBox.decoration as BoxDecoration).color,
            equals(TrColors.dark().surfaceContainerHighest),
          );
        },
      );

      testWidgets(
        'TrBadge diferencia as 4 variantes (primary, secondary, destructive, outline) e atualiza entre TrTheme.light() e TrTheme.dark()',
        (tester) async {
          const primaryKey = Key('badge-primary');
          const secondaryKey = Key('badge-secondary');
          const destructiveKey = Key('badge-destructive');
          const outlineKey = Key('badge-outline');

          Future<void> pumpBadges(ThemeMode mode) async {
            await tester.pumpWidget(
              buildTestApp(
                themeMode: mode,
                child: const Center(
                  child: Wrap(
                    spacing: 8,
                    children: <Widget>[
                      TrBadge(key: primaryKey, child: Text('Primary')),
                      TrBadge.secondary(
                        key: secondaryKey,
                        child: Text('Secondary'),
                      ),
                      TrBadge.destructive(
                        key: destructiveKey,
                        child: Text('Destructive'),
                      ),
                      TrBadge.outline(
                        key: outlineKey,
                        child: Text('Outline'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          (Color bg, Color fg) readColors(Key key) {
            final box = tester.widget<DecoratedBox>(
              find.descendant(
                of: find.byKey(key),
                matching: find.byType(DecoratedBox),
              ),
            );
            final text = tester.widget<DefaultTextStyle>(
              find
                  .descendant(
                    of: find.byKey(key),
                    matching: find.byType(DefaultTextStyle),
                  )
                  .first,
            );
            return ((box.decoration as BoxDecoration).color!, text.style.color!);
          }

          await pumpBadges(ThemeMode.light);
          final lightColors = TrColors.light();
          final lightPrimary = readColors(primaryKey);
          final lightSecondary = readColors(secondaryKey);
          final lightDestructive = readColors(destructiveKey);
          final lightOutline = readColors(outlineKey);

          expect(lightPrimary.$1, equals(lightColors.primary));
          expect(lightPrimary.$2, equals(lightColors.onPrimary));
          expect(lightSecondary.$1, equals(lightColors.secondaryContainer));
          expect(lightSecondary.$2, equals(lightColors.onSecondaryContainer));
          expect(lightDestructive.$1, equals(lightColors.errorContainer));
          expect(lightDestructive.$2, equals(lightColors.onErrorContainer));
          expect(lightOutline.$1, equals(lightColors.surface));
          expect(lightOutline.$2, equals(lightColors.onSurface));

          expect(
            <Color>{
              lightPrimary.$1,
              lightSecondary.$1,
              lightDestructive.$1,
              lightOutline.$1,
            },
            hasLength(4),
          );
          expect(
            <Color>{
              lightPrimary.$2,
              lightSecondary.$2,
              lightDestructive.$2,
              lightOutline.$2,
            },
            hasLength(4),
          );

          await pumpBadges(ThemeMode.dark);
          await tester.pumpAndSettle();

          final darkColors = TrColors.dark();
          final darkPrimary = readColors(primaryKey);
          final darkSecondary = readColors(secondaryKey);
          final darkDestructive = readColors(destructiveKey);
          final darkOutline = readColors(outlineKey);

          expect(darkPrimary.$1, equals(darkColors.primary));
          expect(darkSecondary.$1, equals(darkColors.secondaryContainer));
          expect(darkDestructive.$1, equals(darkColors.errorContainer));
          expect(darkOutline.$1, equals(darkColors.surface));

          expect(darkPrimary.$1, isNot(equals(lightPrimary.$1)));
          expect(darkSecondary.$1, isNot(equals(lightSecondary.$1)));
          expect(darkDestructive.$1, isNot(equals(lightDestructive.$1)));
          expect(darkOutline.$1, isNot(equals(lightOutline.$1)));
        },
      );

      testWidgets(
        'TrCard estruturado e TrLegacyCard (@Deprecated) renderizam conteúdo e disparam onTap sem exceção',
        (tester) async {
          var cardTaps = 0;
          var legacyTaps = 0;

          await tester.pumpWidget(
            buildTestApp(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    TrCard(
                      title: const Text('Novo Card'),
                      subtitle: const Text('Subtítulo do card'),
                      image: const SizedBox(
                        height: 40,
                        child: Center(child: Text('Mídia')),
                      ),
                      onTap: () => cardTaps++,
                      child: const Text('Conteúdo principal'),
                    ),
                    const SizedBox(height: 16),
                    // ignore: deprecated_member_use_from_same_package, deprecated_member_use
                    TrLegacyCard(
                      onTap: () => legacyTaps++,
                      child: const Text('Conteúdo legado'),
                    ),
                  ],
                ),
              ),
            ),
          );

          expect(tester.takeException(), isNull);
          expect(find.text('Novo Card'), findsOneWidget);
          expect(find.text('Subtítulo do card'), findsOneWidget);
          expect(find.text('Mídia'), findsOneWidget);
          expect(find.text('Conteúdo principal'), findsOneWidget);
          expect(find.text('Conteúdo legado'), findsOneWidget);

          await tester.tap(find.text('Novo Card'));
          await tester.pump();
          expect(cardTaps, equals(1));

          await tester.tap(find.text('Conteúdo legado'));
          await tester.pump();
          expect(legacyTaps, equals(1));
        },
      );

      testWidgets(
        'TrItemGroup com 3 TrItem insere exatamente 2 divisores (N-1) e dispara onPress do item tocado 1 vez',
        (tester) async {
          var profileCalls = 0;
          var notificationsCalls = 0;
          var securityCalls = 0;

          await tester.pumpWidget(
            buildTestApp(
              child: Center(
                child: SizedBox(
                  width: 360,
                  child: TrItemGroup(
                    children: <Widget>[
                      TrItem(
                        title: const Text('Perfil'),
                        onPress: () => profileCalls++,
                      ),
                      TrItem(
                        title: const Text('Notificações'),
                        onPress: () => notificationsCalls++,
                      ),
                      TrItem(
                        title: const Text('Segurança'),
                        onPress: () => securityCalls++,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );

          expect(find.text('Perfil'), findsOneWidget);
          expect(find.text('Notificações'), findsOneWidget);
          expect(find.text('Segurança'), findsOneWidget);

          final dividers = find.descendant(
            of: find.byType(TrItemGroup),
            matching: find.byType(TrDivider),
          );
          expect(dividers, findsNWidgets(2));

          await tester.tap(find.text('Notificações'));
          await tester.pump();

          expect(notificationsCalls, equals(1));
          expect(profileCalls, equals(0));
          expect(securityCalls, equals(0));
        },
      );

      testWidgets(
        'TrCalendar e TrLineCalendar selecionam TrLocalDate(2026, 6, 15) atualizando controller.value e Semantics(selected: true)',
        (tester) async {
          final semanticsHandle = tester.ensureSemantics();
          try {
            final referenceDate = TrLocalDate(2026, 6, 10);
            final expectedSelected = TrLocalDate(2026, 6, 15);
            final calendarController = TrCalendarController.date(
              initialMonth: referenceDate,
            );
            final lineController = TrLineCalendarController();
            addTearDown(calendarController.dispose);
            addTearDown(lineController.dispose);

            await tester.pumpWidget(
              buildTestApp(
                locale: const Locale('pt', 'BR'),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      TrCalendar(
                        controller: calendarController,
                        today: referenceDate,
                      ),
                      const SizedBox(height: 16),
                      TrLineCalendar(
                        controller: lineController,
                        initialScroll: referenceDate,
                        today: referenceDate,
                      ),
                    ],
                  ),
                ),
              ),
            );

            expect(calendarController.value, isNull);
            expect(lineController.value, isNull);
            expect(find.text('Junho 2026'), findsOneWidget);

            final calendarDay15 = find.descendant(
              of: find.byType(TrCalendar),
              matching: find.text('15'),
            );
            final lineDay15 = find.descendant(
              of: find.byType(TrLineCalendar),
              matching: find.text('15'),
            );
            expect(calendarDay15, findsOneWidget);
            expect(lineDay15, findsOneWidget);

            await tester.tap(calendarDay15);
            await tester.pumpAndSettle();
            await tester.tap(lineDay15);
            await tester.pumpAndSettle();

            expect(calendarController.value, equals(expectedSelected));
            expect(lineController.value, equals(expectedSelected));

            final calendarDay15Semantics = tester
                .getSemantics(calendarDay15)
                .getSemanticsData();
            final lineDay15Semantics = tester
                .getSemantics(lineDay15)
                .getSemanticsData();

            expect(
              calendarDay15Semantics.flagsCollection.isSelected,
              equals(Tristate.isTrue),
            );
            expect(
              lineDay15Semantics.flagsCollection.isSelected,
              equals(Tristate.isTrue),
            );
          } finally {
            semanticsHandle.dispose();
          }
        },
      );

      testWidgets(
        'TrCalendar suporta navegação mês/ano, localização en e modos dates e range sobre TrLocalDate/TrDateRange',
        (tester) async {
          final rangeController = TrCalendarController.range(
            initialMonth: TrLocalDate(2026, 6, 10),
          );
          addTearDown(rangeController.dispose);

          await tester.pumpWidget(
            buildTestApp(
              locale: const Locale('en'),
              child: Center(
                child: SizedBox(
                  width: 360,
                  child: TrCalendar(
                    controller: rangeController,
                    today: TrLocalDate(2026, 6, 10),
                  ),
                ),
              ),
            ),
          );

          expect(find.text('June 2026'), findsOneWidget);

          // Seleciona intervalo [2026-06-10 .. 2026-06-16].
          await tester.tap(find.text('10'));
          await tester.pumpAndSettle();
          await tester.tap(find.text('16'));
          await tester.pumpAndSettle();

          expect(
            rangeController.value,
            equals(
              TrDateRange(
                TrLocalDate(2026, 6, 10),
                TrLocalDate(2026, 6, 16),
              ),
            ),
          );

          // Navega para próximo mês usando botão localizado.
          await tester.tap(find.bySemanticsLabel('Next month'));
          await tester.pumpAndSettle();
          expect(find.text('July 2026'), findsOneWidget);

          // Abre seletor de meses pelo cabeçalho e pula para Outubro.
          await tester.tap(find.text('July 2026'));
          await tester.pumpAndSettle();
          await tester.tap(find.text('Oct'));
          await tester.pumpAndSettle();
          expect(find.text('October 2026'), findsOneWidget);
        },
      );

      test(
        'Todos os 8 Tr<Comp>Style.inherit derivam tokens de TrTheme customizado e controllers validam contratos',
        () {
          final customTheme = buildCustomTrTheme(
            primary: const Color(0xFF0EA5E9),
            surface: const Color(0xFFF0F9FF),
            radiusMd: 20,
          ).extension<TrTheme>()!;

          final accordionStyle = TrAccordionStyle.inherit(customTheme);
          expect(
            accordionStyle.expandedTitleTextStyle.color,
            equals(const Color(0xFF0EA5E9)),
          );
          expect(accordionStyle.copyWith(iconSize: 22).iconSize, equals(22));

          final avatarStyle = TrAvatarStyle.inherit(customTheme);
          expect(
            avatarStyle.backgroundColor,
            equals(customTheme.colors.surfaceContainerHighest),
          );
          expect(avatarStyle.copyWith(size: 56).size, equals(56));

          final badgeStyle = TrBadgeStyle.inherit(customTheme);
          expect(badgeStyle.backgroundColor, equals(const Color(0xFF0EA5E9)));
          expect(badgeStyle.copyWith(borderWidth: 2).borderWidth, equals(2));

          final cardStyle = TrCardStyle.inherit(customTheme);
          expect(cardStyle.backgroundColor, equals(const Color(0xFFF0F9FF)));
          expect(
            cardStyle.borderRadius,
            equals(BorderRadius.circular(20)),
          );
          expect(
            cardStyle.copyWith(titleSpacing: 10).titleSpacing,
            equals(10),
          );

          final itemStyle = TrItemStyle.inherit(customTheme);
          expect(
            itemStyle.selectedColor,
            equals(customTheme.colors.primaryContainer),
          );
          expect(itemStyle.copyWith(minHeight: 52).minHeight, equals(52));

          final itemGroupStyle = TrItemGroupStyle.inherit(customTheme);
          expect(
            itemGroupStyle.backgroundColor,
            equals(const Color(0xFFF0F9FF)),
          );
          expect(
            itemGroupStyle.borderRadius,
            equals(BorderRadius.circular(20)),
          );
          expect(
            itemGroupStyle.copyWith(borderWidth: 2).borderWidth,
            equals(2),
          );

          final calendarStyle = TrCalendarStyle.inherit(customTheme);
          expect(
            calendarStyle.selectedDayBackgroundColor,
            equals(const Color(0xFF0EA5E9)),
          );
          expect(
            calendarStyle.borderRadius,
            equals(BorderRadius.circular(20)),
          );
          expect(
            calendarStyle.copyWith(dayExtent: 44).dayExtent,
            equals(44),
          );

          final lineCalendarStyle = TrLineCalendarStyle.inherit(customTheme);
          expect(
            lineCalendarStyle.selectedBackgroundColor,
            equals(const Color(0xFF0EA5E9)),
          );
          expect(
            lineCalendarStyle.borderRadius,
            equals(BorderRadius.circular(20)),
          );
          expect(
            lineCalendarStyle.copyWith(itemWidth: 64).itemWidth,
            equals(64),
          );

          // Contrato TrAccordionController radio + min=1.
          final radioCtrl = TrAccordionController.radio(
            initialExpanded: 0,
            collapsible: false,
          );
          addTearDown(radioCtrl.dispose);
          expect(radioCtrl.collapse(0), isFalse);
          expect(radioCtrl.isExpanded(0), isTrue);
          expect(radioCtrl.expand(1), isTrue);
          expect(radioCtrl.expandedIndices, equals(<int>{1}));
          expect(
            () => TrAccordionController(
              max: 1,
              initialExpanded: const <int>{0, 1},
            ),
            throwsArgumentError,
          );

          // Contrato TrCalendarController.dates.
          final multiCtrl = TrCalendarController.dates(
            initialMonth: TrLocalDate(2026, 6, 10),
          );
          addTearDown(multiCtrl.dispose);
          multiCtrl.select(TrLocalDate(2026, 6, 12));
          multiCtrl.select(TrLocalDate(2026, 6, 14));
          expect(
            multiCtrl.value,
            equals(<TrLocalDate>{
              TrLocalDate(2026, 6, 12),
              TrLocalDate(2026, 6, 14),
            }),
          );
          multiCtrl.select(TrLocalDate(2026, 6, 12));
          expect(multiCtrl.value, equals(<TrLocalDate>{TrLocalDate(2026, 6, 14)}));
        },
      );
    },
  );

  group(
    'CT-038 — Bloqueio de datas desabilitadas em TrCalendar/TrLineCalendar, placeholder seguro em TrAvatar vazio e ausência de divisores órfãos em TrItemGroup vazio',
    () {
      testWidgets(
        'TrCalendar e TrLineCalendar ignoram toques quando selectableDayPredicate retorna false e expõem Semantics enabled == false',
        (tester) async {
          final semanticsHandle = tester.ensureSemantics();
          try {
            final referenceDate = TrLocalDate(2026, 6, 10);
            final calendarController = TrCalendarController.date(
              initialMonth: referenceDate,
            );
            final lineController = TrLineCalendarController();
            addTearDown(calendarController.dispose);
            addTearDown(lineController.dispose);

            var calendarDayPressedCount = 0;
            var lineDayPressedCount = 0;

            await tester.pumpWidget(
              buildTestApp(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      TrCalendar(
                        controller: calendarController,
                        today: referenceDate,
                        selectableDayPredicate: (d) => d.day != 20,
                        onDayPressed: (_) => calendarDayPressedCount++,
                      ),
                      const SizedBox(height: 16),
                      TrLineCalendar(
                        controller: lineController,
                        initialScroll: referenceDate,
                        today: referenceDate,
                        selectableDayPredicate: (d) => d.day != 20,
                        onDayPressed: (_) => lineDayPressedCount++,
                      ),
                    ],
                  ),
                ),
              ),
            );

            final calendarDay20 = find.descendant(
              of: find.byType(TrCalendar),
              matching: find.text('20'),
            );
            final lineDay20 = find.descendant(
              of: find.byType(TrLineCalendar),
              matching: find.text('20'),
            );
            expect(calendarDay20, findsOneWidget);
            expect(lineDay20, findsOneWidget);

            final calendarDay20Semantics = tester
                .getSemantics(calendarDay20)
                .getSemanticsData();
            final lineDay20Semantics = tester
                .getSemantics(lineDay20)
                .getSemanticsData();

            expect(
              calendarDay20Semantics.flagsCollection.isEnabled,
              equals(Tristate.isFalse),
            );
            expect(
              calendarDay20Semantics.hasAction(SemanticsAction.tap),
              isFalse,
            );
            expect(
              lineDay20Semantics.flagsCollection.isEnabled,
              equals(Tristate.isFalse),
            );
            expect(
              lineDay20Semantics.hasAction(SemanticsAction.tap),
              isFalse,
            );

            // Toca na data bloqueada (dia 20) em ambos os calendários.
            await tester.tap(calendarDay20);
            await tester.pumpAndSettle();
            await tester.tap(lineDay20);
            await tester.pumpAndSettle();

            expect(calendarController.value, isNull);
            expect(lineController.value, isNull);
            expect(calendarDayPressedCount, equals(0));
            expect(lineDayPressedCount, equals(0));

            // Tentativa programática direta com predicado no controller também é bloqueada.
            final guardedCalCtrl = TrCalendarController.date(
              initialMonth: referenceDate,
              selectableDayPredicate: (d) => d.day != 20,
            );
            final guardedLineCtrl = TrLineCalendarController(
              selectableDayPredicate: (d) => d.day != 20,
            );
            addTearDown(guardedCalCtrl.dispose);
            addTearDown(guardedLineCtrl.dispose);

            guardedCalCtrl.select(TrLocalDate(2026, 6, 20));
            guardedLineCtrl.select(TrLocalDate(2026, 6, 20));
            expect(guardedCalCtrl.value, isNull);
            expect(guardedLineCtrl.value, isNull);
          } finally {
            semanticsHandle.dispose();
          }
        },
      );

      testWidgets(
        'TrAvatar sem imagem nem fallback renderiza placeholder seguro com width > 0 e height > 0 e trata falha de imagem sem crash',
        (tester) async {
          await tester.pumpWidget(
            buildTestApp(
              themeMode: ThemeMode.light,
              child: const Center(
                child: TrAvatar(
                  image: null,
                  fallback: null,
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          final avatarSize = tester.getSize(find.byType(TrAvatar));
          expect(avatarSize.width, greaterThan(0));
          expect(avatarSize.height, greaterThan(0));
          expect(
            find.descendant(
              of: find.byType(TrAvatar),
              matching: find.byType(TrIcon),
            ),
            findsOneWidget,
          );

          // Erro de carregamento de ImageProvider cai graciosamente no fallback.
          var reportedErrors = 0;
          await tester.pumpWidget(
            buildTestApp(
              themeMode: ThemeMode.light,
              child: Center(
                child: TrAvatar(
                  image: const _FailingImageProvider(),
                  fallback: const Text('FB'),
                  onImageError: (_, _) => reportedErrors++,
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(reportedErrors, equals(1));
          expect(find.text('FB'), findsOneWidget);
        },
      );

      testWidgets(
        'TrItemGroup vazio (children: const []) e unitário renderizam 0 divisores sem erro de layout, e TrItem/TrAccordion desabilitados ignoram toque',
        (tester) async {
          var disabledItemTaps = 0;
          var disabledAccordionChanges = 0;

          await tester.pumpWidget(
            buildTestApp(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    const TrItemGroup(
                      key: Key('empty-group'),
                      children: <Widget>[],
                    ),
                    const SizedBox(height: 12),
                    TrItemGroup(
                      key: const Key('single-group'),
                      children: <Widget>[
                        TrItem(
                          enabled: false,
                          title: const Text('Item bloqueado'),
                          onPress: () => disabledItemTaps++,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TrAccordion(
                      onExpandedChanged: (_) => disabledAccordionChanges++,
                      children: const <TrAccordionItem>[
                        TrAccordionItem(
                          enabled: false,
                          title: Text('Acordeão bloqueado'),
                          child: Text('Conteúdo bloqueado'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.byKey(const Key('empty-group')), findsOneWidget);
          expect(
            find.descendant(
              of: find.byKey(const Key('empty-group')),
              matching: find.byType(TrDivider),
            ),
            findsNothing,
          );
          expect(
            find.descendant(
              of: find.byKey(const Key('empty-group')),
              matching: find.byType(Divider),
            ),
            findsNothing,
          );

          expect(
            find.descendant(
              of: find.byKey(const Key('single-group')),
              matching: find.byType(TrDivider),
            ),
            findsNothing,
          );

          await tester.tap(find.text('Item bloqueado'));
          await tester.tap(find.text('Acordeão bloqueado'));
          await tester.pumpAndSettle();

          expect(disabledItemTaps, equals(0));
          expect(disabledAccordionChanges, equals(0));
          expect(find.text('Conteúdo bloqueado').hitTestable(), findsNothing);
        },
      );

      testWidgets(
        'Os 8 componentes de Data Presentation renderizam sem overflow sob 320px e TextScaler 2.0x',
        (tester) async {
          tester.view.physicalSize = const Size(320, 720);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          final errors = <FlutterErrorDetails>[];
          final originalOnError = FlutterError.onError;
          FlutterError.onError = errors.add;

          try {
            final referenceDate = TrLocalDate(2026, 6, 10);

            await tester.pumpWidget(
              buildTestApp(
                textScaler: const TextScaler.linear(2.0),
                disableAnimations: true,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      const TrAvatar(fallback: Text('JD')),
                      const SizedBox(height: 8),
                      const TrBadge.destructive(
                        child: Text('Etiqueta longa responsiva em 320px'),
                      ),
                      const SizedBox(height: 8),
                      const TrCard(
                        title: Text('Título extenso do card responsivo'),
                        subtitle: Text('Subtítulo detalhado em duas linhas'),
                        child: Text('Corpo do cartão sob escala 2.0x.'),
                      ),
                      const SizedBox(height: 8),
                      TrAccordion(
                        children: const <TrAccordionItem>[
                          TrAccordionItem(
                            initiallyExpanded: true,
                            title: Text('Pergunta responsiva longa'),
                            child: Text('Resposta sem overflow horizontal.'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TrItemGroup(
                        children: <Widget>[
                          TrItem(
                            title: const Text('Configurações gerais'),
                            subtitle: const Text('Preferências de conta'),
                            details: const Text('OK'),
                            onPress: () {},
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TrCalendar(today: referenceDate, initialMonth: referenceDate),
                      const SizedBox(height: 8),
                      TrLineCalendar(
                        initialScroll: referenceDate,
                        today: referenceDate,
                      ),
                    ],
                  ),
                ),
              ),
            );
            await tester.pumpAndSettle();

            expect(errors, isEmpty);
            expect(tester.takeException(), isNull);
          } finally {
            FlutterError.onError = originalOnError;
          }
        },
      );
    },
  );
}

final class _FailingImageProvider extends ImageProvider<_FailingImageProvider> {
  const _FailingImageProvider();

  @override
  Future<_FailingImageProvider> obtainKey(ImageConfiguration configuration) {
    return SynchronousFuture<_FailingImageProvider>(this);
  }

  @override
  ImageStreamCompleter loadImage(
    _FailingImageProvider key,
    ImageDecoderCallback decode,
  ) {
    return OneFrameImageStreamCompleter(
      Future<ImageInfo>.error(StateError('Simulated image load error')),
    );
  }
}
