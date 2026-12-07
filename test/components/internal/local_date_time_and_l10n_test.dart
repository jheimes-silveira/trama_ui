import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trama_ui/src/components/_internal/internal.dart';
import 'package:trama_ui/src/localization/localization.dart';

import '../../helpers/test_app.dart';

void main() {
  group('CT-001 — Aritmética de TrLocalDate/TrLocalTime/TrDateRange e i18n em pt_BR e en', () {
    test(
      'TrLocalDate executa soma, subtração, meses, dias do mês, weekday e toDateTime deterministicamente',
      () {
        final plusDaysCases = <({
          TrLocalDate input,
          int days,
          TrLocalDate expected,
        })>[
          (
            input: TrLocalDate(2024, 2, 28),
            days: 1,
            expected: TrLocalDate(2024, 2, 29),
          ),
          (
            input: TrLocalDate(2026, 12, 31),
            days: 1,
            expected: TrLocalDate(2027, 1, 1),
          ),
          (
            input: TrLocalDate(2024, 3, 1),
            days: -1,
            expected: TrLocalDate(2024, 2, 29),
          ),
          (
            input: TrLocalDate(2026, 2, 28),
            days: 1,
            expected: TrLocalDate(2026, 3, 1),
          ),
        ];

        for (final c in plusDaysCases) {
          expect(c.input.plusDays(c.days), equals(c.expected));
        }

        expect(
          TrLocalDate(2024, 3, 1).minusDays(1),
          equals(TrLocalDate(2024, 2, 29)),
        );
        expect(
          TrLocalDate(2024, 1, 31).plusMonths(1),
          equals(TrLocalDate(2024, 2, 29)),
        );
        expect(
          TrLocalDate(2026, 1, 31).plusMonths(1),
          equals(TrLocalDate(2026, 2, 28)),
        );
        expect(
          TrLocalDate(2026, 1, 15).minusMonths(1),
          equals(TrLocalDate(2025, 12, 15)),
        );

        expect(TrLocalDate.daysInMonth(2024, 2), equals(29));
        expect(TrLocalDate.daysInMonth(2026, 2), equals(28));
        expect(TrLocalDate.daysInMonth(2026, 4), equals(30));
        expect(TrLocalDate.daysInMonth(2026, 12), equals(31));

        expect(TrLocalDate(2024, 2, 29).weekday, equals(DateTime.thursday));
        expect(TrLocalDate(2026, 12, 31).weekday, equals(DateTime.thursday));
        expect(
          TrLocalDate(2024, 2, 29).toDateTime(),
          equals(DateTime(2024, 2, 29)),
        );
        expect(
          TrLocalDate(2024, 2, 28).compareTo(TrLocalDate(2024, 2, 29)),
          lessThan(0),
        );

        final range = TrDateRange(
          TrLocalDate(2024, 2, 28),
          TrLocalDate(2024, 3, 2),
        );
        expect(range.contains(TrLocalDate(2024, 2, 28)), isTrue);
        expect(range.contains(TrLocalDate(2024, 2, 29)), isTrue);
        expect(range.contains(TrLocalDate(2024, 3, 2)), isTrue);
        expect(range.contains(TrLocalDate(2024, 2, 27)), isFalse);
        expect(range.contains(TrLocalDate(2024, 3, 3)), isFalse);
        expect(range.inDays, equals(3));
      },
    );

    test(
      'TrLocalTime executa comparação e diferença em minutos deterministicamente',
      () {
        final morning = TrLocalTime(8, 30);
        final lateNight = TrLocalTime(23, 59);
        final withSeconds = TrLocalTime(8, 30, 45);

        expect(morning.compareTo(lateNight), lessThan(0));
        expect(lateNight.compareTo(morning), greaterThan(0));
        expect(morning.compareTo(TrLocalTime(8, 30)), equals(0));
        expect(morning.compareTo(withSeconds), lessThan(0));

        expect(lateNight.differenceInMinutes(morning), equals(929));
        expect(morning.differenceInMinutes(lateNight), equals(-929));
        expect(morning.format24h(), equals('08:30'));
        expect(withSeconds.format24h(includeSeconds: true), equals('08:30:45'));
      },
    );

    test(
      'TrLocalizations retorna rótulos localizados exatos para pt_BR e en',
      () async {
        final ptBr = await TrLocalizations.delegate.load(
          const Locale('pt', 'BR'),
        );
        final en = await TrLocalizations.delegate.load(const Locale('en'));

        expect(ptBr.locale, equals(const Locale('pt', 'BR')));
        expect(ptBr.months.first, equals('Janeiro'));
        expect(ptBr.months.last, equals('Dezembro'));
        expect(ptBr.shortWeekdays.first, equals('Seg'));
        expect(ptBr.shortWeekdays.last, equals('Dom'));
        expect(ptBr.paginationPrevious, equals('Anterior'));
        expect(ptBr.paginationNext, equals('Próxima'));
        expect(ptBr.emptySearchResults, equals('Nenhum resultado encontrado'));
        expect(ptBr.invalidDateError, equals('Data inválida'));
        expect(ptBr.invalidTimeError, equals('Horário inválido'));
        expect(ptBr.closeLabel, equals('Fechar'));
        expect(ptBr.expandLabel, equals('Expandir'));
        expect(ptBr.collapseLabel, equals('Recolher'));
        expect(
          ptBr.formatDate(TrLocalDate(2026, 12, 31)),
          equals('31/12/2026'),
        );
        expect(ptBr.formatTime(TrLocalTime(8, 30)), equals('08:30'));

        expect(en.locale, equals(const Locale('en')));
        expect(en.months.first, equals('January'));
        expect(en.months.last, equals('December'));
        expect(en.shortWeekdays.first, equals('Mon'));
        expect(en.shortWeekdays.last, equals('Sun'));
        expect(en.paginationPrevious, equals('Previous'));
        expect(en.paginationNext, equals('Next'));
        expect(en.emptySearchResults, equals('No results found'));
        expect(en.invalidDateError, equals('Invalid date'));
        expect(en.invalidTimeError, equals('Invalid time'));
        expect(en.closeLabel, equals('Close'));
        expect(en.expandLabel, equals('Expand'));
        expect(en.collapseLabel, equals('Collapse'));
        expect(
          en.formatDate(TrLocalDate(2026, 12, 31)),
          equals('12/31/2026'),
        );
        expect(en.formatTime(TrLocalTime(8, 30)), equals('08:30'));
      },
    );

    testWidgets(
      'buildTestApp carrega TrLocalizations via BuildContext em pt_BR e en',
      (tester) async {
        late TrLocalizations capturedPt;
        await tester.pumpWidget(
          buildTestApp(
            locale: const Locale('pt', 'BR'),
            child: Builder(
              builder: (context) {
                capturedPt = TrLocalizations.of(context);
                return Text(capturedPt.paginationPrevious);
              },
            ),
          ),
        );
        expect(capturedPt.paginationPrevious, equals('Anterior'));
        expect(capturedPt.paginationNext, equals('Próxima'));
        expect(find.text('Anterior'), findsOneWidget);

        late TrLocalizations capturedEn;
        await tester.pumpWidget(
          buildTestApp(
            locale: const Locale('en'),
            child: Builder(
              builder: (context) {
                capturedEn = TrLocalizations.of(context);
                return Text(capturedEn.paginationNext);
              },
            ),
          ),
        );
        expect(capturedEn.paginationPrevious, equals('Previous'));
        expect(capturedEn.paginationNext, equals('Next'));
        expect(find.text('Next'), findsOneWidget);
      },
    );
  });

  group('CT-002 — Rejeição de datas/horários/ranges inválidos e fallback de locale', () {
    test(
      'TrLocalDate rejeita todas as datas fora do domínio calendárico com RangeError',
      () {
        final invalidDates = <({int year, int month, int day})>[
          (year: 2026, month: 2, day: 29),
          (year: 2026, month: 13, day: 1),
          (year: 2026, month: 4, day: 31),
          (year: 2026, month: 0, day: 10),
          (year: 2026, month: 1, day: 0),
          (year: 0, month: 1, day: 1),
        ];

        for (final entry in invalidDates) {
          expect(
            () => TrLocalDate(entry.year, entry.month, entry.day),
            throwsRangeError,
            reason:
                'Expected RangeError for ${entry.year}-${entry.month}-${entry.day}',
          );
        }
      },
    );

    test(
      'TrLocalTime rejeita todos os horários fora do domínio com RangeError',
      () {
        final invalidTimes = <({int hour, int minute, int second})>[
          (hour: 24, minute: 0, second: 0),
          (hour: -1, minute: 10, second: 0),
          (hour: 12, minute: 60, second: 0),
          (hour: 25, minute: 61, second: 0),
          (hour: 12, minute: 30, second: 60),
          (hour: 12, minute: 30, second: -1),
        ];

        for (final entry in invalidTimes) {
          expect(
            () => TrLocalTime(entry.hour, entry.minute, entry.second),
            throwsRangeError,
            reason:
                'Expected RangeError for ${entry.hour}:${entry.minute}:${entry.second}',
          );
        }
      },
    );

    test(
      'TrDateRange rejeita intervalo invertido (start > end) com ArgumentError',
      () {
        expect(
          () => TrDateRange(
            TrLocalDate(2026, 5, 10),
            TrLocalDate(2026, 5, 1),
          ),
          throwsArgumentError,
        );
      },
    );

    test(
      'TrLocalizations aplica fallback determinístico para pt_BR ao resolver Locale fr_FR',
      () async {
        final ptBr = TrLocalizations.fromLocale(const Locale('pt', 'BR'));
        final fromFr = TrLocalizations.fromLocale(const Locale('fr', 'FR'));
        final fromDelegate = await TrLocalizations.delegate.load(
          const Locale('fr', 'FR'),
        );

        for (final resolved in <TrLocalizations>[fromFr, fromDelegate]) {
          expect(resolved.locale, equals(const Locale('pt', 'BR')));
          expect(resolved.months, equals(ptBr.months));
          expect(resolved.shortWeekdays, equals(ptBr.shortWeekdays));
          expect(resolved.paginationPrevious, equals('Anterior'));
          expect(resolved.paginationNext, equals('Próxima'));
          expect(
            resolved.emptySearchResults,
            equals('Nenhum resultado encontrado'),
          );
          expect(resolved.invalidDateError, equals('Data inválida'));
          expect(resolved.invalidTimeError, equals('Horário inválido'));
          expect(resolved.closeLabel, equals('Fechar'));
        }
      },
    );

    testWidgets(
      'TrLocalizations.of(context) aplica fallback para pt_BR quando delegate não está montado',
      (tester) async {
        late TrLocalizations resolved;

        await tester.pumpWidget(
          buildTestApp(
            includeTrLocalizations: false,
            locale: null,
            child: Builder(
              builder: (context) {
                resolved = TrLocalizations.of(context);
                return Text(resolved.emptySearchResults);
              },
            ),
          ),
        );

        expect(resolved.locale, equals(const Locale('pt', 'BR')));
        expect(resolved.paginationPrevious, equals('Anterior'));
        expect(
          resolved.emptySearchResults,
          equals('Nenhum resultado encontrado'),
        );
      },
    );
  });

  group('Helpers internos — WidgetState e posicionamento de Portal', () {
    test(
      'resolveTrWidgetState aplica precedência disabled > error > pressed > hovered > focused > selected > default',
      () {
        final resolver = trWidgetStateProperty<String>(
          defaultValue: 'default',
          selected: 'selected',
          focused: 'focused',
          hovered: 'hovered',
          pressed: 'pressed',
          error: 'error',
          disabled: 'disabled',
        );

        expect(
          resolver.resolve(buildTrWidgetStates(disabled: true, pressed: true)),
          equals('disabled'),
        );
        expect(
          resolver.resolve(buildTrWidgetStates(error: true, hovered: true)),
          equals('error'),
        );
        expect(
          resolver.resolve(buildTrWidgetStates(pressed: true, focused: true)),
          equals('pressed'),
        );
        expect(
          resolver.resolve(buildTrWidgetStates(hovered: true, selected: true)),
          equals('hovered'),
        );
        expect(
          resolver.resolve(buildTrWidgetStates(focused: true, selected: true)),
          equals('focused'),
        );
        expect(
          resolver.resolve(buildTrWidgetStates(selected: true)),
          equals('selected'),
        );
        expect(resolver.resolve(buildTrWidgetStates()), equals('default'));
      },
    );

    test(
      'computeTrPortalPlacement faz flip vertical/horizontal e shift respeitando viewport e viewInsets',
      () {
        final flippedVertically = computeTrPortalPlacement(
          targetRect: const Rect.fromLTWH(20, 520, 100, 40),
          followerSize: const Size(160, 120),
          viewportSize: const Size(400, 600),
        );
        expect(flippedVertically.flippedVertically, isTrue);
        expect(flippedVertically.offset.dy, equals(400));

        // SUT_IS_CORRECT_BECAUSE: flipThenShift alinha à direita do target
        // (380 - 160 = 220) ao zerar overflow horizontal; shift puro faz clamp
        // na margem segura (400 - 8 - 160 = 232).
        final flippedWithKeyboard = computeTrPortalPlacement(
          targetRect: const Rect.fromLTWH(320, 300, 60, 40),
          followerSize: const Size(160, 120),
          viewportSize: const Size(400, 600),
          viewInsets: const EdgeInsets.only(bottom: 260),
        );
        expect(flippedWithKeyboard.flippedHorizontally, isTrue);
        expect(flippedWithKeyboard.flippedVertically, isTrue);
        expect(flippedWithKeyboard.offset.dx, equals(220));
        expect(flippedWithKeyboard.offset.dy, equals(180));

        final shiftedOnly = computeTrPortalPlacement(
          targetRect: const Rect.fromLTWH(320, 300, 60, 40),
          followerSize: const Size(160, 120),
          viewportSize: const Size(400, 600),
          viewInsets: const EdgeInsets.only(bottom: 260),
          overflow: TrPortalOverflowStrategy.shift,
        );
        expect(shiftedOnly.flippedHorizontally, isFalse);
        expect(shiftedOnly.flippedVertically, isFalse);
        expect(shiftedOnly.offset.dx, equals(232));
        expect(shiftedOnly.offset.dy, equals(212));
      },
    );
  });
}
