import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:trama_ui/src/components/_internal/tr_local_date.dart';
import 'package:trama_ui/src/components/_internal/tr_local_time.dart';

/// Contrato de localização para componentes da Trama UI.
///
/// Suporta Português Brasileiro (`pt_BR`, padrão) e Inglês (`en`), usando
/// apenas o Dart SDK + `intl` sem geradores externos de localização. Locales
/// desconhecidos ou ausência de delegates de [Localizations] fazem fallback
/// determinístico para `pt_BR`.
@immutable
final class TrLocalizations {
  const TrLocalizations._({
    required this.locale,
    required this.months,
    required this.shortMonths,
    required this.weekdays,
    required this.shortWeekdays,
    required this.narrowWeekdays,
    required this.firstDayOfWeek,
    required this.dateFormatPattern,
    required this.paginationPrevious,
    required this.paginationNext,
    required this.paginationPagePrefix,
    required this.searchPlaceholder,
    required this.emptySearchResults,
    required this.selectPlaceholder,
    required this.invalidDateError,
    required this.invalidTimeError,
    required this.dateOutOfRangeError,
    required this.requiredFieldError,
    required this.closeLabel,
    required this.expandLabel,
    required this.collapseLabel,
    required this.clearLabel,
    required this.previousMonthLabel,
    required this.nextMonthLabel,
    required this.dialogLabel,
    required this.sheetLabel,
    required this.menuLabel,
  });

  /// Resolve a instância apropriada de [TrLocalizations] para [locale].
  ///
  /// Retorna strings em inglês para locales `en` e faz fallback determinístico
  /// para Português Brasileiro (`pt_BR`) para `pt` e qualquer locale não suportado.
  factory TrLocalizations.fromLocale(Locale locale) {
    if (locale.languageCode.toLowerCase() == 'en') {
      return _en;
    }
    return _ptBr;
  }

  /// Resolve [TrLocalizations] a partir de uma tag de idioma BCP-47 ou com
  /// sublinhado, como `'pt_BR'`, `'pt-BR'`, `'en'` ou `'fr_FR'`.
  factory TrLocalizations.fromLanguageTag(String tag) {
    final normalized = tag.trim().replaceAll('-', '_');
    if (normalized.isEmpty) {
      return _ptBr;
    }
    final parts = normalized.split('_');
    final languageCode = parts.first;
    final countryCode = parts.length > 1 && parts[1].isNotEmpty ? parts[1] : null;
    return TrLocalizations.fromLocale(Locale(languageCode, countryCode));
  }

  /// [LocalizationsDelegate] do Flutter para [TrLocalizations].
  static const LocalizationsDelegate<TrLocalizations> delegate =
      TrLocalizationsDelegate();

