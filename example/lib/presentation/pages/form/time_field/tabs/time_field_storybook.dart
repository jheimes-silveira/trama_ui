import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../../core/pages/component_documentation.dart';
import '../../../../../theme/storybook_theme_config.dart';
import '../../../../widgets/storybook_preview_support.dart';

const _timeFieldBuildersAll = <String>[''];

/// Aba Storybook da documentação de `TrTimeField`.
final class TimeFieldStorybook extends ComponentStorybookTab<TrTimeField> {
  /// Cria uma [TimeFieldStorybook].
  const TimeFieldStorybook({super.key, required super.info});

  @override
  List<DocumentationStorybookContext<TrTimeField>> get contexts => [
    DocumentationStorybookContext<TrTimeField>(
      id: 'meeting',
      label: 'Agendamento',
      caption: 'Definição de horário de reunião em formulário.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrTimeField>(
      id: 'shift',
      label: 'Escala de Trabalho',
      caption: 'Configuração de início de turno.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
    DocumentationStorybookContext<TrTimeField>(
      id: 'reminder',
      label: 'Lembrete',
      caption: 'Escolha de horário para alerta diário.',
      contextBuilder: (context, component) =>
          StorybookSurfaceCard(child: component),
    ),
  ];

  @override
  List<DocumentationStorybookScenario> get scenarios => const [
    DocumentationStorybookScenario(
      name: '24 horas',
      description: 'Formato HH:mm padrão.',
    ),
    DocumentationStorybookScenario(
      name: '12 horas (AM/PM)',
      description: 'Formato com indicador AM/PM.',
    ),
    DocumentationStorybookScenario(
      name: 'Limpável',
      description: 'Com botão de limpar habilitado.',
    ),
    DocumentationStorybookScenario(
      name: 'Desabilitado',
      description: 'Campo bloqueado.',
    ),
  ];

  @override
  Widget buildStorybook(
    BuildContext context,
    DocumentationStorybookSpec<TrTimeField> spec,
  ) {
    return _TimeFieldStorybookView(spec: spec);
  }
}

class _TimeFieldStorybookView extends StatefulWidget {
  const _TimeFieldStorybookView({required this.spec});

  final DocumentationStorybookSpec<TrTimeField> spec;

  @override
  Storybook<_TimeFieldStorybookView> createState() =>
      _TimeFieldStorybookViewState();
}

class _TimeFieldStorybookViewState extends Storybook<_TimeFieldStorybookView>
    with TrStorybookThemeMixin<_TimeFieldStorybookView> {
  ThemeData? _previewTheme;

  late final ValueNotifier<DocumentationStorybookContext<TrTimeField>>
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
      description: 'Usa formato 24h (true) ou 12h AM/PM (false).',
      selectedValue: VariableOption(value: true),
      builders: _timeFieldBuildersAll,
    ),
    AttributeModel(
      name: 'clearable',
      type: 'bool',
      description: 'Exibe botão de limpeza.',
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

  @override
  String get title => 'TrTimeField';

  @override
  String get description =>
      'Campo de horário com digitação, popover de roletas e validação.';

  @override
  String get nameObjectInDisplay => 'TrTimeField';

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
        _setAttribute('clearable', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[0];
      case 1:
        _setAttribute('hour24', false);
        _setAttribute('clearable', false);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[1];
      case 2:
        _setAttribute('hour24', true);
        _setAttribute('clearable', true);
        _setAttribute('enabled', true);
        _presentationContext.value = widget.spec.contexts[2];
      default:
        _setAttribute('hour24', true);
        _setAttribute('clearable', false);
        _setAttribute('enabled', false);
        _presentationContext.value = widget.spec.contexts.last;
    }
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Cenários prontos para inspecionar o TrTimeField.',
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
    final clearable = _knob<bool>('clearable') ?? true;
    final enabled = _knob<bool>('enabled') ?? true;

    return StorybookPreviewScaffold<DocumentationStorybookContext<TrTimeField>>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: widget.spec.contexts,
      labelOf: (ctx) => ctx.label,
      captionOf: (ctx) => ctx.caption,
      builder: (context, ctx) {
        final component = TrTimeField(
          key: ValueKey<bool>(hour24),
          label: const Text('Horário'),
          initialTime: TrLocalTime(14, 30),
          hour24: hour24,
          minuteInterval: 15,
          clearable: clearable,
          enabled: enabled,
          onChanged: (_) {},
        );
        return ctx.contextBuilder(context, component);
      },
    );
  }
}
