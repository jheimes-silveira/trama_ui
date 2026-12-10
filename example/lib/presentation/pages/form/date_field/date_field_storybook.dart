import 'package:material_ui/material_ui.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:trama_ui/trama_ui.dart';

import '../../../../theme/storybook_theme_config.dart';
import '../../../widgets/storybook_preview_support.dart';

const _dateFieldBuildersAll = <String>[''];

/// Contextos reais de apresentação do [TrDateField] no preview interativo.
enum DateFieldPresentationContext {
  checkout(
    label: 'Checkout',
    caption: 'Seleção da data de entrega em um fluxo de compra.',
  ),
  signup(
    label: 'Cadastro',
    caption: 'Data de nascimento durante o cadastro de um novo usuário.',
  ),
  scheduling(
    label: 'Agendamento',
    caption: 'Escolha de uma data para agendar um atendimento.',
  ),
  standalone(
    label: 'Isolado',
    caption: 'Visualização focada do campo sobre superfície neutra.',
  );

  const DateFieldPresentationContext({
    required this.label,
    required this.caption,
  });

  final String label;
  final String caption;
}

class _DateFieldQuickPreset {
  const _DateFieldQuickPreset({
    required this.title,
    required this.clearable,
    required this.enabled,
    required this.readOnly,
    required this.context,
  });

  final String title;
  final bool clearable;
  final bool enabled;
  final bool readOnly;
  final DateFieldPresentationContext context;
}

const _quickPresets = <_DateFieldQuickPreset>[
  _DateFieldQuickPreset(
    title: 'Entrega padrão',
    clearable: true,
    enabled: true,
    readOnly: false,
    context: DateFieldPresentationContext.checkout,
  ),
  _DateFieldQuickPreset(
    title: 'Somente calendário',
    clearable: false,
    enabled: true,
    readOnly: true,
    context: DateFieldPresentationContext.scheduling,
  ),
  _DateFieldQuickPreset(
    title: 'Cadastro',
    clearable: true,
    enabled: true,
    readOnly: false,
    context: DateFieldPresentationContext.signup,
  ),
  _DateFieldQuickPreset(
    title: 'Desabilitado',
    clearable: false,
    enabled: false,
    readOnly: false,
    context: DateFieldPresentationContext.standalone,
  ),
];

List<AttributeModel> _buildDateFieldAttributes() {
  return <AttributeModel>[
    AttributeModel(
      name: 'clearable',
      type: 'bool',
      description: 'Exibe botão de limpar quando há data selecionada.',
      selectedValue: VariableOption(value: true),
      builders: _dateFieldBuildersAll,
    ),
    AttributeModel(
      name: 'readOnly',
      type: 'bool',
      description: 'Permite seleção apenas pelo calendário (sem digitação).',
      selectedValue: VariableOption(value: false),
      builders: _dateFieldBuildersAll,
    ),
    AttributeModel(
      name: 'enabled',
      type: 'bool',
      description: 'Habilita ou desabilita o campo.',
      selectedValue: VariableOption(value: true),
      builders: _dateFieldBuildersAll,
    ),
  ];
}

/// Aba Storybook interativa para o componente [TrDateField].
class DateFieldStorybookPage extends StatefulWidget {
  /// Cria uma [DateFieldStorybookPage].
  const DateFieldStorybookPage({super.key});

  @override
  Storybook<DateFieldStorybookPage> createState() =>
      _DateFieldStorybookPageState();
}

class _DateFieldStorybookPageState extends Storybook<DateFieldStorybookPage>
    with TrStorybookThemeMixin<DateFieldStorybookPage> {
  ThemeData? _previewTheme;

  final ValueNotifier<DateFieldPresentationContext> _presentationContext =
      ValueNotifier<DateFieldPresentationContext>(
        DateFieldPresentationContext.checkout,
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
  late final List<AttributeModel> attributes = _buildDateFieldAttributes();

  @override
  String get title => 'TrDateField';

  @override
  String get description =>
      'Campo de data com digitação mascarada e calendário localizado. '
      'Alterne cenários reais e inspecione limpeza, somente leitura e estados.';

  @override
  String get nameObjectInDisplay => 'TrDateField';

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

  void _applyQuickPreset(_DateFieldQuickPreset preset) {
    _setAttribute('clearable', preset.clearable);
    _setAttribute('enabled', preset.enabled);
    _setAttribute('readOnly', preset.readOnly);
    _presentationContext.value = preset.context;
    onUpdateAttributes(attributes);
    setState(() {});
  }

  Widget _buildExtraConfig(BuildContext context) {
    return StorybookQuickPresets(
      description: 'Aplica combinações reais de limpeza, leitura e contexto.',
      presets: <StorybookQuickPreset>[
        for (final preset in _quickPresets)
          StorybookQuickPreset(
            label: preset.title,
            onTap: () => _applyQuickPreset(preset),
          ),
      ],
    );
  }

  TrLocalDate _dateFor(DateFieldPresentationContext context) {
    return switch (context) {
      DateFieldPresentationContext.checkout => TrLocalDate(2026, 1, 15),
      DateFieldPresentationContext.signup => TrLocalDate(1995, 6, 20),
      DateFieldPresentationContext.scheduling => TrLocalDate(2026, 3, 10),
      DateFieldPresentationContext.standalone => TrLocalDate(2026, 1, 15),
    };
  }

  Widget _buildStage(TrTheme ds, DateFieldPresentationContext context) {
    return StorybookSurfaceCard(
      child: TrDateField(
        label: const Text('Data'),
        description: Text(context.caption),
        initialDate: _dateFor(context),
        clearable: _knob<bool>('clearable') ?? true,
        enabled: _knob<bool>('enabled') ?? true,
        readOnly: _knob<bool>('readOnly') ?? false,
        onChanged: (_) {},
      ),
    );
  }

  @override
  Widget buildComponentWidget(BuildContext context) {
    return StorybookPreviewScaffold<DateFieldPresentationContext>(
      previewTheme: _previewTheme ?? Theme.of(context),
      presentationContext: _presentationContext,
      contexts: DateFieldPresentationContext.values,
      labelOf: (context) => context.label,
      captionOf: (context) => context.caption,
      builder: (context, scenario) =>
          _buildStage(TrTheme.of(context), scenario),
    );
  }
}
