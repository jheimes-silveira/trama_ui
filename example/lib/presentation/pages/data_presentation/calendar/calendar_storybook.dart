import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

const _calendarBuildersAll = <String>[''];

/// Modo de seleção editável no Storybook do [TrCalendar].
enum CalendarSelectionMode { single, multiple, range }

/// Contextos reais de apresentação do [TrCalendar] no preview interativo.
enum CalendarPresentationContext {
  booking(
    label: 'Agendamento',
    caption:
        'Seleção de uma data única para agendar um serviço ou compromisso.',
  ),
  reportRange(
    label: 'Período',
    caption:
        'Seleção de intervalo para relatórios, filtros e comparações de período.',
  ),
  multipleDays(
    label: 'Múltiplos dias',
    caption:
        'Seleção de várias datas avulsas, como dias de folga ou turnos.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização focada do calendário sobre superfície neutra para inspeção.',
  );

  const CalendarPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _CalendarQuickPreset {
  const _CalendarQuickPreset({
    required this.title,
    required this.mode,
    required this.view,
    required this.blockWeekends,
    required this.semanticsLabel,
    required this.context,
  });

  final String title;
  final CalendarSelectionMode mode;
  final TrCalendarViewMode view;
  final bool blockWeekends;
  final String? semanticsLabel;
  final CalendarPresentationContext context;
}

const _quickPresets = <_CalendarQuickPreset>[
  _CalendarQuickPreset(
    title: 'Data única',
    mode: CalendarSelectionMode.single,
    view: TrCalendarViewMode.days,
    blockWeekends: false,
    semanticsLabel: null,
    context: CalendarPresentationContext.booking,
  ),
  _CalendarQuickPreset(
    title: 'Intervalo',
    mode: CalendarSelectionMode.range,
    view: TrCalendarViewMode.days,
    blockWeekends: false,
    semanticsLabel: 'Período do relatório',
    context: CalendarPresentationContext.reportRange,
  ),
  _CalendarQuickPreset(
    title: 'Múltiplos dias',
    mode: CalendarSelectionMode.multiple,
    view: TrCalendarViewMode.days,
    blockWeekends: false,
    semanticsLabel: 'Dias selecionados',
    context: CalendarPresentationContext.multipleDays,
  ),
  _CalendarQuickPreset(
    title: 'Bloquear fins de semana',
    mode: CalendarSelectionMode.single,
    view: TrCalendarViewMode.days,
    blockWeekends: true,
    semanticsLabel: 'Datas úteis disponíveis',
    context: CalendarPresentationContext.booking,
  ),
  _CalendarQuickPreset(
    title: 'Visão de meses',
    mode: CalendarSelectionMode.range,
    view: TrCalendarViewMode.months,
    blockWeekends: false,
    semanticsLabel: null,
    context: CalendarPresentationContext.reportRange,
  ),
];

List<AttributeModel> _buildCalendarAttributes() {
  return <AttributeModel>[
    AttributeModel.enumType(
      name: 'mode',
      description: 'Tipo de seleção gerenciado pelo controlador.',
      selectedValue: CalendarSelectionMode.single,
      values: CalendarSelectionMode.values,
      builders: _calendarBuildersAll,
    ),
    AttributeModel.enumType(
      name: 'initialView',
      description: 'Página inicial do seletor (dias, meses ou anos).',
      selectedValue: TrCalendarViewMode.days,
      values: TrCalendarViewMode.values,
      builders: _calendarBuildersAll,
    ),
    AttributeModel(
      name: 'blockWeekends',
      type: 'bool',
      description: 'Bloqueia sábados e domingos via selectableDayPredicate.',
      selectedValue: VariableOption(value: false),
      builders: _calendarBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description: 'Rótulo acessível do contêiner do calendário.',
      selectedValue: null,
      canBeNull: true,
      builders: _calendarBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrCalendar].
class CalendarStorybookPage extends StatefulWidget {
  /// Cria uma [CalendarStorybookPage].
  const CalendarStorybookPage({super.key});

  @override
  Storybook<CalendarStorybookPage> createState() =>
      _CalendarStorybookPageState();
}

class _CalendarStorybookPageState extends Storybook<CalendarStorybookPage>
    with TrStorybookThemeMixin<CalendarStorybookPage> {
  static final TrLocalDate _anchorDate = TrLocalDate(2026, 6, 10);

  ThemeData? _previewTheme;
  late TrCalendarController<dynamic> _controller;
  CalendarSelectionMode _mode = CalendarSelectionMode.single;

  final ValueNotifier<CalendarPresentationContext> _presentationContext =
      ValueNotifier<CalendarPresentationContext>(
        CalendarPresentationContext.booking,
      );

  @override
  void initState() {
    super.initState();
    _controller = _buildController(_mode);
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: TrTheme.light(),
          dark: TrTheme.dark(),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _presentationContext.dispose();
    _controller.dispose();
    super.dispose();
  }

  TrCalendarController<dynamic> _buildController(CalendarSelectionMode mode) {
    return switch (mode) {
      CalendarSelectionMode.single => TrCalendarController.date(
        initialMonth: _anchorDate,
        initialDate: TrLocalDate(2026, 6, 15),
      ),
      CalendarSelectionMode.multiple => TrCalendarController.dates(
        initialMonth: _anchorDate,
        initialDates: <TrLocalDate>{
          TrLocalDate(2026, 6, 12),
          TrLocalDate(2026, 6, 18),
        },
      ),
      CalendarSelectionMode.range => TrCalendarController.range(
        initialMonth: _anchorDate,
        initialRange: TrDateRange(
          TrLocalDate(2026, 6, 10),
          TrLocalDate(2026, 6, 16),
        ),
      ),
    };
  }

  void _syncControllerFromMode() {
    final mode = _knob<CalendarSelectionMode>('mode') ??
        CalendarSelectionMode.single;
    if (mode == _mode) {
      return;
    }
    _controller.dispose();
    _controller = _buildController(mode);
    _mode = mode;
  }

  @override
  void onUpdateAttributes(List<AttributeModel> attributes) {
    super.onUpdateAttributes(attributes);
    _syncControllerFromMode();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildCalendarAttributes();

  @override
  String get title => 'TrCalendar';

  @override
  String get description =>
      'Calendário mensal/anual sobre TrLocalDate, TrDateRange e TrLocalizations, '
      'com seleção única, múltipla e por intervalo.';

  @override
  String get nameObjectInDisplay => 'TrCalendar';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = multipleThemeSettings.selectedThemes.currentTheme();
    });
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    if (value == null) {
      attr.selectedValue = VariableOption(value: null);
    } else if (value is Enum) {
      attr.selectedValue = VariableOption(
        value: value,
        textInDisplay: '$value',
        textInSelectedOptions: value.name,
      );
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_CalendarQuickPreset preset) {
    _setAttribute('mode', preset.mode);
    _setAttribute('initialView', preset.view);
    _setAttribute('blockWeekends', preset.blockWeekends);
    _setAttribute('semanticsLabel', preset.semanticsLabel);
    _syncControllerFromMode();
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    final ds = TrTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Cenários prontos',
          style: ds.typography.titleSmall.copyWith(
            color: ds.colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: ds.spacing.xxs),
        Text(
          'Aplica modos de seleção, visão inicial e bloqueio de datas reais.',
          style: ds.typography.bodySmall.copyWith(
            color: ds.colors.onSurfaceVariant,
          ),
        ),
        SizedBox(height: ds.spacing.xs),
        Wrap(
          spacing: ds.spacing.xs,
          runSpacing: ds.spacing.xs,
          children: <Widget>[
            for (final preset in _quickPresets)
              _StoryOptionChip(
                label: preset.title,
                onTap: () => _applyQuickPreset(preset),
              ),
          ],
        ),
      ],
    );
  }

