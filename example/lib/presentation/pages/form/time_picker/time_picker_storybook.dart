import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _timePickerBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrTimePicker] no preview.
enum TimePickerPresentationContext {
  scheduling(
    label: 'Agendamento',
    caption: 'Escolha do horário de um compromisso em 24h.',
  ),
  storeHours(
    label: 'Horário de loja',
    caption: 'Definição do horário de funcionamento com passo de 30 min.',
  ),
  reminder(
    label: 'Lembrete',
    caption: 'Horário de um lembrete no formato 12h com AM/PM.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do seletor sobre superfície neutra.',
  );

  const TimePickerPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _TimePickerQuickPreset {
  const _TimePickerQuickPreset({
    required this.title,
    required this.hour24,
    required this.minuteInterval,
    required this.enabled,
    required this.context,
  });

  final String title;
  final bool hour24;
  final int minuteInterval;
  final bool enabled;
  final TimePickerPresentationContext context;
}

const _quickPresets = <_TimePickerQuickPreset>[
  _TimePickerQuickPreset(
    title: 'Agendamento (24h)',
    hour24: true,
    minuteInterval: 15,
    enabled: true,
    context: TimePickerPresentationContext.scheduling,
  ),
  _TimePickerQuickPreset(
    title: 'Loja (30 min)',
    hour24: true,
    minuteInterval: 30,
    enabled: true,
    context: TimePickerPresentationContext.storeHours,
  ),
  _TimePickerQuickPreset(
    title: 'Lembrete (12h)',
    hour24: false,
    minuteInterval: 5,
    enabled: true,
    context: TimePickerPresentationContext.reminder,
  ),
  _TimePickerQuickPreset(
    title: 'Desabilitado',
    hour24: true,
    minuteInterval: 15,
    enabled: false,
    context: TimePickerPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildTimePickerAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'hour24',
      type: 'bool',
      description: 'Formato de 24 horas (false usa 12h com AM/PM).',
      selectedValue: VariableOption(value: true),
      builders: _timePickerBuildersAll,
    ),
    AttributeModel(
      name: 'minuteInterval',
      type: 'int',
      description: 'Passo entre os minutos disponíveis.',
      selectedValue: VariableOption(value: 15),
      builders: _timePickerBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o seletor.',
      selectedValue: VariableOption(value: true),
      builders: _timePickerBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrTimePicker].
class TimePickerStorybookPage extends StatefulWidget {
  /// Cria uma [TimePickerStorybookPage].
  const TimePickerStorybookPage({super.key});

  @override
  Storybook<TimePickerStorybookPage> createState() =>
      _TimePickerStorybookPageState();
}

class _TimePickerStorybookPageState extends Storybook<TimePickerStorybookPage>
    with TrStorybookThemeMixin<TimePickerStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<TimePickerPresentationContext> _presentationContext =
      ValueNotifier<TimePickerPresentationContext>(
        TimePickerPresentationContext.scheduling,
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
    super.dispose();
  }

  T? _knob<T>(String name) => getWhereAttribut(name) as T?;

  @override
  late final List<AttributeModel> attributes = _buildTimePickerAttributes();

  @override
  String get title => 'TrTimePicker';

  @override
  String get description =>
      'Seletor de horário por rodas com formatos 24h/12h e intervalos '
      'configuráveis. Alterne contextos reais e inspecione knobs.';

  @override
  String get nameObjectInDisplay => 'TrTimePicker';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() {
      _previewTheme = null;
    });
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyQuickPreset(_TimePickerQuickPreset preset) {
    _setAttribute('hour24', preset.hour24);
    _setAttribute('minuteInterval', preset.minuteInterval);
    _setAttribute('enabled', preset.enabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica combinações de formato, intervalo e contexto.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, TimePickerPresentationContext context) {
    return StorybookSurfaceCard(
      child: TrTimePicker(
        hour24: _knob<bool>('hour24') ?? true,
        minuteInterval: _knob<int>('minuteInterval') ?? 15,
        enabled: _knob<bool>('enabled') ?? true,
        onChanged: (_) {},
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<TimePickerPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: TimePickerPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
