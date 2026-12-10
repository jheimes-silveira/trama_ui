import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _timeFieldBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrTimeField] no preview interativo.
enum TimeFieldPresentationContext {
  scheduling(
    label: 'Agendamento',
    caption: 'Seleção do horário de uma reunião.',
  ),
  openingHours(
    label: 'Horário de abertura',
    caption: 'Horário de abertura em um cadastro de estabelecimento.',
  ),
  reminder(
    label: 'Lembrete',
    caption: 'Horário de disparo de um lembrete em formato 12h.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do campo sobre superfície neutra.',
  );

  const TimeFieldPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _TimeFieldQuickPreset {
  const _TimeFieldQuickPreset({
    required this.title,
    required this.hour24,
    required this.clearable,
    required this.enabled,
    required this.context,
  });

  final String title;
  final bool hour24;
  final bool clearable;
  final bool enabled;
  final TimeFieldPresentationContext context;
}

const _quickPresets = <_TimeFieldQuickPreset>[
  _TimeFieldQuickPreset(
    title: 'Reunião (24h)',
    hour24: true,
    clearable: true,
    enabled: true,
    context: TimeFieldPresentationContext.scheduling,
  ),
  _TimeFieldQuickPreset(
    title: 'Abertura (24h)',
    hour24: true,
    clearable: false,
    enabled: true,
    context: TimeFieldPresentationContext.openingHours,
  ),
  _TimeFieldQuickPreset(
    title: 'Lembrete (12h)',
    hour24: false,
    clearable: true,
    enabled: true,
    context: TimeFieldPresentationContext.reminder,
  ),
  _TimeFieldQuickPreset(
    title: 'Desabilitado',
    hour24: true,
    clearable: false,
    enabled: false,
    context: TimeFieldPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildTimeFieldAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'hour24',
      type: 'bool',
      description: 'Formato de 24 horas (false usa 12h com AM/PM).',
      selectedValue: VariableOption(value: true),
      builders: _timeFieldBuildersAll,
    ),
    AttributeModel(
      name: 'clearable',
      type: 'bool',
      description: 'Exibe botão de limpar.',
      selectedValue: VariableOption(value: true),
      builders: _timeFieldBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o campo.',
      selectedValue: VariableOption(value: true),
      builders: _timeFieldBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrTimeField].
class TimeFieldStorybookPage extends StatefulWidget {
  /// Cria uma [TimeFieldStorybookPage].
  const TimeFieldStorybookPage({super.key});

  @override
  Storybook<TimeFieldStorybookPage> createState() =>
      _TimeFieldStorybookPageState();
}

class _TimeFieldStorybookPageState extends Storybook<TimeFieldStorybookPage>
    with TrStorybookThemeMixin<TimeFieldStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<TimeFieldPresentationContext> _presentationContext =
      ValueNotifier<TimeFieldPresentationContext>(
        TimeFieldPresentationContext.scheduling,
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
  late final List<AttributeModel> attributes = _buildTimeFieldAttributes();

  @override
  String get title => 'TrTimeField';

  @override
  String get description =>
      'Campo de horário com digitação mascarada e popover de seleção. '
      'Alterne formatos e contextos reais e inspecione estados.';

  @override
  String get nameObjectInDisplay => 'TrTimeField';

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

  void _applyQuickPreset(_TimeFieldQuickPreset preset) {
    _setAttribute('hour24', preset.hour24);
    _setAttribute('clearable', preset.clearable);
    _setAttribute('enabled', preset.enabled);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica combinações de formato, limpeza e contexto.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  Widget _buildStage(TrTheme ds, TimeFieldPresentationContext context) {
    return StorybookSurfaceCard(
      child: TrTimeField(
        label: const Text('Horário'),
        description: Text(context.caption),
        initialTime: TrLocalTime(14, 30),
        hour24: _knob<bool>('hour24') ?? true,
        minuteInterval: 15,
        clearable: _knob<bool>('clearable') ?? true,
        enabled: _knob<bool>('enabled') ?? true,
        onChanged: (_) {},
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<TimeFieldPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: TimeFieldPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
