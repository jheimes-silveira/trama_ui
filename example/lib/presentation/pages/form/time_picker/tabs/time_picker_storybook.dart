import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _timePickerBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrTimePicker`.
final class TimePickerStorybook extends ComponentStorybookTab<TrTimePicker> {
  /// Cria uma [TimePickerStorybook].
  const TimePickerStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrTimePicker>> get contexts => [
    DocumentationStorybookContext<TrTimePicker>(
      id: 'alarm',
      label: 'Alarme',
      caption: 'Ajuste de despertador em cartão dedicado.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(height: 170, child: component)),
    ),
    DocumentationStorybookContext<TrTimePicker>(
      id: 'schedule',
      label: 'Agendamento',
      caption: 'Escolha de horário em modal de reserva.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(height: 170, child: component)),
    ),
    DocumentationStorybookContext<TrTimePicker>(
      id: 'timer',
      label: 'Rotina Automática',
      caption: 'Definição de horário de execução diária.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: SizedBox(height: 170, child: component)),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: '24 horas',
      description: 'Roletas de 00..23 e 00..59.',
    ),
    DocumentationStorybookScenario(
      name: '12 horas (AM/PM)',
      description: 'Roletas de 01..12, minutos e AM/PM.',
    ),
    DocumentationStorybookScenario(
      name: 'Intervalo 15 min',
      description: 'Passos de 15 minutos.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Roletas bloqueadas.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrTimePicker> spec,
  ) {
    return _TimePickerStorybookView(spec: spec);
  }
}

class _TimePickerStorybookView extends StatefulWidget {
  const _TimePickerStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrTimePicker> spec;

  @override
  Storybook<_TimePickerStorybookView> createState() =>
      _TimePickerStorybookViewState();
}

class _TimePickerStorybookViewState extends Storybook<_TimePickerStorybookView>
    with TrStorybookThemeMixin<_TimePickerStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrTimePicker>>
  _presentationContext = ValueNotifier(widget.spec.contexts.first);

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
  late final List<AttributeModel> attributes = <AttributeModel>[
    AttributeModel(
      name: 'hour24',
      type: 'bool',
      description: 'Alterna entre 24h (true) e 12h AM/PM (false).',
      selectedValue: VariableOption(value: true),
      builders: _timePickerBuildersAll,
    ),
    AttributeModel(
      name: 'minuteInterval',
      type: 'int',
      description: 'Passo entre minutos selecionáveis.',
      selectedValue: VariableOption(value: 1),
      builders: _timePickerBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita interação.',
      selectedValue: VariableOption(value: true),
      builders: _timePickerBuildersAll,
    ),
  ];

  @override
  String get title => 'TrTimePicker';

  @override
  String get description =>
      'Seletor de horário com roletas em formato 24h ou 12h (AM/PM).';

  @override
  String get nameObjectInDisplay => 'TrTimePicker';

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom =>
      _buildExtraConfig;

  @override
  void onUpdateTheme(MultipleThemeSettings multipleThemeSettings) {
    setState(() => _previewTheme = null);
  }

  void _setAttribute(String name, dynamic value) {
    final attr = attributes.firstWhere((item) => item.name == name);
    attr.selectedValue = VariableOption(value: value);
  }

  void _applyScenario(int index) {
    switch (index) {
      case 0:
        _setAttribute('hour24', true);
        _setAttribute('minuteInterval', 1);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('hour24', false);
        _setAttribute('minuteInterval', 1);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('hour24', true);
        _setAttribute('minuteInterval', 15);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('hour24', true);
        _setAttribute('minuteInterval', 1);
        _setAttribute('enabled', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrTimePicker.',
      presets: <StorybookQuickPreset>[
        for (var i = 0; i < widget.spec.scenarios.length; i++)
          StorybookQuickPreset(
            label: widget.spec.scenarios[i].name,
            onTap: () => _applyScenario(i),
          ),
      ],
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    final hour24 = _knob<bool>('hour24') ?? true;
    final rawInterval = _knob<int>('minuteInterval') ?? 1;
    final minuteInterval = rawInterval > 0 ? rawInterval : 1;
    final enabled = _knob<bool>('enabled') ?? true;

    return StorybookPreviewScaffold<
      DocumentationStorybookContext<TrTimePicker>
    >(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrTimePicker(
          hour24: hour24,
          minuteInterval: minuteInterval,
          enabled: enabled,
          onChanged: (_) {},
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