  TrCalendarDayPredicate? _weekendPredicate() {
    final block = _knob<bool>('blockWeekends') ?? false;
    if (!block) {
      return null;
    }
    return (TrLocalDate date) =>
        date.weekday != DateTime.saturday &&
        date.weekday != DateTime.sunday;
  }

  Widget _buildFrame({
    required TrTheme ds,
    required CalendarPresentationContext context,
    required Widget calendar,
  }) {
    if (context == CalendarPresentationContext.standalone) {
      return _buildSurfaceCard(ds, child: Center(child: calendar));
    }

    final String header = switch (context) {
      CalendarPresentationContext.booking => 'Escolha uma data',
      CalendarPresentationContext.reportRange => 'Período do relatório',
      CalendarPresentationContext.multipleDays => 'Selecione os dias',
      CalendarPresentationContext.standalone => 'Inspeção',
    };

    return _buildSurfaceCard(
      ds,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            header,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ds.typography.titleSmall.copyWith(
              color: ds.colors.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: ds.spacing.sm),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: calendar,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSurfaceCard(TrTheme ds, {required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.md),
      decoration: BoxDecoration(
        color: ds.colors.surface,
        borderRadius: ds.borderRadius.md,
        border: Border.all(color: ds.colors.outlineVariant),
      ),
      child: child,
    );
  }

  Widget _buildContextSelector(
    TrTheme ds,
    CalendarPresentationContext activeContext,
  ) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: <Widget>[
        for (final scenario in CalendarPresentationContext.values)
          GestureDetector(
            onTap: () => _presentationContext.value = scenario,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: EdgeInsets.symmetric(
                horizontal: ds.spacing.sm,
                vertical: ds.spacing.xxs + 2,
              ),
              decoration: BoxDecoration(
                color: activeContext == scenario
                    ? ds.colors.primaryContainer
                    : ds.colors.surface,
                borderRadius: ds.borderRadius.sm,
                border: Border.all(
                  color: activeContext == scenario
                      ? ds.colors.primary
                      : ds.colors.outlineVariant,
                ),
              ),
              child: Text(
                scenario.label,
                style: ds.typography.labelSmall.copyWith(
                  color: activeContext == scenario
                      ? ds.colors.onPrimaryContainer
                      : ds.colors.onSurfaceVariant,
                  fontWeight: activeContext == scenario
                      ? FontWeight.w600
                      : FontWeight.w500,
                ),
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final effectiveTheme = _previewTheme ?? Theme.of(context);

    return Theme(
      data: effectiveTheme,
      child: Builder(
        builder: (previewContext) {
          final ds = TrTheme.of(previewContext);
          final view =
              _knob<TrCalendarViewMode>('initialView') ??
              TrCalendarViewMode.days;
          final rawSemantics = _knob<String>('semanticsLabel');
          final semanticsLabel = (rawSemantics != null && rawSemantics.isNotEmpty)
              ? rawSemantics
              : null;

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<CalendarPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, scenario, _) {
                final calendar = TrCalendar(
                  controller: _controller,
                  today: _anchorDate,
                  initialView: view,
                  selectableDayPredicate: _weekendPredicate(),
                  semanticsLabel: semanticsLabel,
                );

                return Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          _buildContextSelector(ds, scenario),
                          SizedBox(height: ds.spacing.sm),
                          _buildFrame(
                            ds: ds,
                            context: scenario,
                            calendar: calendar,
                          ),
                          SizedBox(height: ds.spacing.xs),
                          Text(
                            scenario.caption,
                            style: ds.typography.bodySmall.copyWith(
                              color: ds.colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  @override
  String updatePreviewCode(
    List<AttributeModel> attributes, {
    int level = 1,
    String? newNameClass,
    required String selectedConstructor,
  }) {
    super.updatePreviewCode(
      attributes,
      level: level,
      newNameClass: newNameClass,
      selectedConstructor: selectedConstructor,
    );
    final mode =
        _knob<CalendarSelectionMode>('mode') ?? CalendarSelectionMode.single;
    final view =
        _knob<TrCalendarViewMode>('initialView') ?? TrCalendarViewMode.days;
    final blockWeekends = _knob<bool>('blockWeekends') ?? false;
    final semantics = _knob<String>('semanticsLabel');

    final controllerLine = switch (mode) {
      CalendarSelectionMode.single => 'TrCalendarController.date(),',
      CalendarSelectionMode.multiple => 'TrCalendarController.dates(),',
      CalendarSelectionMode.range => 'TrCalendarController.range(),',
    };

    final lines = <String>[
      'TrCalendar(',
      '  controller: $controllerLine',
      if (view != TrCalendarViewMode.days)
        '  initialView: TrCalendarViewMode.${view.name},',
      if (blockWeekends)
        '  selectableDayPredicate: (d) => d.weekday != DateTime.saturday && d.weekday != DateTime.sunday,',
      if (semantics != null && semantics.isNotEmpty)
        "  semanticsLabel: '$semantics',",
      ')',
    ];
    return lines.join('\n');
  }
}

class _StoryOptionChip extends StatelessWidget {
  const _StoryOptionChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = StorybookThemeScope.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: theme.chipUnselectedBackgroundColor,
          borderRadius: theme.chipBorderRadius,
          border: Border.all(
            color: theme.chipBorderColor,
            width: theme.chipBorderWidth,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: theme.chipUnselectedTextColor,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
