import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

const _lineCalendarBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrLineCalendar] no preview interativo.
enum LineCalendarPresentationContext {
  deliverySlots(
    label: 'Entrega',
    caption:
        'Faixa horizontal para escolher rapidamente uma data de entrega.',
  ),
  booking(
    label: 'Agendamento',
    caption:
        'Seleção de dia em uma barra compacta de agendamento de serviços.',
  ),
  availability(
    label: 'Disponibilidade',
    caption:
        'Dias indisponíveis bloqueados por predicado em um calendário de vagas.',
  ),
  standalone(
    label: 'Isolado',
    caption:
        'Visualização focada da faixa de datas sobre superfície neutra para inspeção.',
  );

  const LineCalendarPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _LineCalendarQuickPreset {
  const _LineCalendarQuickPreset({
    required this.title,
    required this.selected,
    required this.blockWeekends,
    required this.semanticsLabel,
    required this.context,
  });

  final String title;
  final bool selected;
  final bool blockWeekends;
  final String? semanticsLabel;
  final LineCalendarPresentationContext context;
}

const _quickPresets = <_LineCalendarQuickPreset>[
  _LineCalendarQuickPreset(
    title: 'Dia selecionado',
    selected: true,
    blockWeekends: false,
    semanticsLabel: 'Data de entrega selecionada',
    context: LineCalendarPresentationContext.deliverySlots,
  ),
  _LineCalendarQuickPreset(
    title: 'Sem seleção',
    selected: false,
    blockWeekends: false,
    semanticsLabel: null,
    context: LineCalendarPresentationContext.booking,
  ),
  _LineCalendarQuickPreset(
    title: 'Bloquear fins de semana',
    selected: true,
    blockWeekends: true,
    semanticsLabel: 'Datas úteis de entrega',
    context: LineCalendarPresentationContext.availability,
  ),
  _LineCalendarQuickPreset(
    title: 'Semana de entrega',
    selected: false,
    blockWeekends: false,
    semanticsLabel: 'Escolha um dia para entrega',
    context: LineCalendarPresentationContext.deliverySlots,
  ),
  _LineCalendarQuickPreset(
    title: 'Isolado',
    selected: true,
    blockWeekends: false,
    semanticsLabel: null,
    context: LineCalendarPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildLineCalendarAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'selected',
      type: 'bool',
      description: 'Define uma data inicialmente selecionada no controlador.',
      selectedValue: VariableOption(value: true),
      builders: _lineCalendarBuildersAll,
    ),
    AttributeModel(
      name: 'blockWeekends',
      type: 'bool',
      description: 'Bloqueia sábados e domingos via selectableDayPredicate.',
      selectedValue: VariableOption(value: false),
      builders: _lineCalendarBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description: 'Rótulo acessível que descreve a faixa horizontal.',
      selectedValue: null,
      canBeNull: true,
      builders: _lineCalendarBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrLineCalendar].
class LineCalendarStorybookPage extends StatefulWidget {
  /// Cria uma [LineCalendarStorybookPage].
  const LineCalendarStorybookPage({super.key});

  @override
  Storybook<LineCalendarStorybookPage> createState() =>
      _LineCalendarStorybookPageState();
}

class _LineCalendarStorybookPageState
    extends Storybook<LineCalendarStorybookPage>
    with TrStorybookThemeMixin<LineCalendarStorybookPage> {
  static final TrLocalDate _anchorDate = TrLocalDate(2026, 6, 10);
  static final TrLocalDate _selectedDate = TrLocalDate(2026, 6, 15);

  ThemeData? _previewTheme;
  late TrLineCalendarController _controller;
  bool _hasSelection = true;

  final ValueNotifier<LineCalendarPresentationContext> _presentationContext =
      ValueNotifier<LineCalendarPresentationContext>(
        LineCalendarPresentationContext.deliverySlots,
      );

  @override
  void initState() {
    super.initState();
    _controller = _buildController(_hasSelection);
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

  TrLineCalendarController _buildController(bool selected) {
    return TrLineCalendarController(
      initialDate: selected ? _selectedDate : null,
    );
  }

  void _syncControllerFromKnobs() {
    final selected = _knob<bool>('selected') ?? true;
    if (selected == _hasSelection) {
      return;
    }
    _controller.dispose();
    _controller = _buildController(selected);
    _hasSelection = selected;
  }

  @override
  void onUpdateAttributes(List<AttributeModel> attributes) {
    super.onUpdateAttributes(attributes);
    _syncControllerFromKnobs();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildLineCalendarAttributes();

  @override
  String get title => 'TrLineCalendar';

  @override
  String get description =>
      'Faixa horizontal lazy (ListView.builder) para seleção rápida de datas '
      'TrLocalDate com rótulos localizados e bloqueio por predicado.';

  @override
  String get nameObjectInDisplay => 'TrLineCalendar';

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
    } else {
      attr.selectedValue = VariableOption(value: value);
    }
  }

  void _applyQuickPreset(_LineCalendarQuickPreset preset) {
    _setAttribute('selected', preset.selected);
    _setAttribute('blockWeekends', preset.blockWeekends);
    _setAttribute('semanticsLabel', preset.semanticsLabel);
    _syncControllerFromKnobs();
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
          'Aplica combinações reais de seleção, bloqueio e contexto.',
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

  TrLineCalendarDayPredicate? _weekendPredicate() {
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
    required LineCalendarPresentationContext context,
    required Widget lineCalendar,
  }) {
    if (context == LineCalendarPresentationContext.standalone) {
      return _buildSurfaceCard(ds, child: lineCalendar);
    }

    final String header = switch (context) {
      LineCalendarPresentationContext.deliverySlots => 'Data de entrega',
      LineCalendarPresentationContext.booking => 'Agende seu horário',
      LineCalendarPresentationContext.availability => 'Vagas disponíveis',
      LineCalendarPresentationContext.standalone => 'Inspeção',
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
          lineCalendar,
        ],
      ),
    );
  }

  Widget _buildSurfaceCard(TrTheme ds, {required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(ds.spacing.sm),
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
    LineCalendarPresentationContext activeContext,
  ) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: <Widget>[
        for (final scenario in LineCalendarPresentationContext.values)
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
          final rawSemantics = _knob<String>('semanticsLabel');
          final semanticsLabel = (rawSemantics != null && rawSemantics.isNotEmpty)
              ? rawSemantics
              : null;

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<LineCalendarPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, scenario, _) {
                final lineCalendar = TrLineCalendar(
                  controller: _controller,
                  initialScroll: _anchorDate,
                  today: _anchorDate,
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
                            lineCalendar: lineCalendar,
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
    final selected = _knob<bool>('selected') ?? true;
    final blockWeekends = _knob<bool>('blockWeekends') ?? false;
    final semantics = _knob<String>('semanticsLabel');

    final lines = <String>[
      'TrLineCalendar(',
      '  controller: TrLineCalendarController(${selected ? 'initialDate: today' : ''}),',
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
