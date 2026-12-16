import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';

const _schedulerBuildersAll = <String>[''];

/// Vista editável no Storybook do [TrScheduler].
enum SchedulerStoryView { day, week, month, schedule }

/// Contextos reais de apresentação do [TrScheduler] no preview interativo.
enum SchedulerPresentationContext {
  clinic(
    label: 'Clínica',
    caption: 'Agenda semanal de consultas com remarcação por arraste.',
  ),
  project(
    label: 'Projeto',
    caption: 'Rituais do time em lista cronológica (vista Agenda).',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do scheduler sobre superfície neutra.',
  );

  const SchedulerPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _SchedulerQuickPreset {
  const _SchedulerQuickPreset({
    required this.title,
    required this.view,
    required this.allowReorder,
    required this.semanticsLabel,
    required this.context,
  });

  final String title;
  final SchedulerStoryView view;
  final bool allowReorder;
  final String? semanticsLabel;
  final SchedulerPresentationContext context;
}

const _quickPresets = <_SchedulerQuickPreset>[
  _SchedulerQuickPreset(
    title: 'Semana clínica',
    view: SchedulerStoryView.week,
    allowReorder: true,
    semanticsLabel: 'Agenda da clínica',
    context: SchedulerPresentationContext.clinic,
  ),
  _SchedulerQuickPreset(
    title: 'Mês escolar',
    view: SchedulerStoryView.month,
    allowReorder: true,
    semanticsLabel: null,
    context: SchedulerPresentationContext.standalone,
  ),
  _SchedulerQuickPreset(
    title: 'Agenda do projeto',
    view: SchedulerStoryView.schedule,
    allowReorder: true,
    semanticsLabel: null,
    context: SchedulerPresentationContext.project,
  ),
  _SchedulerQuickPreset(
    title: 'Dia isolado',
    view: SchedulerStoryView.day,
    allowReorder: true,
    semanticsLabel: null,
    context: SchedulerPresentationContext.standalone,
  ),
  _SchedulerQuickPreset(
    title: 'Somente leitura',
    view: SchedulerStoryView.week,
    allowReorder: false,
    semanticsLabel: 'Agenda somente leitura',
    context: SchedulerPresentationContext.clinic,
  ),
];

List<AttributeModel> _buildSchedulerAttributes() {
  return <AttributeModel>[
    AttributeModel.enumType(
      name: 'view',
      description: 'Visualização do scheduler (dia, semana, mês ou agenda).',
      selectedValue: SchedulerStoryView.week,
      values: SchedulerStoryView.values,
      builders: _schedulerBuildersAll,
    ),
    AttributeModel(
      name: 'allowReorder',
      type: 'bool',
      description: 'Habilita arrastar e redimensionar eventos.',
      selectedValue: VariableOption(value: true),
      builders: _schedulerBuildersAll,
    ),
    AttributeModel.string(
      name: 'semanticsLabel',
      description: 'Rótulo acessível do contêiner do scheduler.',
      selectedValue: null,
      canBeNull: true,
      builders: _schedulerBuildersAll,
    ),
  ];
}

TrSchedulerViewConfiguration _configForView(SchedulerStoryView view) {
  return switch (view) {
    SchedulerStoryView.day => const TrSchedulerDayViewConfiguration(),
    SchedulerStoryView.week => const TrSchedulerMultiDayViewConfiguration(),
    SchedulerStoryView.month => const TrSchedulerMonthViewConfiguration(),
    SchedulerStoryView.schedule => const TrSchedulerScheduleViewConfiguration(),
  };
}

List<TrSchedulerEvent> _storyEvents() {
  return <TrSchedulerEvent>[
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 15, 9),
      end: DateTime.utc(2026, 6, 15, 10),
      title: 'Consulta — Maria Silva',
    ),
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 15, 11),
      end: DateTime.utc(2026, 6, 15, 12),
      title: 'Retorno — João Pedro',
    ),
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 16, 14),
      end: DateTime.utc(2026, 6, 16, 15, 30),
      title: 'Daily do projeto',
    ),
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 18),
      end: DateTime.utc(2026, 6, 19),
      title: 'Inventário (dia inteiro)',
      isAllDay: true,
    ),
    TrSchedulerEvent(
      start: DateTime.utc(2026, 6, 19, 10),
      end: DateTime.utc(2026, 6, 19, 11),
      title: 'Aula de Flutter',
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrScheduler].
class TrSchedulerStorybookPage extends StatefulWidget {
  /// Creates a [TrSchedulerStorybookPage].
  const TrSchedulerStorybookPage({super.key});

  @override
  Storybook<TrSchedulerStorybookPage> createState() =>
      _TrSchedulerStorybookPageState();
}