  /// Locales com traduções dedicadas.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('pt', 'BR'),
    Locale('en'),
  ];

  /// Retorna o [TrLocalizations] ativo de [context], fazendo fallback seguro
  /// para `pt_BR` quando [delegate] não está registrado na árvore de widgets.
  static TrLocalizations of(BuildContext context) {
    return Localizations.of<TrLocalizations>(context, TrLocalizations) ?? _ptBr;
  }

  static const TrLocalizations _ptBr = TrLocalizations._(
    locale: Locale('pt', 'BR'),
    months: <String>[
      'Janeiro',
      'Fevereiro',
      'Março',
      'Abril',
      'Maio',
      'Junho',
      'Julho',
      'Agosto',
      'Setembro',
      'Outubro',
      'Novembro',
      'Dezembro',
    ],
    shortMonths: <String>[
      'Jan',
      'Fev',
      'Mar',
      'Abr',
      'Mai',
      'Jun',
      'Jul',
      'Ago',
      'Set',
      'Out',
      'Nov',
      'Dez',
    ],
    weekdays: <String>[
      'Segunda-feira',
      'Terça-feira',
      'Quarta-feira',
      'Quinta-feira',
      'Sexta-feira',
      'Sábado',
      'Domingo',
    ],
    shortWeekdays: <String>[
      'Seg',
      'Ter',
      'Qua',
      'Qui',
      'Sex',
      'Sáb',
      'Dom',
    ],
    narrowWeekdays: <String>['S', 'T', 'Q', 'Q', 'S', 'S', 'D'],
    firstDayOfWeek: DateTime.sunday,
    dateFormatPattern: 'dd/MM/yyyy',
    paginationPrevious: 'Anterior',
    paginationNext: 'Próxima',
    paginationPagePrefix: 'Página',
    searchPlaceholder: 'Buscar...',
    emptySearchResults: 'Nenhum resultado encontrado',
    selectPlaceholder: 'Selecione uma opção',
    invalidDateError: 'Data inválida',
    invalidTimeError: 'Horário inválido',
    dateOutOfRangeError: 'Data fora do intervalo permitido',
    requiredFieldError: 'Campo obrigatório',
    closeLabel: 'Fechar',
    expandLabel: 'Expandir',
    collapseLabel: 'Recolher',
    clearLabel: 'Limpar',
    previousMonthLabel: 'Mês anterior',
    nextMonthLabel: 'Próximo mês',
    dialogLabel: 'Diálogo',
    sheetLabel: 'Painel',
    menuLabel: 'Menu',
  );

  static const TrLocalizations _en = TrLocalizations._(
    locale: Locale('en'),
    months: <String>[
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ],
    shortMonths: <String>[
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ],
    weekdays: <String>[
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ],
    shortWeekdays: <String>[
      'Mon',
      'Tue',
      'Wed',
      'Thu',
      'Fri',
      'Sat',
      'Sun',
    ],
    narrowWeekdays: <String>['M', 'T', 'W', 'T', 'F', 'S', 'S'],
    firstDayOfWeek: DateTime.sunday,
    dateFormatPattern: 'MM/dd/yyyy',
    paginationPrevious: 'Previous',
    paginationNext: 'Next',
    paginationPagePrefix: 'Page',
    searchPlaceholder: 'Search...',
    emptySearchResults: 'No results found',
    selectPlaceholder: 'Select an option',
    invalidDateError: 'Invalid date',
    invalidTimeError: 'Invalid time',
    dateOutOfRangeError: 'Date out of allowed range',
    requiredFieldError: 'Required field',
    closeLabel: 'Close',
    expandLabel: 'Expand',
    collapseLabel: 'Collapse',
    clearLabel: 'Clear',
    previousMonthLabel: 'Previous month',
    nextMonthLabel: 'Next month',
    dialogLabel: 'Dialog',
    sheetLabel: 'Sheet',
    menuLabel: 'Menu',
  );

  /// Locale canônico resolvido (`pt_BR` ou `en`).
  final Locale locale;

  /// Nomes completos dos meses indexados em `0..11` (Janeiro..Dezembro).
  final List<String> months;

  /// Nomes abreviados dos meses indexados em `0..11`.
  final List<String> shortMonths;

  /// Nomes completos dos dias da semana em ordem ISO `0..6` (Segunda..Domingo).
  final List<String> weekdays;

  /// Nomes abreviados dos dias da semana em ordem ISO `0..6` (Segunda..Domingo).
  final List<String> shortWeekdays;

  /// Rótulos de uma letra dos dias da semana em ordem ISO `0..6` (Segunda..Domingo).
  final List<String> narrowWeekdays;

  /// Primeiro dia da semana em notação ISO (`DateTime.sunday` = 7).
  final int firstDayOfWeek;

  /// Padrão numérico de formato de data usado com o [DateFormat] do pacote `intl`.
  final String dateFormatPattern;

  /// Rótulo da ação "anterior" na paginação.
  final String paginationPrevious;

  /// Rótulo da ação "próxima" na paginação.
  final String paginationNext;

  /// Prefixo usado para construir rótulos acessíveis de página.
  final String paginationPagePrefix;

  /// Placeholder padrão de campos de busca.
  final String searchPlaceholder;

  /// Mensagem de estado vazio quando um filtro de busca não encontra resultados.
  final String emptySearchResults;

  /// Placeholder padrão para campos de seleção.
  final String selectPlaceholder;

  /// Mensagem de erro para datas malformadas ou inexistentes no calendário.
  final String invalidDateError;

  /// Mensagem de erro para horários malformados ou fora do intervalo.
  final String invalidTimeError;

  /// Mensagem de erro quando uma data está fora dos limites mínimo/máximo permitidos.
  final String dateOutOfRangeError;

  /// Mensagem de erro padrão para campos obrigatórios vazios.
  final String requiredFieldError;

  /// Rótulo semântico para botões/ações de fechar.
  final String closeLabel;

  /// Rótulo semântico para gatilhos de expandir (ex.: acordeão, colapsável).
  final String expandLabel;

  /// Rótulo semântico para gatilhos de recolher.
  final String collapseLabel;

  /// Rótulo semântico para limpar valores de campos.
  final String clearLabel;

  /// Rótulo semântico para navegar ao mês anterior no calendário.
  final String previousMonthLabel;

  /// Rótulo semântico para navegar ao próximo mês no calendário.
  final String nextMonthLabel;

  /// Rótulo semântico de papel para diálogos.
  final String dialogLabel;

  /// Rótulo semântico de papel para painéis (sheets).
  final String sheetLabel;

  /// Rótulo semântico de papel para menus.
  final String menuLabel;

  /// Retorna o nome completo localizado de [month] (`1..12`).
  String monthName(int month) {
    RangeError.checkValueInInterval(month, 1, 12, 'month');
    return months[month - 1];
  }

  /// Retorna o nome abreviado localizado de [month] (`1..12`).
  String shortMonthName(int month) {
    RangeError.checkValueInInterval(month, 1, 12, 'month');
    return shortMonths[month - 1];
  }

  /// Retorna o nome completo localizado do dia da semana ISO [weekday] (`1..7`).
  String weekdayName(int weekday) {
    RangeError.checkValueInInterval(weekday, 1, 7, 'weekday');
    return weekdays[weekday - 1];
  }

  /// Retorna o nome abreviado localizado do dia da semana ISO [weekday] (`1..7`).
  String shortWeekdayName(int weekday) {
    RangeError.checkValueInInterval(weekday, 1, 7, 'weekday');
    return shortWeekdays[weekday - 1];
  }

  /// Retorna um rótulo acessível para um número de página na paginação.
  String paginationPageLabel(int page) => '$paginationPagePrefix $page';

  /// Formata [date] usando o [DateFormat] do `intl` com [dateFormatPattern].
  String formatDate(TrLocalDate date) {
    return DateFormat(dateFormatPattern).format(date.toDateTime());
  }

  /// Formata [time] usando o [DateFormat] do `intl` em notação de 24h ou 12h.
  String formatTime(TrLocalTime time, {bool use24HourFormat = true}) {
    final reference = DateTime(2000, 1, 1, time.hour, time.minute, time.second);
    final pattern = use24HourFormat ? 'HH:mm' : 'hh:mm a';
    return DateFormat(pattern).format(reference);
  }

  /// Formata um cabeçalho localizado de mês e ano (ex.: `'Janeiro 2026'`).
  String formatMonthYear(int year, int month) => '${monthName(month)} $year';
}

/// [LocalizationsDelegate] que carrega [TrLocalizations] de forma síncrona com
/// fallback determinístico para `pt_BR` em locales não suportados.
final class TrLocalizationsDelegate
    extends LocalizationsDelegate<TrLocalizations> {
  const TrLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<TrLocalizations> load(Locale locale) {
    return SynchronousFuture<TrLocalizations>(
      TrLocalizations.fromLocale(locale),
    );
  }

  @override
  bool shouldReload(covariant TrLocalizationsDelegate old) => false;
}