class _TrSchedulerStorybookPageState extends Storybook<TrSchedulerStorybookPage>
    with TrStorybookThemeMixin<TrSchedulerStorybookPage> {
  ThemeData? _previewTheme;

  late final TrSchedulerEventsController<TrSchedulerEvent> _eventsController =
      TrSchedulerEventsController<TrSchedulerEvent>(
        initialEvents: _storyEvents(),
      );

  late final TrSchedulerController _controller = TrSchedulerController(
    viewConfiguration: const TrSchedulerMultiDayViewConfiguration(),
    initialDate: DateTime.utc(2026, 6, 15),
    today: DateTime.utc(2026, 6, 15),
  );

  final ValueNotifier<SchedulerPresentationContext> _presentationContext =
      ValueNotifier<SchedulerPresentationContext>(
        SchedulerPresentationContext.clinic,
      );

  @override
  void initState() {
    super.initState();
    multipleThemeSettings = MultipleThemeSettings(
      selectableThemes: <ThemeSettings>[
        ThemeSettings(
          title: 'Trama UI (claro / escuro)',
          light: trStorybookFmTheme(TrTheme.light()),
          dark: trStorybookFmTheme(TrTheme.dark()),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _presentationContext.dispose();
    _eventsController.dispose();
    _controller.dispose();
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildSchedulerAttributes();

  @override
  String get title => 'TrScheduler';

  @override
  String get description =>
      'Calendário avançado com vistas Dia/Semana/Mês/Agenda, eventos '
      'arrastáveis e tema integrado ao TrTheme.';

  @override
  String get nameObjectInDisplay => 'TrScheduler';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = null;
    });
  }

  @override
  void onUpdateAttributes(List<AttributeModel> attributes) {
    super.onUpdateAttributes(attributes);
    final view = _knob<SchedulerStoryView>('view') ?? SchedulerStoryView.week;
    final config = _configForView(view);
    if (_controller.viewConfiguration != config) {
      _controller.viewConfiguration = config;
    }
    setState(() {});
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

  void _applyQuickPreset(_SchedulerQuickPreset preset) {
    _setAttribute('view', preset.view);
    _setAttribute('allowReorder', preset.allowReorder);
    _setAttribute('semanticsLabel', preset.semanticsLabel);
    _controller.viewConfiguration = _configForView(preset.view);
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
          'Aplica vista, modo somente leitura e contexto real em 1 clique.',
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
              GestureDetector(
                onTap: () => _applyQuickPreset(preset),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: ds.spacing.sm,
                    vertical: ds.spacing.xxs + 2,
                  ),
                  decoration: BoxDecoration(
                    color: ds.colors.surface,
                    borderRadius: ds.borderRadius.sm,
                    border: Border.all(color: ds.colors.outlineVariant),
                  ),
                  child: Text(
                    preset.title,
                    style: ds.typography.labelSmall.copyWith(
                      color: ds.colors.onSurface,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildContextSelector(
    TrTheme ds,
    SchedulerPresentationContext active,
  ) {
    return Wrap(
      spacing: ds.spacing.xs,
      runSpacing: ds.spacing.xs,
      children: <Widget>[
        for (final scenario in SchedulerPresentationContext.values)
          GestureDetector(
            onTap: () => _presentationContext.value = scenario,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: EdgeInsets.symmetric(
                horizontal: ds.spacing.sm,
                vertical: ds.spacing.xxs + 2,
              ),
              decoration: BoxDecoration(
                color: active == scenario
                    ? ds.colors.primaryContainer
                    : ds.colors.surface,
                borderRadius: ds.borderRadius.sm,
                border: Border.all(
                  color: active == scenario
                      ? ds.colors.primary
                      : ds.colors.outlineVariant,
                ),
              ),
              child: Text(
                scenario.label,
                style: ds.typography.labelSmall.copyWith(
                  color: active == scenario
                      ? ds.colors.onPrimaryContainer
                      : ds.colors.onSurfaceVariant,
                  fontWeight: active == scenario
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
          final allowReorder = _knob<bool>('allowReorder') ?? true;
          final rawSemantics = _knob<String>('semanticsLabel');
          final semanticsLabel =
              (rawSemantics != null && rawSemantics.isNotEmpty)
              ? rawSemantics
              : null;

          return Scaffold(
            backgroundColor: ds.colors.background,
            body: ValueListenableBuilder<SchedulerPresentationContext>(
              valueListenable: _presentationContext,
              builder: (context, scenario, _) {
                final scheduler = TrScheduler(
                  controller: _controller,
                  eventsController: _eventsController,
                  allowReorder: allowReorder,
                  semanticsLabel: semanticsLabel,
                );

                return Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(ds.spacing.md),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 640),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          _buildContextSelector(ds, scenario),
                          SizedBox(height: ds.spacing.sm),
                          Container(
                            decoration: BoxDecoration(
                              color: ds.colors.surface,
                              borderRadius: ds.borderRadius.md,
                              border: Border.all(
                                color: ds.colors.outlineVariant,
                              ),
                            ),
                            padding: EdgeInsets.all(ds.spacing.sm),
                            child: SizedBox(height: 520, child: scheduler),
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
    final view = _knob<SchedulerStoryView>('view') ?? SchedulerStoryView.week;
    final allowReorder = _knob<bool>('allowReorder') ?? true;
    final semantics = _knob<String>('semanticsLabel');
    final configName = switch (view) {
      SchedulerStoryView.day => 'TrSchedulerDayViewConfiguration',
      SchedulerStoryView.week => 'TrSchedulerMultiDayViewConfiguration',
      SchedulerStoryView.month => 'TrSchedulerMonthViewConfiguration',
      SchedulerStoryView.schedule => 'TrSchedulerScheduleViewConfiguration',
    };

    final lines = <String>[
      'TrSchedulerController(',
      '  viewConfiguration: const $configName(),',
      ')',
      '',
      'TrScheduler(',
      '  controller: controller,',
      '  eventsController: eventsController,',
      if (!allowReorder) '  allowReorder: false,',
      if (semantics != null && semantics.isNotEmpty)
        "  semanticsLabel: '$semantics',",
      ')',
    ];
    return lines.join('\n');
  }
}
